const std = @import("std");
const math = @import("math");
pub const stbtt = @import("stbtt");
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
    const w, const h = self.bitmap_dimensions;
    gl.glGenTextures(1, &font_tex);
    gl.glBindTexture(gl.GL_TEXTURE_2D, font_tex);
    gl.glPixelStorei(gl.GL_UNPACK_ALIGNMENT, 1);
    gl.glTexImage2D(
        gl.GL_TEXTURE_2D,
        0,
        gl.GL_RED,
        w,
        h,
        0,
        gl.GL_RED,
        gl.GL_UNSIGNED_BYTE,
        gr.value_ptr.bitmap.ptr,
    );
    const swizzle = [_]gl.GLint{
        gl.GL_ONE,
        gl.GL_ONE,
        gl.GL_ONE,
        gl.GL_RED,
    };
    gl.glTexParameteriv(
        gl.GL_TEXTURE_2D,
        gl.GL_TEXTURE_SWIZZLE_RGBA,
        &swizzle,
    );
    gl.glTexParameteri(gl.GL_TEXTURE_2D, gl.GL_TEXTURE_MIN_FILTER, gl.GL_LINEAR);
    gl.glTexParameteri(gl.GL_TEXTURE_2D, gl.GL_TEXTURE_MAG_FILTER, gl.GL_LINEAR);
    gl.glTexParameteri(gl.GL_TEXTURE_2D, gl.GL_TEXTURE_WRAP_S, gl.GL_CLAMP_TO_EDGE);
    gl.glTexParameteri(gl.GL_TEXTURE_2D, gl.GL_TEXTURE_WRAP_T, gl.GL_CLAMP_TO_EDGE);
    self.cur_texture = font_tex;
}

pub fn getCurFontData(self: *const Text) !Baked {
    const ix = self.cur_size orelse return error.SetCurrentFont;
    return self.glyph_renderers.get(ix) orelse return error.NoFontDataForCurrentFont;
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

pub const Baked = struct {
    bitmap: []u8,
    cdata: []stbtt.stbtt_bakedchar,
    font_size: f32,
    ascent: f32,
    descent: f32,
    line_gap: f32,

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
        const cdata = try alloc.alloc(stbtt.stbtt_bakedchar, @intCast(num_chars));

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

        var ascent: c_int = 0;
        var descent: c_int = 0;
        var line_gap: c_int = 0;
        var font_info: stbtt.stbtt_fontinfo = undefined;
        if (stbtt.stbtt_InitFont(&font_info, ttf, font_offset orelse 0) == 0) return error.FailedToInitFont;
        stbtt.stbtt_GetFontVMetrics(&font_info, &ascent, &descent, &line_gap);
        const scale = stbtt.stbtt_ScaleForPixelHeight(&font_info, font_size);

        return .{
            .bitmap = bitmap,
            .cdata = cdata,
            .font_size = font_size,
            .ascent = @as(f32, @floatFromInt(ascent)) * scale,
            .descent = @as(f32, @floatFromInt(descent)) * scale,
            .line_gap = @as(f32, @floatFromInt(line_gap)) * scale,
        };
    }

    pub fn measureWidth(self: *const Baked, text: []const u8) f32 {
        var x: f32 = 0;

        for (text) |ch| {
            if (ch < 32 or ch >= 128) continue;
            const s = self.cdata[ch - 32];
            x += s.xadvance;
        }
        return x;
    }

    pub fn deinit(self: *Baked, alloc: std.mem.Allocator) void {
        alloc.free(self.bitmap);
        alloc.free(self.cdata);
    }
};

pub fn pushTextVerts(
    self: *const Text,
    alloc: std.mem.Allocator,
    content: []const u8,
    top_left: [2]f32,
    color: u32,
    out: *std.ArrayList(programs.box.Inputs()),
) !math.Cube2 {
    const glyph_renderer = self.glyph_renderers.get(
        self.cur_size orelse return error.NoFontSizeSet,
    ) orelse return error.NotSetUp;

    var x = top_left[0];
    var y = top_left[1] + glyph_renderer.ascent;
    const w, const h = self.bitmap_dimensions;
    var q: stbtt.stbtt_aligned_quad = undefined;
    var out_m: math.Cube2 = .initWithSize(.@"0", .init(.{ x, y }));
    for (content) |tch| {
        if (tch < self.char_start or tch >= self.char_start + self.num_chars) continue;
        stbtt.stbtt_GetBakedQuad(glyph_renderer.cdata.ptr, w, h, tch - 32, &x, &y, &q, 1);

        const x0: f32 = q.x0;
        const y0: f32 = q.y0;
        const x1: f32 = q.x1;
        const y1: f32 = q.y1;

        const bbounds: math.Cube2 = out_m;

        bbounds.calcUnion(.init(.{
            .x0 = x0,
            .x1 = y0,
            .y0 = x1,
            .y1 = y1,
        }), &out_m);

        try out.appendSlice(alloc, &.{
            .{ .pos = .init(.{ x0, y0 }), .uv_in = .init(.{ q.s0, q.t0 }), .rgba_in = .init(.{color | 0xFF000000}) },
            .{ .pos = .init(.{ x1, y0 }), .uv_in = .init(.{ q.s1, q.t0 }), .rgba_in = .init(.{color | 0xFF000000}) },
            .{ .pos = .init(.{ x1, y1 }), .uv_in = .init(.{ q.s1, q.t1 }), .rgba_in = .init(.{color | 0xFF000000}) },

            .{ .pos = .init(.{ x0, y0 }), .uv_in = .init(.{ q.s0, q.t0 }), .rgba_in = .init(.{color | 0xFF000000}) },
            .{ .pos = .init(.{ x1, y1 }), .uv_in = .init(.{ q.s1, q.t1 }), .rgba_in = .init(.{color | 0xFF000000}) },
            .{ .pos = .init(.{ x0, y1 }), .uv_in = .init(.{ q.s0, q.t1 }), .rgba_in = .init(.{color | 0xFF000000}) },
        });
    }

    return out_m;
}
