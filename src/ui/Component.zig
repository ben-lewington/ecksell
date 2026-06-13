/// A shared comptime/runtime interface that represents a UI component.
///
const std = @import("std");
const Tree = @import("Tree.zig");
const ui = @import("root.zig");
const Component = @This();

ptr: *anyopaque,
vtable: *const VTable,

pub const VTable = struct {
    buildUi: *const fn (*anyopaque, *Tree.Builder, std.mem.Allocator) anyerror!ui.NodeIx,
};

pub fn buildUi(self: Component, tree_builder: *Tree.Builder, alloc: *std.mem.Allocator) !ui.NodeIx {
    return try self.vtable.buildUi(self.ptr, tree_builder, alloc);
}
