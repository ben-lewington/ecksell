const std = @import("std");
const Tree = @import("../Tree.zig");
const ui = @import("../root.zig");
const Component = @import("../Component.zig");
const Button = @This();

button_layout: Tree.Node.Layout,
button_style: Tree.Node.Style,
text_style: Tree.Node.Style,
text_ix: ui.TextIx,

const vtable: Component.VTable = .{
    .buildUi = &buildUi,
};

pub fn init(
    text_store: *ui.TextStore,
    alloc: std.mem.Allocator,
    button_layout: Tree.Node.Layout,
    button_style: Tree.Node.Style,
    text_content: []const u8,
    text_style: Tree.Node.Style,
) !Button {
    const text_ix = try text_store.intern(text_content, alloc);
    return .{
        .button_layout = button_layout,
        .button_style = button_style,
        .text_style = text_style,
        .text_ix = text_ix,
    };
}

pub fn component(self: *Button) Component {
    return .{
        .ptr = @ptrCast(self),
        .vtable = &vtable,
    };
}

pub fn buildUi(this: *anyopaque, tree_b: *Tree.Builder, alloc: std.mem.Allocator) !Tree.NodeIx {
    const self: *Button = @ptrCast(@alignCast(this));
    const box_ix = try tree_b.append(alloc, .{
        .type = .box,
        .layout = self.button_layout,
        .style = self.button_style,
    });
    const text_node_ix = try tree_b.append(alloc, .{
        .parent = box_ix,
        .type = .text,
        .text_ix = self.text_ix,
        .style = self.text_style,
    });
    tree_b.inner.slice().items(.child_start)[box_ix] = text_node_ix;
    return box_ix;
}
