const std = @import("std");
const Tree = @import("../Tree.zig");
const ui = @import("../root.zig");
const Component = @import("../Component.zig");
const Input = @This();

input_text_ix: ui.TextIx,
input_box_layout: ui.Tree.Node.Layout,
input_box_style: ui.Tree.Node.Style,
text_color: u32,

const vtable: Component.VTable = .{
    .buildUi = &buildUi,
};

pub fn init(
    text_store: *ui.TextStore,
    alloc: std.mem.Allocator,
    input_box_layout: ui.Tree.Node.Layout,
    input_box_style: ui.Tree.Node.Style,
    text_color: u32,
) !Input {
    const input_text_ix = try text_store.newMutable(alloc, .{});

    return .{
        .input_text_ix = input_text_ix,
        .input_box_layout = input_box_layout,
        .input_box_style = input_box_style,
        .text_color = text_color,
    };
}

pub fn component(self: *Input) Component {
    return .{
        .ptr = @ptrCast(self),
        .vtable = &vtable,
    };
}

pub fn buildUi(this: *anyopaque, tree_b: *Tree.Builder, alloc: std.mem.Allocator) !Tree.NodeIx {
    const self: *Input = @ptrCast(@alignCast(this));
    std.debug.assert(self.input_text_ix.mutable);

    const input_ix = try tree_b.append(alloc, .{
        .type = .box,
        .layout = self.input_box_layout,
        .style = self.input_box_style,
    });
    const input_text_nodeix = try tree_b.append(alloc, .{
        .parent = input_ix,
        .type = .text,
        .text_ix = self.input_text_ix,
        .style = .{ .color = self.text_color },
    });
    tree_b.inner.slice().items(.child_start)[input_ix] = input_text_nodeix;
    return input_ix;
}
