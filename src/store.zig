const std = @import("std");

pub const Buffer = [*]align(64) u8;

/// for a usize length (that's 18 quintillion, 446 quadrillion, 744 trillion, 63 billion,
/// 709 million, 551 thousand and 615 rows, should be fine!), the smallest scale of 8 bytes in the
/// first buffer gives a buffer index (61, 7) for std.math.maxInt(usize). using the recommended
/// minumum scale of 512 bytes for the first buffer gives (55, 511) for std.math.maxInt(usize). so
/// in the general case we are wasting a lot of words to express this.
/// However, this makes a ChunkedBuffer 512 bytes, i.e. 8 ChunkedBuffers per page, very easy to
/// track storage.
/// TODO: smaller buffers? use [512]Buffer and build the table on this setup?
const ChunkedBuffer = [64]Buffer;

pub const BitMask = packed struct(u8) {
    @"0": u1 = 0,
    @"1": u1 = 0,
    @"2": u1 = 0,
    @"3": u1 = 0,
    @"4": u1 = 0,
    @"5": u1 = 0,
    @"6": u1 = 0,
    @"7": u1 = 0,
};

pub const ByteScaleLog2 = enum(u6) {
    @"8" = 0,
    @"16" = 1,
    @"32" = 2,
    @"64" = 3,
    @"128" = 4,
    @"256" = 5,
    @"512" = 6,
    @"1024" = 7,
    @"2048" = 8,
    @"4096" = 9,
    @"8192" = 10,
    na = std.math.maxInt(u6),
    _,

    pub fn @"*"(self: ByteScaleLog2, other: ByteScaleLog2) ByteScaleLog2 {
        return @enumFromInt(@intFromEnum(self) + @intFromEnum(other));
    }

    pub fn inc(self: ByteScaleLog2) ByteScaleLog2 {
        return @enumFromInt(@intFromEnum(self) + 1);
    }

    pub fn init(in: u6) ByteScaleLog2 {
        return @enumFromInt(in);
    }

    /// The size of a u8 buffer in this scale
    pub fn toByteSize(self: ByteScaleLog2) usize {
        const adj: u6 = @intFromEnum(self) + 3;
        return @as(usize, 1) << adj;
    }

    /// The byte size of a bitmask buffer in this scale
    pub fn toBitSize(self: ByteScaleLog2) usize {
        return @as(usize, 1) << @intFromEnum(self);
    }

    fn convertBufferIx(self: ByteScaleLog2, ix: usize) struct {
        buffer_ix: usize,
        offset: usize,
    } {
        const adj: u6 = @intFromEnum(self) + 3;
        const n: usize = (ix >> adj) + 1;
        const buffer_ix: usize = @bitSizeOf(usize) - 1 - @clz(n);
        const t = @as(usize, 1) << @intCast(buffer_ix);
        const start: usize = (t - 1) << adj;
        const offset = ix - start;
        return .{ .buffer_ix = buffer_ix, .offset = offset };
    }

    fn allocBufferChunk(
        self: ByteScaleLog2,
        stride_bytes: usize,
        len: ?u32,
        alloc: std.mem.Allocator,
    ) ![*]align(64) u8 {
        if (stride_bytes == 0) {
            return try alloc.alignedAlloc(u8, .@"64", self.toBitSize() * (len orelse 1));
        }
        const buf = try alloc.alignedAlloc(u8, .@"64", self.toByteSize() * stride_bytes * (len orelse 1));
        return buf.ptr;
    }

    test {
        const scale: ByteScaleLog2 = .@"512";
        try std.testing.expectEqual(scale.toByteSize(), 512);
        try std.testing.expectEqual(scale.toBitSize(), 64);
        var sut = scale.convertBufferIx(0);
        try std.testing.expectEqual(@TypeOf(sut){ .buffer_ix = 0, .offset = 0 }, sut);
        sut = scale.convertBufferIx(64);
        try std.testing.expectEqual(@TypeOf(sut){ .buffer_ix = 0, .offset = 64 }, sut);
        sut = scale.convertBufferIx(511);
        try std.testing.expectEqual(@TypeOf(sut){ .buffer_ix = 0, .offset = 511 }, sut);
        sut = scale.convertBufferIx(512);
        try std.testing.expectEqual(@TypeOf(sut){ .buffer_ix = 1, .offset = 0 }, sut);
        sut = scale.convertBufferIx(1023);
        try std.testing.expectEqual(@TypeOf(sut){ .buffer_ix = 1, .offset = 511 }, sut);
        sut = scale.convertBufferIx(1535);
        try std.testing.expectEqual(@TypeOf(sut){ .buffer_ix = 1, .offset = 1023 }, sut);
        sut = scale.convertBufferIx(1536);
        try std.testing.expectEqual(@TypeOf(sut){ .buffer_ix = 2, .offset = 0 }, sut);
        sut = scale.convertBufferIx(3584);
        try std.testing.expectEqual(@TypeOf(sut){ .buffer_ix = 3, .offset = 0 }, sut);
        sut = scale.convertBufferIx(std.math.maxInt(usize));
        try std.testing.expectEqual(@TypeOf(sut){ .buffer_ix = 55, .offset = 511 }, sut);
        const scale1: ByteScaleLog2 = .@"8";
        sut = scale1.convertBufferIx(std.math.maxInt(usize));
        try std.testing.expectEqual(@TypeOf(sut){ .buffer_ix = 61, .offset = 7 }, sut);
    }
};

pub const Table = struct {
    schema: Schema,
    /// for a type of bit width (1 << b),
    /// the first buffer length is 1 << (scale_log2 + b)
    /// each subsequent buffer doubles in size, i.e. 1 << (scale_log2 + b + i)
    /// for bool/int1 buffers (b = 0), the smallest unit we can allocate without wasting space
    /// due to alignment is 64 bytes, which gives 512 bits.
    /// that means the corresponding u8 buffer is 512 bytes, and a u64
    /// buffer is a page.
    scale_log2: ByteScaleLog2 = .@"512",
    /// each type contributes buffers in a known order
    /// e.g. ?u64 would have 2 buffers, a null bitmask ([]BitMask) and a []u64
    /// []const u8 would have 2 buffers, an offsets buffer and a data buffer (mutable)
    /// ?struct { id: u64, name: ?[]const u8 } would have:
    ///   struct   - null    ([]BitMask)
    ///   id       - data    ([]u64)
    ///   name     - null    ([]BitMask)
    ///   name     - offsets ([]u32)
    ///   name     - data    ([]u8)
    /// or 5 buffers.
    buffers: []const ChunkedBuffer = &.{},
    /// this is the number of rows, each buffer should be accessed per it's owning type's semantics
    /// accessing the i-th element looks like using the scale to covert i -> (buf_ix, offset)
    /// buffer = buffers[buffer_ix] (cast to the owning type)
    /// elem = buffer[offset]
    len: usize = 0,

    pub const Builder = struct {
        schema: Schema,
        scale_log2: ByteScaleLog2,
        buffers: std.ArrayList(ChunkedBuffer) = .empty,
        len: usize = 0,

        pub fn init(schema: Schema, scale_log2: ByteScaleLog2, alloc: std.mem.Allocator) !Builder {
            var buffers: std.ArrayList(ChunkedBuffer) = .empty;

            for (schema.offsets) |offs| {
                const t = schema.tape[offs];
                // const sig = t.sig();
                switch (t.tag()) {
                    .base => try t.base.appendBuffers(scale_log2, alloc, &buffers),
                    .composite => try t.composite.appendBuffers(
                        scale_log2,
                        alloc,
                        &buffers,
                        schema.tape[offs + 1 .. t.composite.span - 1],
                    ),
                    .extension => @panic("TODO: extension types"),
                }
            }

            return .{
                .buffers = try buffers.toOwnedSlice(alloc),
                .schema = schema,
                .scale_log2 = scale_log2,
            };
        }

        pub fn initTyped(comptime T: type, scale_log2: ByteScaleLog2, alloc: std.mem.Allocator) !Builder {
            const s: Schema = .initTyped(T);
            return try .init(s, scale_log2, alloc);
        }
    };
};

pub const Schema = struct {
    tape: []const Type,
    offsets: []const u32,

    pub const Builder = struct {
        tape: std.ArrayList(Type) = .empty,
        offsets: std.ArrayList(u32) = .empty,

        pub fn appendBaseBounded(self: *Builder, ty: Type.Base) !void {
            const offs: u32 = @intCast(self.tape.items.len);
            try self.tape.appendBounded(.{ .base = ty });
            try self.offsets.appendBounded(offs);
        }
    };

    fn measureType(comptime C: type) usize {
        comptime var tl = 0;
        switch (@typeInfo(C)) {
            .null, .bool, .int, .float, .array, .@"enum" => tl += 1,
            .pointer => |p| switch (p.size) {
                .slice => tl += 1,
                .one, .c, .many => @compileError("Unhandled pointer type " ++ @typeName(C)),
            },
            .optional => |o| tl += measureType(o.child),
            .@"struct" => |s| {
                tl += 1;
                inline for (s.fields) |sf|
                    tl += comptime measureType(sf.type);
            },
            .@"union" => |u| {
                tl += 1;
                inline for (u.fields) |uf|
                    tl += comptime measureType(uf.type);
            },
            else => @compileError(@typeName(C) ++ " is unhandled"),
        }
        const t = tl;

        return t;
    }

    pub fn pushType(
        comptime T: type,
        tape: *std.ArrayList(Type),
        nullability: Type.Nullability,
    ) void {
        switch (@typeInfo(T)) {
            .null, .bool, .int, .float, .@"enum" => {
                tape.appendBounded(.{ .base = .primitive(.fromType(T), nullability) }) catch unreachable;
            },
            .array => |a| {
                tape.appendBounded(.{ .base = .array(.fromType(a.child), nullability, a.len) }) catch unreachable;
            },
            .pointer => |p| switch (p.size) {
                .slice => {
                    tape.appendBounded(.{
                        .base = .@"var"(.fromType(p.child), nullability, .@"32"),
                    }) catch unreachable;
                },
                .one, .c, .many => @compileError("Unhandled pointer type " ++ @typeName(T)),
            },
            .optional => |o| pushType(o.child, tape, .null),
            .@"struct" => |s| {
                const cur = tape.items.len;
                tape.appendBounded(.{ .composite = .@"*"(nullability, 0) }) catch unreachable;
                for (s.fields) |sf|
                    pushType(sf.type, tape, nullability);

                const e = tape.items.len;
                tape.items[cur].composite.span = e - cur + 1;
            },
            .@"union" => |u| {
                const cur = tape.items.len;
                tape.appendBounded(.{ .composite = .@"+"(nullability, 0, .@"32") }) catch unreachable;
                for (u.fields) |uf|
                    pushType(uf.type, tape, nullability);

                const e = tape.items.len;
                tape.items[cur].composite.span = e - cur + 1;
            },
            else => @compileError(@typeName(T) ++ " is unhandled"),
        }
    }

    pub fn initTyped(comptime T: type) Schema {
        const t, const o = comptime b: {
            const ti = @typeInfo(T).@"struct";
            const offsets_len = ti.fields.len;
            const tape_len = measureType(T);
            var tape_buf: [tape_len]Type = undefined;
            var offsets_buf: [ti.fields.len]u32 = undefined;
            var tape: std.ArrayList(Type) = .initBuffer(&tape_buf);
            for (ti.fields, 0..) |tf, i| {
                const cur_offs = tape.items.len;
                offsets_buf[i] = cur_offs;
                pushType(tf.type, &tape, .not_null);
            }
            const t = tape_buf;
            const o = offsets_buf;
            break :b .{ t[0..tape_len], o[0..offsets_len] };
        };
        return .{ .tape = t, .offsets = o };
    }

    pub fn format(self: Schema, w: *std.Io.Writer) !void {
        try w.writeAll("schema: \n");
        for (self.offsets, 0..) |offs, ix| {
            try w.print("  {}: ", .{ix});
            const ty = self.tape[offs];
            switch (ty.tag()) {
                .base => try w.print("{f}\n", .{ty.base}),
                .composite => {
                    const c = ty.composite;
                    try w.print("{f}\n", .{c});
                    const s = self.tape[ix + 1 .. ix + c.span];
                    for (s, 0..) |cty, i| {
                        switch (cty.tag()) {
                            .base => try w.print("    {}: {f}\n", .{ i, cty.base }),
                            .composite => {},
                            .extension => {},
                        }
                    }
                },
                .extension => @panic("TODO: extension types"),
            }
        }
    }

    test {
        const Foo = struct {
            id: usize,
            name: ?[]const u8,
            data: struct {
                foo: u1,
                bar: union {
                    baz: f64,
                    bat: f32,
                },
            },
        };
        try std.testing.expectEqual(8, measureType(Foo));

        const Bar = struct {
            a: union {
                id: u32,
                name: []const u8,
                extra: struct {
                    a: bool,
                    b: f32,
                },
            },
        };

        const s: Schema = .initTyped(Foo);
        std.debug.print("{f}", .{s});

        const s1: Schema = .initTyped(Bar);
        std.debug.print("{f}", .{s1});
    }
};

test {
    const s: Schema = .{
        .tape = &.{
            .{ .base = .primitive(.u64, .not_null) },
            .{ .composite = .@"*"(.not_null, 3) },
            .{ .base = .primitive(.f32, .null) },
            .{ .base = .@"var"(.u8, .null, .@"32") },
            .{ .base = .array(.f64, .null, 4) },
        },
        .offsets = &.{ 0, 1, 4 },
    };

    std.debug.print("{f}\n", .{s});
}

pub const Type = packed union(u64) {
    /// primitives, fixed length and dynamic arrays of primitives
    base: Base,
    /// sum and product types
    composite: Composite,
    /// extensions must be a 30-bit packed struct/union that fits in inner
    extension: packed struct {
        tag: Tag = .extension,
        inner: u30,
        span: u32,
    },

    pub const Nullability = enum(u1) {
        null = 0,
        not_null = 1,
    };

    pub const IndexStride = enum(u6) {
        na = 0,
        @"32" = 5,
        @"64" = 6,
        _,

        pub fn toBitSize(self: IndexStride) usize {
            return @as(usize, 1) << @intFromEnum(self);
        }

        pub fn toByteSize(self: IndexStride) usize {
            const adj: u6 = @intFromEnum(self) - 3;
            return @as(usize, 1) << adj;
        }
    };

    pub const Base = packed struct(u64) {
        tag: Tag = .base,
        nullability: Nullability,
        layout: enum(u4) {
            primitive = 0,
            array = 1,
            @"var" = 2,
        },
        inner: Primitive,
        var_index_log2: IndexStride = .na,
        _: u7 = 0,
        len: u32 = 0,

        pub fn primitive(prim: Primitive, nullability: Nullability) Base {
            return .{
                .nullability = nullability,
                .layout = .primitive,
                .inner = prim,
            };
        }

        pub fn array(prim: Primitive, nullability: Nullability, len: u32) Base {
            return .{
                .nullability = nullability,
                .layout = .array,
                .inner = prim,
                .len = len,
            };
        }

        pub fn @"var"(prim: Primitive, nullability: Nullability, index_log2: IndexStride) Base {
            return .{
                .nullability = nullability,
                .layout = .@"var",
                .inner = prim,
                .var_index_log2 = index_log2,
            };
        }

        pub fn appendBuffers(
            self: Base,
            scale_log2: ByteScaleLog2,
            alloc: std.mem.Allocator,
            buffers: *std.ArrayList([64][*]u8),
        ) !void {
            var cb: ChunkedBuffer = undefined;
            if (self.nullability == .null) {
                cb[0] = try scale_log2.allocBufferChunk(0, null, alloc);
                try buffers.append(alloc, cb);
                cb = undefined;
            }
            switch (self.layout) {
                .primitive => {
                    cb[0] = try scale_log2.allocBufferChunk(self.inner.byteSize(), null, alloc);
                    try buffers.append(alloc, cb);
                    cb = undefined;
                },
                .array => {
                    cb[0] = try scale_log2.allocBufferChunk(self.inner.byteSize(), self.len, alloc);
                    try buffers.append(alloc, cb);
                    cb = undefined;
                },
                .@"var" => {
                    cb[0] = try scale_log2.allocBufferChunk(self.var_index_log2.toByteSize(), self.len, alloc);
                    try buffers.append(alloc, cb);

                    cb = undefined;
                    // how long is a piece of string?? we use the conservative estimate that each
                    // array will have an average length of 8 elements.
                    // this buffer is not stable in memory
                    cb[0] = try scale_log2.allocBufferChunk(self.inner.byteSize(), 8, alloc);
                    try buffers.append(alloc, cb);
                    cb = undefined;
                },
            }
        }

        pub fn format(self: Base, w: *std.Io.Writer) !void {
            switch (self.layout) {
                .primitive => try w.print("{s}{f}", .{ if (self.nullability == .null) "?" else "", self.inner }),
                .array => try w.print("{s}[{}]{f}", .{ if (self.nullability == .null) "?" else "", self.len, self.inner }),
                .@"var" => try w.print("{s}[]{f}", .{ if (self.nullability == .null) "?" else "", self.inner }),
            }
        }
    };

    pub const Composite = packed struct {
        tag: Tag = .composite,
        nullability: Nullability,
        layout: packed union(u2) {
            const L = @This();
            product: packed struct {
                inner: L.Tag = .product,
                _: u1 = 0,
            },
            sum: packed struct {
                inner: L.Tag = .sum,
                dense: u1 = 0,
            },
            pub const @"*": L = .{ .product = .{} };
            pub const @"+": L = .{ .sum = .{} };
            pub const @"+d": L = .{ .sum = .{ .dense = 1 } };

            pub const Product = @FieldType(L, "product");
            pub const Sum = @FieldType(L, "sum");

            pub const Tag = enum(u1) {
                product = 0,
                sum = 1,
            };

            pub fn tag(self: @This()) L.Tag {
                const i: u2 = @bitCast(self);
                return @enumFromInt(@as(u1, @truncate(i)));
            }
        },
        sum_index_log2: IndexStride = .na,
        _: u21 = 0,
        span: u32,

        pub fn @"*"(nullability: Nullability, span: u32) Composite {
            return .{ .nullability = nullability, .layout = .@"*", .span = span };
        }

        pub fn @"+"(nullability: Nullability, span: u32, sum_index_log2: IndexStride) Composite {
            return .{
                .nullability = nullability,
                .layout = .@"+",
                .span = span,
                .sum_index_log2 = sum_index_log2,
            };
        }

        pub fn @"+d"(nullability: Nullability, span: u32, sum_index_log2: IndexStride) Composite {
            return .{
                .nullability = nullability,
                .layout = .@"+d",
                .span = span,
                .sum_index_log2 = sum_index_log2,
            };
        }

        pub fn appendBuffers(
            self: Composite,
            scale_log2: ByteScaleLog2,
            alloc: std.mem.Allocator,
            buffers: *std.ArrayList([64][*]u8),
            child_types: ?[]const Type,
        ) !void {
            const children = if (child_types) |ct| b: {
                if (ct.len != self.span - 1) return error.MalformedChildTapeForComposite;
                break :b ct;
            } else return error.CompositeTypesExpectChildren;

            if (self.nullability == .null) {
                var cb: ChunkedBuffer = undefined;
                cb[0] = try scale_log2.allocBufferChunk(0, null, alloc);
                try buffers.append(alloc, cb);
            }
            switch (self.layout.tag()) {
                .product => {},
                .sum => {
                    const s = self.layout.sum;
                    if (s.dense == 1) {
                        var cb: ChunkedBuffer = undefined;
                        cb[0] = try scale_log2.allocBufferChunk(self.sum_index_log2.toByteSize(), null, alloc);
                        try buffers.append(alloc, cb);
                    }
                    var cb: ChunkedBuffer = undefined;
                    // Type will be it's own TypeId for now, need to deal with +[u8, *[u16, f8]]
                    cb[0] = try scale_log2.allocBufferChunk(8, null, alloc);
                    try buffers.append(alloc, cb);
                },
            }
            for (children, 0..) |ch, i| {
                switch (ch.tag()) {
                    .base => try ch.base.appendBuffers(scale_log2, alloc, buffers),
                    .composite => {
                        try ch.appendBuffers(scale_log2, alloc, buffers, children[i + 1 .. ch.composite.span - 1]);
                    },
                    .extension => @panic("TODO: extension types"),
                }
            }
        }

        pub fn format(self: Composite, w: *std.Io.Writer) !void {
            try w.print("{s}{s}", .{ if (self.nullability == .null) "?" else "", if (self.layout.tag() == .product) "struct" else "union" });
        }
    };

    pub const Tag = enum(u2) {
        base = 0,
        composite = 1,
        extension = 2,
    };

    pub fn tag(self: Type) Tag {
        const i: u64 = @bitCast(self);
        return @enumFromInt(@as(u2, @truncate(i)));
    }

    pub fn nullable(self: Type) Nullability {
        switch (self.tag()) {
            .base => self.base.nullability,
            .composite => self.composite.nullability,
            .extension => @panic("TODO: extension types"),
        }
    }

    /// A self contained primitive typeinfo.
    /// This can be combined with a Layout and an optional len to define the buffers
    /// required to store an array of the underlying type
    pub const Primitive = packed union(u12) {
        null: packed struct {
            tag: Primitive.Tag = .null,
            _: u9 = 0,
        },
        int: packed struct {
            tag: Primitive.Tag = .int,
            unsigned: bool,
            bit_width: enum(u3) {
                @"1" = 0,
                @"8" = 1,
                @"16" = 2,
                @"32" = 3,
                @"64" = 4,
                @"128" = 5,
                @"256" = 6,
                @"512" = 7,

                pub fn fromBits(bits: u16) !@This() {
                    if (bits == 1) return .@"1";
                    switch (bits) {
                        2...8 => return .@"8",
                        9...16 => return .@"16",
                        17...32 => return .@"32",
                        33...64 => return .@"64",
                        65...128 => return .@"128",
                        129...256 => return .@"256",
                        257...512 => return .@"512",
                        else => unreachable,
                    }
                }
            },
            _: u5 = 0,
        },
        float: packed struct {
            tag: Primitive.Tag = .float,
            bit_width: enum(u2) {
                @"8" = 0,
                @"16" = 1,
                @"32" = 2,
                @"64" = 3,

                pub fn fromBits(bits: u16) !@This() {
                    switch (bits) {
                        1...8 => return .@"8",
                        9...16 => return .@"16",
                        17...32 => return .@"32",
                        33...64 => return .@"64",
                        else => unreachable,
                    }
                }
            },
            _: u7 = 0,
        },
        date: packed struct {
            tag: Primitive.Tag = .date,
            unit: enum(u2) {
                day = 0, // i32
                millisecond = 1, // i64
            },
            _: u7 = 0,
        },
        time: packed struct {
            tag: Primitive.Tag = .time,
            unit: TimeUnit,
            _: u7 = 0,
        },
        timestamp: packed struct {
            tag: Primitive.Tag = .timestamp,
            unit: TimeUnit,
            zone: TimeZone,
            _: u1,
        },
        duration: packed struct {
            tag: Primitive.Tag = .duration,
            unit: TimeUnit,
            _: u7 = 0,
        },
        interval: packed struct {
            tag: Primitive.Tag = .interval,
            unit: enum(u2) {
                year_month = 0, // i32
                day_time = 1, // i64
                month_day_nanosecond = 2, // i128
            },
            _: u7,
        },

        pub const @"?": Primitive = .{ .null = .{} };
        pub const @"bool": Primitive = .{ .int = .{ .bit_width = .@"1", .unsigned = false } };
        pub const @"i8": Primitive = .{ .int = .{ .bit_width = .@"8", .unsigned = false } };
        pub const @"i16": Primitive = .{ .int = .{ .bit_width = .@"16", .unsigned = false } };
        pub const @"i32": Primitive = .{ .int = .{ .bit_width = .@"32", .unsigned = false } };
        pub const @"i64": Primitive = .{ .int = .{ .bit_width = .@"64", .unsigned = false } };
        pub const @"i128": Primitive = .{ .int = .{ .bit_width = .@"128", .unsigned = false } };
        pub const @"i256": Primitive = .{ .int = .{ .bit_width = .@"256", .unsigned = false } };
        pub const @"i512": Primitive = .{ .int = .{ .bit_width = .@"512", .unsigned = false } };
        pub const @"u8": Primitive = .{ .int = .{ .bit_width = .@"8", .unsigned = true } };
        pub const @"u16": Primitive = .{ .int = .{ .bit_width = .@"16", .unsigned = true } };
        pub const @"u32": Primitive = .{ .int = .{ .bit_width = .@"32", .unsigned = true } };
        pub const @"u64": Primitive = .{ .int = .{ .bit_width = .@"64", .unsigned = true } };
        pub const @"u128": Primitive = .{ .int = .{ .bit_width = .@"128", .unsigned = true } };
        pub const @"u256": Primitive = .{ .int = .{ .bit_width = .@"256", .unsigned = true } };
        pub const @"u512": Primitive = .{ .int = .{ .bit_width = .@"512", .unsigned = true } };
        pub const f8: Primitive = .{ .float = .{ .bit_width = .@"8" } };
        pub const @"f16": Primitive = .{ .float = .{ .bit_width = .@"16" } };
        pub const @"f32": Primitive = .{ .float = .{ .bit_width = .@"32" } };
        pub const @"f64": Primitive = .{ .float = .{ .bit_width = .@"64" } };
        pub const date_day: Primitive = .{ .date = .{ .unit = .day } };
        pub const date_ms: Primitive = .{ .date = .{ .unit = .millisecond } };
        pub const time_s: Primitive = .{ .time = .{ .unit = .second } };
        pub const time_ms: Primitive = .{ .time = .{ .unit = .millisecond } };
        pub const time_us: Primitive = .{ .time = .{ .unit = .microsecond } };
        pub const time_ns: Primitive = .{ .time = .{ .unit = .nanosecond } };
        pub fn timeStampSecs(zone: TimeZone) Primitive {
            return .{ .timestamp = .{ .zone = zone, .unit = .second } };
        }
        pub fn timeStampMs(zone: TimeZone) Primitive {
            return .{ .timestamp = .{ .zone = zone, .unit = .millisecond } };
        }
        pub fn timeStampUs(zone: TimeZone) Primitive {
            return .{ .timestamp = .{ .zone = zone, .unit = .microsecond } };
        }
        pub fn timeStampNs(zone: TimeZone) Primitive {
            return .{ .timestamp = .{ .zone = zone, .unit = .nanosecond } };
        }
        pub const duration_s: Primitive = .{ .duration = .{ .unit = .second } };
        pub const duration_ms: Primitive = .{ .duration = .{ .unit = .millisecond } };
        pub const duration_us: Primitive = .{ .duration = .{ .unit = .microsecond } };
        pub const duration_ns: Primitive = .{ .duration = .{ .unit = .nanosecond } };
        pub const interval_year_month: Primitive = .{ .interval = .{ .unit = .year_month } };
        pub const interval_day_time: Primitive = .{ .interval = .{ .unit = .day_time } };

        pub const TimeUnit = enum(u2) {
            second = 0, // i32
            millisecond = 1, // i32
            microsecond = 2, // i64
            nanosecond = 3, // i64
        };

        pub const TimeZone = enum(u6) {
            @"+00:00" = 0,
            @"+01:00" = 1,
            @"+02:00" = 2,
            @"+03:00" = 3,
            @"+03:30" = 4,
            @"+04:00" = 5,
            @"+04:30" = 6,
            @"+05:00" = 7,
            @"+05:30" = 8,
            @"+05:45" = 9,
            @"+06:00" = 10,
            @"+06:30" = 11,
            @"+07:00" = 12,
            @"+08:00" = 13,
            @"+08:45" = 14,
            @"+09:00" = 15,
            @"+09:30" = 16,
            @"+10:00" = 17,
            @"+10:30" = 18,
            @"+11:00" = 19,
            @"+12:00" = 20,
            @"+12:45" = 21,
            @"+13:00" = 22,
            @"+14:00" = 23,
            @"-12:00" = 24,
            @"-11:00" = 25,
            @"-10:00" = 26,
            @"-09:30" = 27,
            @"-09:00" = 28,
            @"-08:00" = 29,
            @"-07:00" = 30,
            @"-06:00" = 31,
            @"-05:00" = 32,
            @"-04:00" = 33,
            @"-03:30" = 34,
            @"-03:00" = 35,
            @"-02:00" = 36,
            @"-01:00" = 37,
        };

        pub const Tag = enum(u3) {
            null = 0,
            int = 1,
            float = 2,
            date = 3,
            time = 4,
            timestamp = 5,
            duration = 6,
            interval = 7,
        };

        pub fn tag(self: Primitive) Primitive.Tag {
            const i: u12 = @bitCast(self);
            return @enumFromInt(@as(u3, @truncate(i)));
        }

        pub fn bitSize(self: Primitive) usize {
            return switch (self.tag()) {
                .null => 0,
                .int => {
                    const ev = @as(usize, @intFromEnum(self.int.bit_width));
                    const offs: usize = if (ev == 0) 0 else 2;
                    return std.math.pow(usize, 2, ev + offs);
                },
                .float => std.math.pow(usize, 2, @as(usize, @intFromEnum(self.float.bit_width)) + 3),
                .date => @as(usize, 1) << (5 + @as(u6, @intFromEnum(self.date.unit))),
                .time => @as(usize, 1) << (5 + @as(u6, @intFromEnum(self.time.unit))),
                .timestamp => @as(usize, 1) << (5 + @as(u6, @intFromEnum(self.timestamp.unit))),
                .duration => @as(usize, 1) << (5 + @as(u6, @intFromEnum(self.duration.unit))),
                .interval => @as(usize, 1) << (5 + @as(u6, @intFromEnum(self.interval.unit))),
            };
        }

        pub fn byteSize(self: Primitive) void {
            return switch (self.tag()) {
                .null => 0,
                .int => {
                    const ev = @as(usize, @intFromEnum(self.int.bit_width));
                    const offs: usize = if (ev == 0) 0 else 1;
                    return std.math.pow(usize, 2, ev - offs);
                },
                .float => std.math.pow(usize, 2, @as(usize, @intFromEnum(self.float.bit_width))),
                .date => @as(usize, 1) << (2 + @as(u6, @intFromEnum(self.date.unit))),
                .time => @as(usize, 1) << (2 + @as(u6, @intFromEnum(self.time.unit))),
                .timestamp => @as(usize, 1) << (2 + @as(u6, @intFromEnum(self.timestamp.unit))),
                .duration => @as(usize, 1) << (2 + @as(u6, @intFromEnum(self.duration.unit))),
                .interval => @as(usize, 1) << (2 + @as(u6, @intFromEnum(self.interval.unit))),
            };
        }

        pub fn format(self: Primitive, w: *std.Io.Writer) !void {
            switch (self.tag()) {
                .int => try w.print("{s}{}", .{ if (self.int.unsigned) "u" else "i", self.bitSize() }),
                .float => try w.print("f{}", .{self.bitSize()}),
                else => try w.print("{s}", .{@tagName(self.tag())[1..]}),
            }
        }

        pub fn fromType(comptime T: type) Primitive {
            return switch (@typeInfo(T)) {
                .null => .@"?",
                .bool => .bool,
                .int => |i| .{ .int = .{
                    .unsigned = (i.signedness == .unsigned),
                    .bit_width = try .fromBits(i.bits),
                } },
                .float => |f| .{ .float = .{ .bit_width = try .fromBits(f.bits) } },
                .@"enum" => |e| fromType(e.tag_type),
                else => @compileError(@typeName(T) ++ ": cannot convert to Primitive"),
            };
        }
    };

    pub const Signature = enum(u8) {
        @"*" = 0b00000,
        @"?*" = 0b00001,
        prim = 0b00010,
        @"?prim" = 0b00011,
        @"var" = 0b00110,
        @"?var" = 0b00111,
        @"+" = 0b10000,
        @"?+" = 0b10001,
        @"+d" = 0b10100,
        @"?+d" = 0b10101,

        pub const Layout = packed struct(u5) {
            /// bitmap owned by the DataType
            validity: u1 = 0,
            /// data owned by the DataType
            data: u1 = 0,
            /// index buffer for a composite type
            offsets: u1 = 0,
            /// length buffer for a composite type
            sizes: u1 = 0,
            /// union child discriminants
            types: u1 = 0,

            pub inline fn asSignature(self: Layout) ?Signature {
                const v: u5 = @bitCast(self);
                return std.enums.fromInt(Signature, @as(u8, @intCast(v)));
            }
        };
        pub fn asLayout(self: Signature) Layout {
            const r: u5 = @intCast(@intFromEnum(self));
            return @bitCast(r);
        }

        pub fn nBuffers(self: Signature) usize {
            return @popCount(@intFromEnum(self));
        }

        test {
            const cases: []const struct { sig: Signature, layout: Layout } = &.{
                .{ .sig = .@"*", .layout = .{} },
                .{ .sig = .@"?*", .layout = .{
                    .validity = 1,
                } },
                .{ .sig = .prim, .layout = .{
                    .data = 1,
                } },
                .{ .sig = .@"?prim", .layout = .{
                    .validity = 1,
                    .data = 1,
                } },
                .{ .sig = .@"var", .layout = .{
                    .data = 1,
                    .offsets = 1,
                } },
                .{ .sig = .@"?var", .layout = .{
                    .validity = 1,
                    .data = 1,
                    .offsets = 1,
                } },
                .{ .sig = .@"+", .layout = .{
                    .types = 1,
                } },
                .{ .sig = .@"?+", .layout = .{
                    .validity = 1,
                    .types = 1,
                } },
                .{ .sig = .@"+d", .layout = .{
                    .types = 1,
                    .offsets = 1,
                } },
                .{ .sig = .@"?+d", .layout = .{
                    .validity = 1,
                    .types = 1,
                    .offsets = 1,
                } },
            };
            for (cases) |case| {
                try std.testing.expectEqual(case.sig.asLayout(), case.layout);
                try std.testing.expectEqual(case.sig, case.layout.asSignature());
            }
        }
    };

    pub fn sig(self: Type) Signature {
        switch (self.tag()) {
            .base => switch (self.base.nullability) {
                .null => return switch (self.base.layout) {
                    .primitive, .array => .@"?prim",
                    .@"var" => .@"?var",
                },
                .not_null => return switch (self.base.layout) {
                    .primitive, .array => .prim,
                    .@"var" => .@"var",
                },
            },
            .composite => switch (self.composite.nullability) {
                .null => return switch (self.composite.layout.tag()) {
                    .product => .@"?*",
                    .sum => if (self.composite.layout.sum.dense == 1) .@"?+d" else .@"?+",
                },
                .not_null => return switch (self.composite.layout.tag()) {
                    .product => .@"*",
                    .sum => if (self.composite.layout.sum.dense == 1) .@"+d" else .@"+",
                },
            },
            .extension => @panic("TODO: extension types"),
        }
    }

    pub fn appendBuffers(
        self: Type,
        scale_log2: ByteScaleLog2,
        alloc: std.mem.Allocator,
        buffers: *std.ArrayList(ChunkedBuffer),
        child_types: ?[]const Type,
    ) !void {
        switch (self.tag()) {
            .base => try self.base.appendBuffers(scale_log2, alloc, buffers),
            .composite => try self.composite.appendBuffers(scale_log2, alloc, buffers, child_types),
            .extension => @panic("TODO: extension types"),
        }
    }

    test {
        try std.testing.expectEqual(.@"?prim", (Type{ .base = .primitive(.u8, .null) }).sig());
        try std.testing.expectEqual(.prim, (Type{ .base = .primitive(.u64, .not_null) }).sig());
        try std.testing.expectEqual(.@"?var", (Type{ .base = .@"var"(.u64, .null, .@"32") }).sig());
        try std.testing.expectEqual(.@"var", (Type{ .base = .@"var"(.u64, .not_null, .@"32") }).sig());
    }
};

test {
    std.testing.refAllDecls(@This());
    _ = ByteScaleLog2;
    _ = Type.Signature;
}
