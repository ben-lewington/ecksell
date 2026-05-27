const std = @import("std");

pub const Table = struct {

};

pub const Schema = struct {
    tape: []Type,
    offsets: []u32,
};

pub const Type = packed union(u64) {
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
                inner: Layout = .array,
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

    pub fn tag(self: Type) Tag {
        return takeTopEnum(Type, Tag, self);
    }

    pub const Tag = enum(u4) {
        base,
        composite,
    };
};

pub fn takeTopEnum(comptime T: type, comptime E: type, t: T) E {
    _ = @typeInfo(E).@"enum";
    const BInt = @typeInfo(T).@"struct".backing_integer.?;
    const self_int: BInt = @bitCast(t);
    const s = @sizeOf(T) - @sizeOf(E);
    const ev: @typeInfo(E).@"enum".tag_type = @truncate(self_int >> s);
    return @enumFromInt(ev);
}
