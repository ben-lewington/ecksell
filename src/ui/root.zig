const std = @import("std");
pub const Tree = @import("Tree.zig");
pub const Component = @import("Component.zig");
pub const Button = @import("components/Button.zig");
pub const Input = @import("components/Input.zig");
const render = @import("render");
const math = @import("math");
const window = @import("../zl.zig").window;
const gl = render.gl;
pub const NodeIx = u32;

pub const TextIx = packed struct(u32) {
    mutable: bool,
    inner: u31,
};

pub const Ui = struct {
    box_tex: gl.GLuint,
    text_renderer: render.Text,
    text: TextStore = .{},
    mouse_pos: ?math.Point2 = null,
    hovered_node: ?NodeIx = null,
    focused_node: ?NodeIx = null,
    active_node: ?NodeIx = null,
    clicked_node: ?NodeIx = null,

    pub fn init(text_renderer: render.Text) Ui {
        var white_texture_pixel: u32 = 0xffffffff;
        var white_texture: gl.GLuint = 0;
        gl.glGenTextures(1, &white_texture);
        gl.glBindTexture(gl.GL_TEXTURE_2D, white_texture);
        gl.glTexImage2D(
            gl.GL_TEXTURE_2D,
            0,
            gl.GL_RGBA8,
            1,
            1,
            0,
            gl.GL_RGBA,
            gl.GL_UNSIGNED_BYTE,
            &white_texture_pixel,
        );
        gl.glTexParameteri(gl.GL_TEXTURE_2D, gl.GL_TEXTURE_MIN_FILTER, gl.GL_NEAREST);
        gl.glTexParameteri(gl.GL_TEXTURE_2D, gl.GL_TEXTURE_MAG_FILTER, gl.GL_NEAREST);
        gl.glTexParameteri(gl.GL_TEXTURE_2D, gl.GL_TEXTURE_WRAP_S, gl.GL_CLAMP_TO_EDGE);
        gl.glTexParameteri(gl.GL_TEXTURE_2D, gl.GL_TEXTURE_WRAP_T, gl.GL_CLAMP_TO_EDGE);

        return .{
            .box_tex = white_texture,
            .text_renderer = text_renderer,
        };
    }

    pub fn deinit(self: *Ui, alloc: std.mem.Allocator) void {
        self.text.deinit(alloc);
        self.text_renderer.deinit(alloc);
    }

    pub fn curFontData(self: *const Ui) !*const render.Text.Baked {
        const ix = self.text_renderer.cur_size orelse return error.SetCurrentFont;
        return self.text_renderer.glyph_renderers.getPtr(ix).?;
    }

    pub fn updateHoveredNode(self: *Ui, draw_cmds: []const Tree.DrawCmd) void {
        self.hovered_node = null;
        const mouse_pos = self.mouse_pos orelse return;
        for (draw_cmds) |cmd| {
            if (containsPoint(cmd.bounds, mouse_pos) and containsPoint(cmd.clip, mouse_pos)) {
                self.hovered_node = cmd.node_ix;
            }
        }
    }

    fn containsPoint(bounds: math.Cube2, point: math.Point2) bool {
        return point.data[0] >= bounds.get(.x, 0) and
            point.data[0] <= bounds.get(.y, 0) and
            point.data[1] >= bounds.get(.x, 1) and
            point.data[1] <= bounds.get(.y, 1);
    }

    pub fn updateHoveredNodeFromTree(self: *Ui, tree: Tree) void {
        self.hovered_node = tree.hitTest(self.mouse_pos orelse return);
    }

    pub fn handleMouseButton(self: *Ui, mouse_button: window.Window.Event.Mouse) void {
        if (mouse_button.button != .left) return;
        switch (mouse_button.action) {
            .press => {
                self.active_node = self.hovered_node;
                self.focused_node = self.hovered_node;
            },
            .release => {
                if (self.active_node != null and self.active_node == self.hovered_node) {
                    self.clicked_node = self.active_node;
                }
                self.active_node = null;
            },
            .repeat => {},
        }
    }

    pub fn takeClickedNode(self: *Ui) ?NodeIx {
        defer self.clicked_node = null;
        return self.clicked_node;
    }
};

pub const TextStore = struct {
    spans: std.ArrayList(Slice) = .empty,
    regions: std.ArrayList(Region) = .empty,
    buffer: std.ArrayList(u8) = .empty,
    mut_buffer: std.ArrayList(u8) = .empty,

    pub const Slice = struct {
        offs: u32,
        len: u32,
    };

    pub const Region = struct {
        offs: u32,
        len: u16 = 0,
        cap: u16,
        cursor: u16 = 0,
    };

    pub fn intern(self: *TextStore, text: []const u8, alloc: std.mem.Allocator) !TextIx {
        const s: Slice = if (std.mem.indexOf(u8, self.buffer.items, text)) |start_ix| .{
            .offs = @intCast(start_ix),
            .len = @intCast(text.len),
        } else b: {
            const start_ix = self.buffer.items.len;
            try self.buffer.appendSlice(alloc, text);
            break :b .{
                .offs = @intCast(start_ix),
                .len = @intCast(text.len),
            };
        };
        const out_ix = self.spans.items.len;
        try self.spans.append(alloc, s);
        return .{
            .mutable = false,
            .inner = @intCast(out_ix),
        };
    }

    pub fn newMutable(
        self: *TextStore,
        alloc: std.mem.Allocator,
        options: struct { initial_capacity: u16 = 255 },
    ) !TextIx {
        const offs: u32 = @intCast(self.mut_buffer.items.len);
        try self.mut_buffer.ensureUnusedCapacity(alloc, options.initial_capacity);
        self.mut_buffer.items.len += options.initial_capacity;
        const r_ix = self.regions.items.len;
        try self.regions.append(alloc, .{
            .offs = offs,
            .cap = options.initial_capacity,
        });

        return .{
            .mutable = true,
            .inner = @intCast(r_ix),
        };
    }

    pub fn retreive(self: *const TextStore, ix: TextIx) []const u8 {
        const offs, const len, const buf = if (ix.mutable) b: {
            const r = self.regions.items[ix.inner];
            break :b .{ r.offs, r.len, self.mut_buffer };
        } else b: {
            const s = self.spans.items[ix.inner];
            break :b .{ s.offs, s.len, self.buffer };
        };
        return buf.items[@intCast(offs)..@intCast(offs + len)];
    }

    pub fn appendBounded(self: *TextStore, ix: TextIx, item: u8) error{OutOfMemory}!void {
        std.debug.assert(ix.mutable);
        const reg = self.regions.items[ix.inner];
        if (reg.len == reg.cap) return error.OutOfMemory;
        self.mut_buffer.items[reg.offs + reg.len] = item;
        self.regions.items[ix.inner].len += 1;
    }

    pub fn appendSliceBounded(self: *TextStore, ix: TextIx, items: []const u8) error{OutOfMemory}!void {
        std.debug.assert(ix.mutable);
        const reg = self.regions.items[ix.inner];
        if (reg.len + items.len > reg.cap) return error.OutOfMemory;
        @memcpy(
            self.mut_buffer.items[reg.offs + reg.len .. reg.offs + reg.len + items.len],
            items,
        );
        self.regions.items[ix.inner].len += @intCast(items.len);
    }

    pub fn resizeMutRegion(self: *TextStore, alloc: std.mem.Allocator, ix: TextIx, new_cap: u16) !void {
        std.debug.assert(ix.mutable);
        const reg = self.regions.items[ix.inner];
        if (new_cap <= reg.cap) return;

        const new_offs = self.mut_buffer.items.len;
        try self.mut_buffer.ensureUnusedCapacity(alloc, self.mut_buffer.items.len + new_cap);
        self.mut_buffer.items.len += new_cap;
        @memcpy(
            self.mut_buffer.items[new_offs .. new_offs + reg.len],
            self.mut_buffer.items[reg.offs .. reg.offs + reg.len],
        );
        self.regions.items[ix.inner] = .{
            .offs = @intCast(new_offs),
            .cap = new_cap,
            .len = reg.len,
            .cursor = reg.cursor,
        };
    }

    pub fn deinit(self: *TextStore, alloc: std.mem.Allocator) void {
        self.spans.deinit(alloc);
        self.regions.deinit(alloc);
        self.buffer.deinit(alloc);
        self.mut_buffer.deinit(alloc);
    }
};

test "TextStore mutable regions reserve bounded slices" {
    const alloc = std.testing.allocator;

    var store: TextStore = .{};
    defer store.deinit(alloc);

    const first = try store.newMutable(alloc, .{ .initial_capacity = 4 });
    const second = try store.newMutable(alloc, .{ .initial_capacity = 3 });

    try std.testing.expectEqual(TextIx{ .mutable = true, .inner = 0 }, first);
    try std.testing.expectEqual(TextIx{ .mutable = true, .inner = 1 }, second);
    try std.testing.expectEqual(@as(usize, 7), store.mut_buffer.items.len);
    try std.testing.expectEqualDeep(
        TextStore.Region{ .offs = 0, .len = 0, .cap = 4, .cursor = 0 },
        store.regions.items[first.inner],
    );
    try std.testing.expectEqualDeep(
        TextStore.Region{ .offs = 4, .len = 0, .cap = 3, .cursor = 0 },
        store.regions.items[second.inner],
    );

    const f_reg = store.regions.items[first.inner];
    try store.appendBounded(first, 'a');
    try store.appendBounded(first, 'b');
    try store.appendBounded(first, 'c');
    try store.appendBounded(first, 'd');
    try std.testing.expectError(error.OutOfMemory, store.appendBounded(first, 'e'));
    try std.testing.expectEqualStrings("abcd", store.retreive(first));

    try store.appendBounded(second, 'x');
    try store.appendBounded(second, 'y');
    try std.testing.expectEqualStrings("xy", store.retreive(second));
    try std.testing.expectEqualStrings("abcd", store.retreive(first));
    try store.resizeMutRegion(alloc, first, 6);
    const f_regn = store.regions.items[first.inner];

    try std.testing.expect(f_reg.offs != f_regn.offs);

    try store.appendSliceBounded(first, "ef");
    try std.testing.expectEqualStrings("xy", store.retreive(second));
    try std.testing.expectEqualStrings("abcdef", store.retreive(first));
}

test {
    std.testing.refAllDecls(@This());
}
