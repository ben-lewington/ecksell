const std = @import("std");
const math = @import("math");
const render = @import("../zl.zig").render;
const XyUvRgba = render.XyUvRgba;
const ui = @import("root.zig");
pub const NodeIx = ui.NodeIx;

const NodesSoa = std.MultiArrayList(Node);
const hover_color = 0xFFFFCC66;

pub const Tree = struct {
    inner: NodesSoa.Slice = .empty,

    pub const Builder = struct {
        inner: NodesSoa = .empty,

        pub fn append(self: *Builder, alloc: std.mem.Allocator, node: Node) !NodeIx {
            const ret = self.inner.len;
            try self.inner.append(alloc, node);
            return @intCast(ret);
        }

        pub fn toSlice(self: *Builder) Tree {
            return .{
                .inner = self.inner.slice(),
            };
        }

        pub fn pushAnyComponent(self: *Builder, alloc: std.mem.Allocator, component: anytype) !ui.NodeIx {
            const PtrC = @TypeOf(component);
            const cti = @typeInfo(PtrC).pointer;
            const C = cti.child;
            switch (cti.size) {
                .one => {},
                else => @compileError("expected pointer to a type that implements component, got " ++ @typeName(PtrC))
            }
            if (!@hasDecl(C, "buildUi"))
                @compileError("expected a component type with a concrete buildUi impl, got *" ++ @typeName(C));
            return try C.buildUi(@ptrCast(component), self, alloc);
        }
    };

    pub fn deinit(self: *Tree, alloc: std.mem.Allocator) void {
        self.inner.deinit(alloc);
    }

    pub fn measure(self: *Tree, text_store: *const ui.TextStore, text_data: *const render.Text.Baked) !void {
        var root_ix: ?NodeIx = 0;
        while (root_ix) |r_ix| {
            try self.measureNode(r_ix, text_store, text_data);
            root_ix = self.inner.items(.next_sibling)[r_ix];
        }
    }

    fn measureNode(self: *Tree, node_ix: NodeIx, text_store: *const ui.TextStore, text_data: *const render.Text.Baked) !void {
        const node = self.inner.get(@intCast(node_ix));
        const nmeas = try node.measureSelf(text_store, text_data);

        var meas_x, var meas_y = @as([2]?f32, @splat(null));
        var child_ix = self.inner.items(.child_start)[node_ix];
        while (child_ix) |ch_ix| {
            try self.measureNode(ch_ix, text_store, text_data);
            const ch_self_w, const ch_self_h, const ch_ch_meas_w, const ch_ch_meas_h = self.inner.items(.measure)[ch_ix];
            const pw: f32 = @max(ch_self_w orelse 0, ch_ch_meas_w orelse 0);
            const ph: f32 = @max(ch_self_h orelse 0, ch_ch_meas_h orelse 0);

            if (ch_ch_meas_w != null or ch_self_w != null) {
                meas_x = @max(meas_x orelse 0, pw);
            }
            if (ch_ch_meas_h != null or ch_self_h != null) {
                meas_y = (meas_y orelse 0) + ph;
            }
            child_ix = self.inner.items(.next_sibling)[ch_ix];
        }
        const padding = node.layout.padding;
        if (meas_x) |*mx| mx.* += padding.horizontal();
        if (meas_y) |*my| my.* += padding.vertical();
        const o = .{
            nmeas[0],
            nmeas[1],
            meas_x,
            meas_y,
        };
        self.inner.items(.measure)[node_ix] = o;
    }

    pub fn layout(self: *Tree, window_bounds: math.Cube2) !void {
        const x = window_bounds.get(.x, 0);
        var cur_y = window_bounds.get(.x, 1);
        var root_ix: ?NodeIx = 0;
        while (root_ix) |r_ix| {
            defer root_ix = self.inner.items(.next_sibling)[r_ix];
            const w, const h = self.measuredSize(r_ix);
            try self.layoutNode(r_ix, .init(.{
                .x0 = x,
                .x1 = cur_y,
                .y0 = x + w,
                .y1 = cur_y + h,
            }));
            cur_y += h;
        }
    }

    pub fn layoutNode(self: *Tree, node_ix: NodeIx, bounds: math.Cube2) !void {
        const meas = self.inner.items(.measure)[node_ix];
        const w: f32 = switch (self.inner.items(.layout)[node_ix].width.type) {
            .fixed => meas[0].?,
            .min => @max(meas[0] orelse 0, meas[2] orelse 0),
            .max => bounds.sideLen(0),
        };
        const h: f32 = switch (self.inner.items(.layout)[node_ix].height.type) {
            .fixed => meas[1].?,
            .min => @max(meas[1] orelse 0, meas[3] orelse 0),
            .max => bounds.sideLen(1),
        };
        const x = bounds.get(.x, 0);
        const y = bounds.get(.x, 1);
        const node_bounds: math.Cube2 = .init(.{
            .x0 = x,
            .x1 = y,
            .y0 = x + w,
            .y1 = y + h,
        });
        self.inner.items(.position)[node_ix] = .{
            .bounds = node_bounds,
            .clip = bounds,
        };

        const padding = self.inner.items(.layout)[node_ix].padding;
        const child_x = x + padding.get32(.left);
        var cur_y = y + padding.get32(.top);
        var child_ix = self.inner.items(.child_start)[node_ix];
        while (child_ix) |ch_ix| {
            const ch_w, const ch_h = self.measuredSize(ch_ix);
            try self.layoutNode(ch_ix, .init(.{
                .x0 = child_x,
                .x1 = cur_y,
                .y0 = child_x + ch_w,
                .y1 = cur_y + ch_h,
            }));
            cur_y += ch_h;
            child_ix = self.inner.items(.next_sibling)[ch_ix];
        }
    }

    fn measuredSize(self: *const Tree, node_ix: NodeIx) [2]f32 {
        const meas = self.inner.items(.measure)[node_ix];
        return .{
            switch (self.inner.items(.layout)[node_ix].width.type) {
                .fixed => meas[0].?,
                .min => @max(meas[0] orelse 0, meas[2] orelse 0),
                .max => @max(meas[0] orelse 0, meas[2] orelse 0),
            },
            switch (self.inner.items(.layout)[node_ix].height.type) {
                .fixed => meas[1].?,
                .min => @max(meas[1] orelse 0, meas[3] orelse 0),
                .max => @max(meas[1] orelse 0, meas[3] orelse 0),
            },
        };
    }

    pub fn toVertices(self: *Tree, alloc: std.mem.Allocator, text_store: *const ui.TextStore, text_renderer: *const render.Text, white_texture: render.gl.GLuint, vert_out: *std.ArrayList(XyUvRgba), cmd_out: *std.ArrayList(DrawCmd)) !void {
        var root_ix: ?NodeIx = 0;
        while (root_ix) |r_ix| {
            try self.nodeToVertices(r_ix, alloc, text_store, text_renderer, white_texture, null, vert_out, cmd_out);
            root_ix = self.inner.items(.next_sibling)[r_ix];
        }
    }

    pub fn toVerticesWithHover(self: *Tree, alloc: std.mem.Allocator, text_store: *const ui.TextStore, text_renderer: *const render.Text, white_texture: render.gl.GLuint, hovered_node: ?NodeIx, vert_out: *std.ArrayList(XyUvRgba), cmd_out: *std.ArrayList(DrawCmd)) !void {
        var root_ix: ?NodeIx = 0;
        while (root_ix) |r_ix| {
            try self.nodeToVertices(r_ix, alloc, text_store, text_renderer, white_texture, hovered_node, vert_out, cmd_out);
            root_ix = self.inner.items(.next_sibling)[r_ix];
        }
    }

    pub fn hitTest(self: *const Tree, point: math.Point2) ?NodeIx {
        var hovered: ?NodeIx = null;
        var root_ix: ?NodeIx = 0;
        while (root_ix) |r_ix| {
            self.hitTestNode(r_ix, point, &hovered);
            root_ix = self.inner.items(.next_sibling)[r_ix];
        }
        return hovered;
    }

    fn hitTestNode(self: *const Tree, node_ix: NodeIx, point: math.Point2, hovered: *?NodeIx) void {
        const position = self.inner.items(.position)[node_ix];
        if (containsPoint(position.bounds, point) and containsPoint(position.clip, point)) {
            hovered.* = self.hoverTarget(node_ix);
        }

        var child_ix = self.inner.items(.child_start)[node_ix];
        while (child_ix) |ch_ix| {
            self.hitTestNode(ch_ix, point, hovered);
            child_ix = self.inner.items(.next_sibling)[ch_ix];
        }
    }

    fn hoverTarget(self: *const Tree, node_ix: NodeIx) ?NodeIx {
        var cur: ?NodeIx = node_ix;
        while (cur) |ix| {
            if (self.inner.items(.type)[ix] == .box) return ix;
            cur = self.inner.items(.parent)[ix];
        }
        return null;
    }

    fn containsPoint(bounds: math.Cube2, point: math.Point2) bool {
        return point.data[0] >= bounds.get(.x, 0) and
            point.data[0] <= bounds.get(.y, 0) and
            point.data[1] >= bounds.get(.x, 1) and
            point.data[1] <= bounds.get(.y, 1);
    }

    fn nodeToVertices(self: *Tree, node_ix: NodeIx, alloc: std.mem.Allocator, text_store: *const ui.TextStore, text_renderer: *const render.Text, white_texture: render.gl.GLuint, hovered_node: ?NodeIx, vert_out: *std.ArrayList(XyUvRgba), cmd_out: *std.ArrayList(DrawCmd)) !void {
        const node = self.inner.get(@intCast(node_ix));

        switch (node.type) {
            .box => {
                const start = vert_out.items.len;
                const color = if (hovered_node == node_ix) hover_color else node.style.color;
                var b_it = node.position.bounds.iterateRenderVertices();
                while (b_it.next()) |v| {
                    try vert_out.append(alloc, .{
                        .pos = v.pos,
                        .uv_in = v.uv,
                        .rgba_in = .init(.{color}),
                    });
                }

                try cmd_out.append(alloc, .{
                    .node_ix = node_ix,
                    .texture_id = white_texture,
                    .bounds = node.position.bounds,
                    .clip = node.position.clip,
                    .total_size = .init(.{ node.position.bounds.sideLen(0), node.position.bounds.sideLen(1) }),
                    .corner_radius = node.style.corner_radius,
                    .vertex_start = start,
                    .vertex_count = vert_out.items.len - start,
                });

                var child_ix = self.inner.items(.child_start)[node_ix];
                while (child_ix) |ch_ix| {
                    try self.nodeToVertices(ch_ix, alloc, text_store, text_renderer, white_texture, hovered_node, vert_out, cmd_out);
                    child_ix = self.inner.items(.next_sibling)[ch_ix];
                }
            },
            .text => {
                std.debug.assert(node.text_ix != null);
                const start = vert_out.items.len;
                _ = try text_renderer.pushTextVerts(
                    alloc,
                    text_store.retreive(node.text_ix.?),
                    .{ node.position.bounds.get(.x, 0), node.position.bounds.get(.x, 1) },
                    node.style.color,
                    vert_out,
                );

                try cmd_out.append(alloc, .{
                    .node_ix = node_ix,
                    .texture_id = text_renderer.cur_texture orelse return error.NoFontTexture,
                    .bounds = node.position.bounds,
                    .clip = node.position.clip,
                    .total_size = .init(.{ 1, 1 }),
                    .corner_radius = 0,
                    .vertex_start = start,
                    .vertex_count = vert_out.items.len - start,
                });
            },
            .image => unreachable,
        }
    }
};

pub const DrawCmd = struct {
    node_ix: NodeIx,
    texture_id: render.gl.GLuint,
    bounds: math.Cube2,
    clip: math.Cube2,
    total_size: math.Vec2,
    corner_radius: f32 = 0,
    vertex_start: usize,
    vertex_count: usize,
};

pub const Node = struct {
    type: Type,

    parent: ?NodeIx = null,
    child_start: ?NodeIx = null,
    next_sibling: ?NodeIx = null,
    text_ix: ?ui.TextIx = null,

    layout: Layout = .{},

    style: Style = .{},

    measure: [4]?f32 = @splat(null),
    position: struct {
        bounds: math.Cube2 = .@"0",
        clip: math.Cube2 = .@"0",
    } = .{},

    pub const Type = enum {
        box,
        text,
        image,
    };

    pub const Layout = struct {
        width: Size = .auto,
        height: Size = .auto,
        padding: EdgeInsets = .{},
        container: ?enum { row } = null,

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

        pub const EdgeInsets = struct {
            left: f16 = 0,
            top: f16 = 0,
            right: f16 = 0,
            bottom: f16 = 0,

            pub fn get32(self: EdgeInsets, comptime field: std.meta.FieldEnum(EdgeInsets)) f32 {
                return @floatCast(@field(self, @tagName(field)));
            }

            pub fn horizontal(self: EdgeInsets) f32 {
                return self.get32(.left) + self.get32(.right);
            }

            pub fn vertical(self: EdgeInsets) f32 {
                return self.get32(.top) + self.get32(.bottom);
            }
        };
    };

    pub const Style = struct {
        color: u32 = 0xFFFFFFFF,
        corner_radius: f32 = 0,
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
                const text = text_store.retreive(self.text_ix.?);

                const w = text_data.measureWidth(text);
                break :b .{
                    w,
                    text_data.font_size,
                };
            },
            // TODO
            .image => unreachable,
        };
    }
};

test "sanity" {
    const alloc = std.testing.allocator;
    var textr: render.Text = try .init(@embedFile("../res/Hack-Regular.ttf"), alloc, .{});
    try textr.setCurFontSize(alloc, .int(24));
    var state: ui.Ui = .init(textr);
    defer state.deinit(alloc);

    var treeb: Tree.Builder = .{};
    defer treeb.inner.deinit(alloc);

    const root_ix = try treeb.append(alloc, .{
        .type = .box,
        .style = .{ .color = 0xFF336699, .corner_radius = 4 },
        .layout = .{
            .width = .{ .type = .fixed, .px = 50 },
            .height = .{ .type = .fixed, .px = 50 },
        },
    });

    const text_id = try state.text.intern("Hello, World", alloc);
    const c0_ix = try treeb.append(alloc, .{
        .parent = root_ix,
        .type = .text,
        .layout = .{},
        .text_ix = text_id,
    });
    treeb.inner.slice().items(.child_start)[root_ix] = c0_ix;

    const c1_ix = try treeb.append(alloc, .{
        .parent = root_ix,
        .type = .box,
        .style = .{ .color = 0xFF112233, .corner_radius = 2 },
        .layout = .{
            .width = .{ .type = .fixed, .px = 10 },
            .height = .{ .type = .fixed, .px = 10 },
        },
        .text_ix = text_id,
    });
    treeb.inner.slice().items(.next_sibling)[c0_ix] = c1_ix;

    var tree = treeb.toSlice();

    const fd = try textr.getCurFontData();
    try tree.measure(&state.text, &fd);
    const s = tree.inner.items(.measure);
    try std.testing.expectEqualSlices([4]?f32, &.{
        .{ 50, 50, 148.95302, 34 },
        .{ 148.95302, 24, null, null },
        .{ 10, 10, null, null },
    }, s);

    try tree.layout(.init(.{ .x0 = 5, .x1 = 7, .y0 = 105, .y1 = 107 }));
    const p = tree.inner.items(.position);
    try std.testing.expectEqualDeep(math.Cube2.init(.{ .x0 = 5, .x1 = 7, .y0 = 55, .y1 = 57 }), p[0].bounds);
    try std.testing.expectEqualDeep(math.Cube2.init(.{ .x0 = 5, .x1 = 7, .y0 = 55, .y1 = 57 }), p[0].clip);
    try std.testing.expectEqualDeep(math.Cube2.init(.{ .x0 = 5, .x1 = 7, .y0 = 153.95302, .y1 = 31 }), p[1].bounds);
    try std.testing.expectEqualDeep(math.Cube2.init(.{ .x0 = 5, .x1 = 7, .y0 = 153.95302, .y1 = 31 }), p[1].clip);
    try std.testing.expectEqualDeep(math.Cube2.init(.{ .x0 = 5, .x1 = 31, .y0 = 15, .y1 = 41 }), p[2].bounds);
    try std.testing.expectEqualDeep(math.Cube2.init(.{ .x0 = 5, .x1 = 31, .y0 = 15, .y1 = 41 }), p[2].clip);

    var verts: std.ArrayList(XyUvRgba) = .empty;
    defer verts.deinit(alloc);
    var cmds: std.ArrayList(DrawCmd) = .empty;
    defer cmds.deinit(alloc);
    try tree.toVertices(alloc, &state.text, &state.text_renderer, 42, &verts, &cmds);
    try std.testing.expectEqual(@as(usize, 84), verts.items.len);
    try std.testing.expectEqualDeep(XyUvRgba{
        .pos = .init(.{ 5, 7 }),
        .uv_in = .init(.{ 0, 0 }),
        .rgba_in = .init(.{0xFF336699}),
    }, verts.items[0]);
    try std.testing.expectEqualDeep(XyUvRgba{
        .pos = .init(.{ 5, 31 }),
        .uv_in = .init(.{ 0, 0 }),
        .rgba_in = .init(.{0xFF112233}),
    }, verts.items[78]);
    try std.testing.expectEqualSlices(DrawCmd, &.{
        .{ .node_ix = root_ix, .texture_id = 42, .bounds = p[0].bounds, .clip = p[0].clip, .total_size = .init(.{ 50, 50 }), .corner_radius = 4, .vertex_start = 0, .vertex_count = 6 },
        .{ .node_ix = c0_ix, .texture_id = state.text_renderer.cur_texture.?, .bounds = p[1].bounds, .clip = p[1].clip, .total_size = .init(.{ 1, 1 }), .vertex_start = 6, .vertex_count = 72 },
        .{ .node_ix = c1_ix, .texture_id = 42, .bounds = p[2].bounds, .clip = p[2].clip, .total_size = .init(.{ 10, 10 }), .corner_radius = 2, .vertex_start = 78, .vertex_count = 6 },
    }, cmds.items);
}
