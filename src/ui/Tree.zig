const std = @import("std");
const math = @import("math");
const render = @import("../zl.zig").render;
const XyUvRgba = render.XyUvRgba;
const ui = @import("root.zig");
pub const NodeIx = ui.NodeIx;
const Tree = @This();

const NodesSoa = std.MultiArrayList(Node);
const hover_color = 0xFFFFCC66;

inner: NodesSoa.Slice,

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
        spacing: BoxSpacing = .{},
        container: ?enum { row } = null,
        overflow: [2]Overflow = @splat(.visible),
        scroll: math.Vec2 = .@"0",

        pub const Overflow = enum {
            visible,
            clip,
            scroll,
            wrap,
            ellipsis,
        };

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

        pub const BoxSpacing = struct {
            left: Edge = .{},
            top: Edge = .{},
            right: Edge = .{},
            bottom: Edge = .{},

            pub const Edge = struct {
                out: f16 = 0,
                in: f16 = 0,

                pub fn init(margin: f16, padding: f16) Edge {
                    return .{
                        .out = margin,
                        .in = padding,
                    };
                }

                pub fn initPadding(value: f16) Edge {
                    return .{ .in = value };
                }

                pub fn initMargin(value: f16) Edge {
                    return .{ .out = value };
                }
            };

            const Side = std.meta.FieldEnum(BoxSpacing);
            const Orientation = std.meta.FieldEnum(Edge);

            pub fn get(self: BoxSpacing, comptime field: Side, comptime orient: Orientation) f32 {
                return @floatCast(@field(@field(self, @tagName(field)), @tagName(orient)));
            }

            pub fn horizontal(self: BoxSpacing, comptime orient: Orientation) f32 {
                return self.get(.left, orient) + self.get(.right, orient);
            }

            pub fn vertical(self: BoxSpacing, comptime orient: Orientation) f32 {
                return self.get(.top, orient) + self.get(.bottom, orient);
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
        switch (cti.size) {
            .one => {},
            else => @compileError("expected pointer to a type that implements component, got " ++ @typeName(PtrC)),
        }
        const C = cti.child;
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
    const spacing = node.layout.spacing;
    if (meas_x) |*mx| mx.* += spacing.horizontal(.in);
    if (meas_y) |*my| my.* += spacing.vertical(.in);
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
        const w, const h = self.measuredOuterSize(r_ix);
        const spacing = self.inner.items(.layout)[r_ix].spacing;
        const bounds: math.Cube2 = .init(.{
            .x0 = x,
            .x1 = cur_y + spacing.get(.top, .out),
            .y0 = x + w,
            .y1 = cur_y + h - spacing.get(.bottom, .out),
        });
        try self.layoutNode(r_ix, bounds, window_bounds);
        cur_y += h;
    }
}

pub fn layoutNode(self: *Tree, node_ix: NodeIx, bounds: math.Cube2, clip: math.Cube2) !void {
    const meas = self.inner.items(.measure)[node_ix];
    const layout_items = self.inner.items(.layout);

    const meas_x, const meas_y, const child_meas_x, const child_meas_y = meas;
    const w, const h = @as([2]f32, switch (layout_items[node_ix].width.type) {
        .fixed => .{ meas_x.?, meas_y.? },
        .min => .{
            @max(meas_x orelse 0, child_meas_x orelse 0),
            @max(meas_y orelse 0, child_meas_y orelse 0),
        },
        .max => .{ bounds.sideLen(0), bounds.sideLen(1) },
    });

    const x, const y = .{ bounds.get(.x, 0), bounds.get(.x, 1) };
    const node_bounds: math.Cube2 = .init(.{
        .x0 = x,
        .x1 = y,
        .y0 = x + w,
        .y1 = y + h,
    });
    var node_clip: math.Cube2 = undefined;
    math.Cube2.calcIntersection(bounds, clip, &node_clip);
    self.inner.items(.position)[node_ix] = .{
        .bounds = node_bounds,
        .clip = node_clip,
    };

    const layo = &layout_items[node_ix];
    const spacing = layo.spacing;
    const content_w = child_meas_x orelse 0;
    const content_h = child_meas_y orelse 0;

    layo.scroll.data[0] = switch (layo.overflow[0]) {
        .visible, .clip => 0,
        .scroll => @max(content_w - node_bounds.sideLen(0), 0),
        .wrap, .ellipsis => unreachable,
    };
    layo.scroll.data[1] = switch (layo.overflow[1]) {
        .visible, .clip => 0,
        .scroll => @max(content_h - node_bounds.sideLen(1), 0),
        .wrap, .ellipsis => unreachable,
    };

    const scroll_x, const scroll_y = layo.scroll.data;
    const child_x = x + spacing.get(.left, .in) - scroll_x;
    var cur_y = y + spacing.get(.top, .in) - scroll_y;
    var child_ix = self.inner.items(.child_start)[node_ix];
    while (child_ix) |ch_ix| {
        const ch_w, const ch_h = self.measuredOuterSize(ch_ix);
        const ch_spacing = self.inner.items(.layout)[ch_ix].spacing;
        const child_bounds: math.Cube2 = .init(.{
            .x0 = child_x + ch_spacing.get(.left, .out),
            .x1 = cur_y + ch_spacing.get(.top, .out),
            .y0 = child_x + ch_w - ch_spacing.get(.right, .out),
            .y1 = cur_y + ch_h - ch_spacing.get(.bottom, .out),
        });
        try self.layoutNode(ch_ix, child_bounds, node_clip);
        cur_y += ch_h;
        child_ix = self.inner.items(.next_sibling)[ch_ix];
    }
}

fn measuredOuterSize(self: *const Tree, node_ix: NodeIx) [2]f32 {
    const w, const h = self.measuredSize(node_ix);
    const spacing = self.inner.items(.layout)[node_ix].spacing;
    return .{
        w + spacing.horizontal(.out),
        h + spacing.vertical(.out),
    };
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

pub const Display = struct {
    vertices: std.ArrayList(XyUvRgba) = .empty,
    draw_cmds: std.ArrayList(DrawCmd) = .empty,

    pub fn clearRetainingCapacity(self: *Display) void {
        self.vertices.clearRetainingCapacity();
        self.draw_cmds.clearRetainingCapacity();
    }

    pub fn deinit(self: *Display, alloc: std.mem.Allocator) void {
        self.vertices.deinit(alloc);
        self.draw_cmds.deinit(alloc);
    }
};

pub fn buildDisplay(
    self: *Tree,
    alloc: std.mem.Allocator,
    text_store: *const ui.TextStore,
    text_renderer: *const render.Text,
    white_texture: render.gl.GLuint,
    hovered_node: ?NodeIx,
    out: *Display,
) !void {
    var root_ix: ?NodeIx = 0;
    while (root_ix) |r_ix| {
        try self.nodeToVertices(r_ix, alloc, text_store, text_renderer, white_texture, hovered_node, out);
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

fn nodeToVertices(
    self: *Tree,
    node_ix: NodeIx,
    alloc: std.mem.Allocator,
    text_store: *const ui.TextStore,
    text_renderer: *const render.Text,
    white_texture: render.gl.GLuint,
    hovered_node: ?NodeIx,
    out: *Display,
) !void {
    const node = self.inner.get(@intCast(node_ix));

    switch (node.type) {
        .box => {
            const start = out.vertices.items.len;
            const color = if (hovered_node == node_ix) hover_color else node.style.color;
            var b_it = node.position.bounds.iterateRenderVertices();
            while (b_it.next()) |v| {
                try out.vertices.append(alloc, .{
                    .pos = v.pos,
                    .uv = v.uv,
                    .rgba = .init(.{color}),
                });
            }

            try out.draw_cmds.append(alloc, .{
                .node_ix = node_ix,
                .texture_id = white_texture,
                .bounds = node.position.bounds,
                .clip = node.position.clip,
                .total_size = .init(.{ node.position.bounds.sideLen(0), node.position.bounds.sideLen(1) }),
                .corner_radius = node.style.corner_radius,
                .vertex_start = start,
                .vertex_count = out.vertices.items.len - start,
            });

            var child_ix = self.inner.items(.child_start)[node_ix];
            while (child_ix) |ch_ix| {
                try self.nodeToVertices(ch_ix, alloc, text_store, text_renderer, white_texture, hovered_node, out);
                child_ix = self.inner.items(.next_sibling)[ch_ix];
            }
        },
        .text => {
            std.debug.assert(node.text_ix != null);
            const start = out.vertices.items.len;
            _ = try text_renderer.pushTextVerts(
                alloc,
                text_store.retreive(node.text_ix.?),
                .{ node.position.bounds.get(.x, 0), node.position.bounds.get(.x, 1) },
                node.style.color,
                &out.vertices,
            );

            try out.draw_cmds.append(alloc, .{
                .node_ix = node_ix,
                .texture_id = text_renderer.cur_texture orelse return error.NoFontTexture,
                .bounds = node.position.bounds,
                .clip = node.position.clip,
                .total_size = .init(.{ 1, 1 }),
                .corner_radius = 0,
                .vertex_start = start,
                .vertex_count = out.vertices.items.len - start,
            });
        },
        .image => unreachable,
    }
}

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
    try std.testing.expectEqualDeep(
        math.Cube2.init(.{ .x0 = 5, .x1 = 7, .y0 = 55, .y1 = 57 }),
        p[0].bounds,
    );
    try std.testing.expectEqualDeep(
        math.Cube2.init(.{ .x0 = 5, .x1 = 7, .y0 = 55, .y1 = 57 }),
        p[0].clip,
    );
    try std.testing.expectEqualDeep(
        math.Cube2.init(.{ .x0 = 5, .x1 = 7, .y0 = 153.95302, .y1 = 31 }),
        p[1].bounds,
    );
    try std.testing.expectEqualDeep(
        math.Cube2.init(.{ .x0 = 5, .x1 = 7, .y0 = 55, .y1 = 31 }),
        p[1].clip,
    );
    try std.testing.expectEqualDeep(
        math.Cube2.init(.{ .x0 = 5, .x1 = 31, .y0 = 15, .y1 = 41 }),
        p[2].bounds,
    );
    try std.testing.expectEqualDeep(
        math.Cube2.init(.{ .x0 = 5, .x1 = 31, .y0 = 15, .y1 = 41 }),
        p[2].clip,
    );

    var disp: Display = .{};
    defer disp.deinit(alloc);
    try tree.buildDisplay(alloc, &state.text, &state.text_renderer, 42, null, &disp);
    try std.testing.expectEqual(@as(usize, 84), disp.vertices.items.len);
    try std.testing.expectEqualDeep(XyUvRgba{
        .pos = .init(.{ 5, 7 }),
        .uv = .init(.{ 0, 0 }),
        .rgba = .init(.{0xFF336699}),
    }, disp.vertices.items[0]);
    try std.testing.expectEqualDeep(XyUvRgba{
        .pos = .init(.{ 5, 31 }),
        .uv = .init(.{ 0, 0 }),
        .rgba = .init(.{0xFF112233}),
    }, disp.vertices.items[78]);
    try std.testing.expectEqualSlices(DrawCmd, &.{
        .{ .node_ix = root_ix, .texture_id = 42, .bounds = p[0].bounds, .clip = p[0].clip, .total_size = .init(.{ 50, 50 }), .corner_radius = 4, .vertex_start = 0, .vertex_count = 6 },
        .{ .node_ix = c0_ix, .texture_id = state.text_renderer.cur_texture.?, .bounds = p[1].bounds, .clip = p[1].clip, .total_size = .init(.{ 1, 1 }), .vertex_start = 6, .vertex_count = 72 },
        .{ .node_ix = c1_ix, .texture_id = 42, .bounds = p[2].bounds, .clip = p[2].clip, .total_size = .init(.{ 10, 10 }), .corner_radius = 2, .vertex_start = 78, .vertex_count = 6 },
    }, disp.draw_cmds.items);
}
