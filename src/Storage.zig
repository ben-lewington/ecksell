const std = @import("std");
const math = @import("math");
const Lattice2 = math.Vector(2, isize);

const str = []const u8;
const Arr = std.ArrayList;
const Cell = struct {
    at: Lattice2,
    contains: Field.Value,
};

store: Heap,
boundary: struct {
    top_left: Lattice2,
    bottom_right: Lattice2,

    pub fn dimensions(self: @This()) Lattice2 {
        var out: Lattice2 = .init(self.top_left.data);
        out.sub(self.bottom_right);
        return out;
    }
},
regions: Arr(Heap.Region.Value),

const SSelf = @This();

pub inline fn hasData(self: *const @This()) bool {
    return self.regions.items.len > 0;
}

pub fn getValueAt(self: *const @This(), ix: Lattice2) ?Field.Value {
    for (self.regions.items) |region| {
        switch (region) {
            .cell => |c_ix| {
                const cell = self.store.cells.items[c_ix.index];
                if (Lattice2.equ(ix, cell.at)) return cell.contents;
            },
            .cluster => |cell_slice| {
                const cells = self.store.cells.items[cell_slice.start..cell_slice.end];
                for (cells) |c| if (Lattice2.equ(ix, c.at)) return c.contents;
            },
            else => std.debug.assert(false),
            // .tabular,
        }
    }
    return null;
}

pub fn storeValueAt(self: *@This(), gpa: std.mem.Allocator, ix: Lattice2, value: []u8) !?Cell {
    var nbors: [8]Cell = undefined;
    var nlen: usize = 0;

    for (self.regions.items) |region| {
        switch (region) {
            .cell => |c_ix| {
                const cell = self.store.cells.items[c_ix.index];
                const delta = Lattice2.binop(.sub, cell.at, ix);

                if (Lattice2.equ(delta, Lattice2.@"0"())) {
                    // std.debug.assert(false);
                    self.store.cells.items[c_ix.index].contents = try self.parseValue(gpa, value);
                    return cell;
                } else if (@abs(delta.x) <= 1 and @abs(delta.y) <= 1) {
                    for (nbors[0..nlen]) |n| {
                        if (Lattice2.equ(n.at, cell.at)) {
                            nbors[nlen] = cell;
                            nlen += 1;
                            break;
                        }
                    }
                }
            },
            .cluster => |cell_slice| {
                const cells = self.store.cells.items[cell_slice.start..cell_slice.end];
                for (cells, 0..) |c, i| {
                    const delta = Lattice2.binop(.sub, c.at, ix);

                    if (Lattice2.equ(delta, Lattice2.@"0"())) {
                        // std.debug.assert(false);
                        self.store.cells.items[cell_slice.start + i].contents = try self.parseValue(gpa, value);
                        return c;
                    } else if (@abs(delta.x) <= 1 and @abs(delta.y) <= 1) {
                        for (nbors[0..nlen]) |n| {
                            if (Lattice2.equ(n.at, c.at)) {
                                nbors[nlen] = c;
                                nlen += 1;
                                break;
                            }
                        }
                    }
                }
            },
            else => std.debug.assert(false),
        }
    }

    var val: Heap.Region.Value = undefined;
    const cell_region_start = self.store.cells.items.len;
    const cell = Cell{ .at = ix, .contents = try self.parseValue(gpa, value) };

    if (nlen > 0) {
        for (nbors[0..nlen]) |n| {
            try self.store.cells.append(gpa, n);
        }
        try self.store.cells.append(gpa, cell);
        val = .{
            .cluster = .{
                .start = cell_region_start,
                .end = self.store.cells.items.len,
            },
        };
    } else {
        try self.store.cells.append(gpa, cell);
        std.log.info("stored {}", .{cell});
        val = .{ .cell = .{ .index = cell_region_start } };
    }
    try self.regions.append(gpa, val);
    return null;
}

pub fn parseValue(self: *SSelf, gpa: std.mem.Allocator, input: []const u8) !Field.Value {
    const i = std.fmt.parseInt(isize, input, 10) catch {
        const f = std.fmt.parseFloat(f32, input) catch {
            const id = self.store.text.items.len;
            try self.store.text.appendSlice(gpa, input);
            return .{ .text = .{ .start = id, .end = self.store.text.items.len } };
        };
        return .{ .real = f };
    };
    return .{ .integer = i };
}

pub const Heap = struct {
    cells: Arr(Cell),
    text: Arr(u8),
    indices: Arr(usize),
    integers: Arr(isize),
    reals: Arr(f32),

    pub fn create() @This() {
        const alc = std.heap.ArenaAllocator.init(std.heap.page_allocator);
        _ = alc;
    }

    pub fn format(value: @This(), comptime _: []const u8, _: std.fmt.FormatOptions, writer: anytype) !void {
        try writer.print("Heap {{ cells: [{s}] }}", .{value.cells.items});
    }


    pub const Region = enum {
        cell,
        cluster,
        tabular,

        pub const Value = union(Region) {
            cell: u32,
            cluster: []const u32,
            tabular: struct {
                at: Lattice2,
                len: usize,
                columns: []const struct {
                    name: []const u8,
                    data: Field.Slice,
                }
            },
        };
    };
};

pub const Field = enum {
    null,
    integer,
    real,
    text,

    const n = @typeInfo(Field).@"enum".fields.len;
    const SliceIx = struct {u32, u32};

    // pub const pallette: [n]rl.Color = [_]rl.Color{
    //     rl.BLUE,
    //     rl.GREEN,
    //     rl.PINK,
    // };

    pub const Value = union(Field) {
        null,
        integer: isize,
        real: f32,
        text: Slice,
    };

    pub const Slice = union(Field) {
        null: []const null,
        integer: []const isize,
        real: []const f32,
        text: []const SliceIx,
    };

};
