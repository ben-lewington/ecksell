const std = @import("std");

pub fn SegList(comptime T: type, comptime options: struct {
    Len: type = usize,
    first_seg_size_bytes: usize = std.heap.pageSize(),
}) type {
    const first_seg_log2 = std.math.log2_int_ceil(usize, options.first_seg_size_bytes);
    const first_seg_size_bytes = options.first_seg_size_bytes;
    const first_seg_num_elems = @max(1, first_seg_size_bytes / @sizeOf(T));
    const total_shelves = @bitSizeOf(options.Len) - (@log2(@as(f16, first_seg_num_elems)) + 1);

    // const BoxIndex = std.math.IntFittingRange(0, 1 << (total_shelves));

    return struct {
        segments: [total_shelves][*]T = undefined,
        segments_ix: i16 = -1,
        len: options.Len = 0,

        const Self = @This();
        pub fn deinit(self: *Self, alloc: std.mem.Allocator) void {
            if (self.segments_ix < 0) return;
            for (self.segments[0..@intCast(self.segments_ix + 1)], 0..) |sbuf, ix| {
                alloc.free(sbuf[0..segIxToBufSize(@intCast(ix))]);
            }
        }

        fn segIxToBufSize(seg_ix: i16) usize {
            const next_cap_log2: i16 = @as(i16, first_seg_log2) + seg_ix;
            const next_size_bytes = @as(usize, 1) << @intCast(next_cap_log2);
            return next_size_bytes / @sizeOf(T);
        }

        pub fn segmentsSlice(self: *Self, seg_ix: i16) []const T {
            return self.segments[@intCast(seg_ix)][0..segIxToBufSize(seg_ix)];
        }

        pub fn allocNext(self: *Self, alloc: std.mem.Allocator) !void {
            const seg_ix: i16 = self.segments_ix + 1;
            const buf = try alloc.alloc(T, segIxToBufSize(seg_ix));
            self.segments[@intCast(seg_ix)] = buf.ptr;
            self.segments_ix = seg_ix;
        }

        pub fn capacity(self: *Self) usize {
            return totalCapUpTo(self.segments_ix + 1);
        }

        pub fn totalCapUpTo(segments_ix: i16) usize {
            return first_seg_num_elems * (std.math.pow(usize, 2, @intCast(segments_ix)) - 1);
        }

        pub fn append(self: *Self, item: T) !void {
            if (self.len == self.capacity()) return error.CurrentBlockFull;
            std.debug.assert(self.len < self.capacity());
            const last_block_len = self.len - totalCapUpTo(self.segments_ix);
            self.segments[@intCast(self.segments_ix)][last_block_len] = item;
            self.len += 1;
        }

        pub fn appendSlice(self: *Self, items: []const T) !usize {
            const cap = self.capacity();
            if (self.len == cap) return error.CurrentBlockFull;
            std.debug.assert(self.len < cap);
            const write_len = @min(cap - self.len, items.len);
            @memcpy(
                self.segments[@intCast(self.segments_ix)][self.len .. self.len + write_len],
                items[0..write_len],
            );
            self.len += write_len;

            return write_len;
        }

        pub fn appendAlloc(self: *Self, alloc: std.mem.Allocator, item: T) !void {
            if (self.len == self.capacity()) try self.allocNext(alloc);
            self.segments[@intCast(self.segments_ix)][self.len - totalCapUpTo(self.segments_ix)] = item;
            self.len += 1;
        }

        pub fn appendSliceAlloc(self: *Self, alloc: std.mem.Allocator, items: []const T) !void {
            if (self.len == self.capacity()) try self.allocNext(alloc);
            var written = self.appendSlice(items);
            while (written < items.len) {
                try self.allocNext(alloc);
                written += self.appendSlice(items[written..]);
            }
        }
    };
}

test {
    var sl: SegList(usize, .{ .Len = usize }) = .{};

    defer sl.deinit(std.testing.allocator);

    try std.testing.expectError(error.CurrentBlockFull, sl.append(0));
    try sl.allocNext(std.testing.allocator);
    try sl.append(1);
    try std.testing.expectEqualSlices(usize, &.{1}, sl.segments[0][0..sl.len]);
    const n = 512;
    const si: [n]usize = .{1} ** n;
    const s: []const usize = si[0..n];

    const written = try sl.appendSlice(s);
    try std.testing.expectEqual(511, written);
    try std.testing.expectError(error.CurrentBlockFull, sl.appendSlice(s[written..]));
}

pub const Table = struct {};

pub const Schema = struct {
    tape: []Type,
    offsets: []u32,
};

pub const Type = packed union(u64) {
    pub const Tag = enum(u4) {
        base,
        composite,
    };

    pub fn tag(self: Type) Tag {
        return takeTopEnum(Type, Tag, self);
    }

    /// the "sized" types within the system.
    /// these consist of primitives, fixed len arrays of primitives,
    /// and variable arrays of primitives
    base: packed struct {
        tag: Tag = .base,
        layout: enum(u4) {
            primitive = 0,
            array = 1,
            @"var" = 2,
        },
        inner: Primitive,
        len: u32,

        pub const Primitive = packed union(u8) {
            null: packed struct {
                tag: Primitive.Tag = .null,
                _: u4 = 0,
            },
            int: packed struct {
                tag: Primitive.Tag = .int,
                nullable: u1,
                unsigned: u1 = 0,
                bit_width: enum(u3) {
                    @"1" = 0,
                    @"8" = 1,
                    @"16" = 2,
                    @"32" = 3,
                    @"64" = 4,
                    @"128" = 5,
                    @"256" = 6,
                    @"512" = 7,

                    pub fn bitSize(self: @This()) usize {
                        const ev = @intFromEnum(self);
                        return std.math.pow(usize, 2, ev + if (ev == 0) 0 else 2);
                    }
                },
            },
            float: packed struct {
                tag: Primitive.Tag = .float,
                nullable: u1,
                bit_width: enum(u2) {
                    @"8" = 0,
                    @"16" = 1,
                    @"32" = 2,
                    @"64" = 3,

                    pub fn bitSize(self: @This()) usize {
                        return std.math.pow(usize, 2, @intFromEnum(self) + 3);
                    }
                },
                _: u1 = 0,
            },

            pub fn tag(self: Primitive) Primitive.Tag {
                return takeTopEnum(Primitive, Primitive.Tag, self);
            }

            pub const Tag = enum(u3) {
                null = 0,
                int = 1,
                float = 2,
            };
        };
    },
    /// types which are composed of other types (base or composite).
    /// these include fixed and variable arrays of other composite types,
    /// product types (i.e. structs and tuples), and sum types (unions).
    composite: packed struct {
        tag: Tag = .composite,
        layout: packed union(u12) {
            array: packed struct {
                inner: Layout = .array,
                nullable: u1,
                _: u7,
            },
            @"var": packed struct {
                inner: Layout = .@"var",
                nullable: u1,
                _: u7,
            },
            product: packed struct {
                inner: Layout = .product,
                nullable: u1,
                _: u7,
            },
            sum: packed struct {
                inner: Layout = .sum,
                nullable: u1,
                dense: u1,
                _: u6,
            },

            pub const Layout = enum(u4) {
                array = 0,
                @"var" = 1,
                product = 2,
                sum = 3,
                _,
            };
        },
        span: u16,
    },
};

pub fn takeTopEnum(comptime T: type, comptime E: type, t: T) E {
    _ = @typeInfo(E).@"enum";
    const BInt = @typeInfo(T).@"struct".backing_integer.?;
    const self_int: BInt = @bitCast(t);
    const s = @sizeOf(T) - @sizeOf(E);
    const ev: @typeInfo(E).@"enum".tag_type = @truncate(self_int >> s);
    return @enumFromInt(ev);
}

test {
    std.testing.refAllDecls(@This());
}
