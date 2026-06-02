const std = @import("std");
const math = @import("math");
const stbtt = @import("stbtt");
const gl = @import("gl");
const programs = @import("programs.zig");
const Text = @This();

const ascii_a: c_int = 32;
const XyUv = programs.text_renderer.Inputs();

ttf: [:0]const u8,
bitmap_dimensions: [2]c_int = .{ 512, 512 },
glyph_renderers: std.AutoHashMapUnmanaged(math.Fraction, Baked) = .empty,
cur_size: ?math.Fraction = null,
cur_texture: ?gl.GLuint = null,
char_start: c_int = ascii_a,
num_chars: c_int = 96,

pub fn setCurFontSize(self: *Text, alloc: std.mem.Allocator, font_size: math.Fraction) !void {
    self.cur_size = font_size;
    if (self.cur_texture) |_| {
        // TODO: free GPU stuff
    }
    const gr = try self.glyph_renderers.getOrPut(alloc, self.cur_size.?);
    if (!gr.found_existing) {
        gr.value_ptr.* = try .init(
            self.ttf,
            alloc,
            font_size.real(),
            self.bitmap_dimensions,
            self.char_start,
            self.num_chars,
            null,
        );
    }
    var font_tex: gl.GLuint = 0;
    gl.glGenTextures(1, &font_tex);
    gl.glBindTexture(gl.GL_TEXTURE_2D, font_tex);
    gl.glPixelStorei(gl.GL_UNPACK_ALIGNMENT, 1);
    gl.glTexImage2D(
        gl.GL_TEXTURE_2D,
        0,
        gl.GL_RED,
        self.bitmap_dimensions[0],
        self.bitmap_dimensions[1],
        0,
        gl.GL_RED,
        gl.GL_UNSIGNED_BYTE,
        gr.value_ptr.bitmap.ptr,
    );
    gl.glTexParameteri(gl.GL_TEXTURE_2D, gl.GL_TEXTURE_MIN_FILTER, gl.GL_LINEAR);
    gl.glTexParameteri(gl.GL_TEXTURE_2D, gl.GL_TEXTURE_MAG_FILTER, gl.GL_LINEAR);
    self.cur_texture = font_tex;
}

pub fn init(
    ttf: [:0]const u8,
    alloc: std.mem.Allocator,
    opts: struct {
        initial_font_sizes: []const math.Fraction = &.{ .int(12), .int(14), .int(16), .int(20), .int(24), .int(32) },
    },
) !Text {
    var ret: Text = .{ .ttf = ttf };
    for (opts.initial_font_sizes) |fsz| {
        try ret.glyph_renderers.put(alloc, fsz, try .init(
            ttf,
            alloc,
            fsz.real(),
            ret.bitmap_dimensions,
            ret.char_start,
            ret.num_chars,
            null,
        ));
    }
    return ret;
}

pub fn deinit(self: *Text, alloc: std.mem.Allocator) void {
    var it = self.glyph_renderers.iterator();
    while (it.next()) |e| {
        e.value_ptr.deinit(alloc);
    }
    self.glyph_renderers.deinit(alloc);
}

const Baked = struct {
    bitmap: []u8,
    cdata: []stbtt.stbtt_bakedchar,

    pub fn init(
        ttf: [:0]const u8,
        alloc: std.mem.Allocator,
        font_size: f32,
        bitmap_dimensions: [2]c_int,
        char_start: c_int,
        num_chars: c_int,
        font_offset: ?c_int,
    ) !Baked {
        const bmp_w, const bmp_h = bitmap_dimensions;
        const bitmap = try alloc.alloc(u8, @intCast(bmp_w * bmp_h));
        const cdata = try alloc.alloc(stbtt.stbtt_bakedchar, 96);

        const ret = stbtt.stbtt_BakeFontBitmap(
            ttf,
            font_offset orelse 0,
            font_size,
            bitmap.ptr,
            bmp_w,
            bmp_h,
            char_start,
            num_chars,
            cdata.ptr,
        );

        if (ret < 0) return error.FailedToBakeFont;

        return .{
            .bitmap = bitmap,
            .cdata = cdata,
        };
    }

    pub fn deinit(self: *Baked, alloc: std.mem.Allocator) void {
        alloc.free(self.bitmap);
        alloc.free(self.cdata);
    }
};

pub fn renderText(
    self: *const Text,
    alloc: std.mem.Allocator,
    content: []const u8,
    top_left: [2]f32,
) !struct {
    bounds: math.Cube2,
    vertices: []XyUv,

    pub fn deinit(this: *@This(), allocator: std.mem.Allocator) void {
        allocator.free(this.vertices);
    }
} {
    const glyph_renderer = self.glyph_renderers.get(
        self.cur_size orelse return error.NoFontSizeSet,
    ) orelse return error.NotSetUp;
    var verts: std.ArrayList(XyUv) = try .initCapacity(alloc, 6 * content.len);
    var x, var y = top_left;
    var text_pbox: ?math.Cube2 = null;
    var q: stbtt.stbtt_aligned_quad = .{};
    for (content) |ch| {
        if (ch < self.char_start or ch >= self.char_start + self.num_chars) continue;
        stbtt.stbtt_GetBakedQuad(
            glyph_renderer.cdata.ptr,
            self.bitmap_dimensions[0],
            self.bitmap_dimensions[1],
            ch - self.char_start,
            &x,
            &y,
            &q,
            1,
        );
        const tpbox: math.Cube2 = text_pbox orelse .init(.{
            .x0 = q.x0,
            .x1 = -q.y0,
            .y0 = q.x1,
            .y1 = -q.y1,
        });

        text_pbox = math.Cube2.init(.{
            .x0 = @min(q.x0, tpbox.get(.x, 0)),
            .x1 = @min(q.y0, tpbox.get(.x, 1)),
            .y0 = @max(q.x1, tpbox.get(.y, 0)),
            .y1 = @max(q.y1, tpbox.get(.y, 1)),
        });

        try verts.appendSlice(alloc, &.{
            .{ .vPos = .init(.{ q.x0, q.y0 }), .vUv = .init(.{ q.s0, q.t0 }) },
            .{ .vPos = .init(.{ q.x1, q.y0 }), .vUv = .init(.{ q.s1, q.t0 }) },
            .{ .vPos = .init(.{ q.x1, q.y1 }), .vUv = .init(.{ q.s1, q.t1 }) },
            .{ .vPos = .init(.{ q.x0, q.y0 }), .vUv = .init(.{ q.s0, q.t0 }) },
            .{ .vPos = .init(.{ q.x1, q.y1 }), .vUv = .init(.{ q.s1, q.t1 }) },
            .{ .vPos = .init(.{ q.x0, q.y1 }), .vUv = .init(.{ q.s0, q.t1 }) },
        });
    }
    return .{
        .bounds = text_pbox.?,
        .vertices = try verts.toOwnedSlice(alloc),
    };
}
