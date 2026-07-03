const std = @import("std");
const grid = @import("../grid.zig");
const Storage = @import("../Storage.zig");

const GridIx = grid.Coord(isize);
const Cell = grid.Cell(Variant.Value);

const Self = @This();

next: ?*Self,
prev: ?*Self,
value: Variant.Value,

pub const Variant = enum {
    const VSelf = @This();
    cell,
    cluster,
    tabular,

    pub const Value = union(VSelf) {
        cell: *Cell,
        cluster: []Cell,
        tabular: ColumnarTable,

        pub const ColumnarTable = struct {
            top_left: GridIx,
            row_len: isize,
            columns: std.ArrayList(Col),

            pub const Col = struct {
                name: []const u8,
                data: Storage.Field.Slice,
            };
        };
    };
};

/// constant time inserts,
pub const List = struct {
    pool: std.heap.MemoryPool(Self),
    head: ?*Self,

    pub fn init(alc: std.mem.allocator) @This() {
        return .{
            .pool = std.heap.MemoryPool(Self).init(alc),
            .head = null,
        };
    }

    pub fn append(self: *@This(), value: Variant.Value) !void {
        const n = try self.pool.create();
        n.* = .{
            .next = self.head,
            .variant = value,
        };

        self.head = n;
    }

    pub fn removeNext(self: *@This(), node: *Self) void {
        _ = self;
        _ = node;
    }
};
