const std = @import("std");
pub const widget = @import("widget.zig");
const render = @import("render");
const math = @import("math");
const window = @import("../zl.zig").window;
const gl = render.gl;
pub const NodeIx = u32;
pub const TextIx = u32;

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

    pub fn updateHoveredNode(self: *Ui, draw_cmds: []const widget.DrawCmd) void {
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

    pub fn updateHoveredNodeFromTree(self: *Ui, tree: widget.Tree) void {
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
    buffer: std.ArrayList(u8) = .empty,

    pub const Slice = struct {
        offs: u32,
        len: u32,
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
        return @intCast(out_ix);
    }

    pub fn retreive(self: *const TextStore, ix: TextIx) []const u8 {
        const s = self.spans.items[ix];
        return self.buffer.items[@intCast(s.offs)..@intCast(s.offs + s.len)];
    }

    pub fn deinit(self: *TextStore, alloc: std.mem.Allocator) void {
        self.spans.deinit(alloc);
        self.buffer.deinit(alloc);
    }
};

test {
    std.testing.refAllDecls(@This());
}
