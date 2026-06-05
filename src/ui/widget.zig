const std = @import("std");
const math = @import("math");
const render = @import("../zl.zig").render;
const ui = @import("root.zig");
const NodeIx = ui.NodeIx;

const NodesSoa = std.MultiArrayList(Node);

pub const Tree = struct {
    inner: NodesSoa.Slice = .empty,

    pub const Builder = struct {
        inner: NodesSoa = .empty,

        pub fn append(self: *Builder, alloc: std.mem.Allocator, node: Node) !NodeIx {
            try self.inner.append(alloc, node);
            return @intCast(self.inner.len);
        }

        pub fn toSlice(self: *Builder) Tree {
            return .{
                .inner = self.inner.slice(),
            };
        }
    };

    pub fn deinit(self: *Tree, alloc: std.mem.Allocator) void {
        self.inner.deinit(alloc);
    }

    pub fn measure(self: *const Tree, text_store: *const ui.TextStore, text_data: *const render.Text.Baked) !void {
        var root_ix: NodeIx = 0;
        while (true) {
            const node = self.inner.get(@intCast(root_ix));
            const size = try node.measureSelf(text_store, text_data);
            _ = size;

            if (node.next_sibling) |ns| root_ix = ns else break;
        }
    }
};

pub const Node = struct {
    type: Type,

    parent: ?NodeIx = null,
    child_start: ?NodeIx = null,
    next_sibling: ?NodeIx = null,
    text_ix: ?ui.TextIx = null,

    layout: struct {
        width: Size = .auto,
        height: Size = .auto,
        container: ?enum {
            row,
        } = null,
    } = .{},

    measure: [2]?f32 = @splat(null),
    position: math.Cube2 = .@"0",

    pub const Size = struct {
        pub const Type = enum(u4) {
            fixed,
            min,
            max,
        };

        type: Size.Type = .min,
        px: f32,

        const auto: Size = .{ .px = 0 };
    };

    pub const Type = enum {
        box,
        text,
        image,
    };

    fn measureSelf(self: *const Node, text_store: *const ui.TextStore, text_data: *const render.Text.Baked) ![2]?f32 {
        return switch (self.type) {
            .box => .{
                switch (self.layout.width.type) {
                    .fixed => self.layout.width.px,
                    else => null,
                },
                switch (self.layout.height.type) {
                    .fixed => self.layout.height.px,
                    else => null,
                },
            },
            .text => b: {
                std.debug.assert(self.text_ix != null);
                const text = text_store.retreive(self.text_ix.?) orelse return error.InvalidTextSlice;

                break :b .{
                    text_data.measureWidth(text),
                    text_data.font_size,
                };
            },
            // TODO
            .image => unreachable,
        };
    }
};

pub const UiVertex = struct {
    pixel_pos: math.Vec2,
    uv: math.Vec2,
    rgba: u32,
};

test "sanity" {
    const alloc = std.testing.allocator;
    var state: ui.Ui = .{};
    var tree: Tree.Builder = .{};

    var textr: render.Text = try .init(@embedFile("../res/Hack-Regular.ttf"), alloc, .{});
    defer textr.deinit(alloc);
    try textr.setCurFontSize(alloc, .int(24));
    defer state.deinit(alloc);
    const root_ix = try tree.append(alloc, .{
        .type = .box,
        .layout = .{
            .width = .{ .type = .fixed, .px = 50 },
            .height = .{ .type = .fixed, .px = 50 },
        },
    });
    const text_id = try state.text.intern("Hello, World", alloc);
    const c0_ix = try tree.append(alloc, .{
        .parent = root_ix,
        .type = .text,
        .layout = .{},
        .text_ix = text_id,
    });
    tree.inner.slice().items(.child_start)[root_ix] = c0_ix;

    state.tree = tree.toSlice();

    const fd = try textr.getCurFontData();
    try state.tree.measure(&state.text, &fd);
}
