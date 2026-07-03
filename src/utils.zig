const std = @import("std");

pub fn expectStructsIsomorphic(comptime L: type, comptime R: type) void {
    comptime {
        if (@sizeOf(L) != @sizeOf(R)) @compileError(std.fmt.comptimePrint(
            "expected {} and {} to be isomorphic, but they have different sizes",
            .{ L, R },
        ));
        const li, const ri = .{ @typeInfo(L).@"struct", @typeInfo(R).@"struct" };
        if (li.backing_integer != ri.backing_integer) @compileError(std.fmt.comptimePrint(
            "expected {} and {} to be isomorphic, but they have different backing integer types",
            .{ L, R },
        ));
        if (li.layout != ri.layout) @compileError(std.fmt.comptimePrint(
            "expected {} and {} to be isomorphic, but they have different layouts",
            .{ L, R },
        ));
        if (li.is_tuple != ri.is_tuple) @compileError(std.fmt.comptimePrint(
            "expected {} and {} to be isomorphic, but one is a tuple and one is a struct",
            .{ L, R },
        ));
        if (li.fields.len != ri.fields.len) @compileError(std.fmt.comptimePrint(
            "expected {} and {} to be isomorphic, but they have different field lengths",
            .{ L, R },
        ));
        for (li.fields, ri.fields, 0..) |lf, rf, i| {
            if (!std.mem.eql(u8, lf.name, rf.name)) @compileError(std.fmt.comptimePrint(
                \\expected {} and {} to be isomorphic, but field {} differs:
                \\  {}.{s}: {} != {}.{s}: {}
            ,
                .{ L, R, i, L, lf.name, lf.type, R, rf.name, rf.type },
            ));
            if (lf.type != rf.type) @compileError(std.fmt.comptimePrint(
                \\expected {} and {} to be isomorphic, but field {} differs:
                \\  {}.{s}: {} != {}.{s}: {}
            ,
                .{ L, R, i, L, lf.name, lf.type, R, rf.name, rf.type },
            ));
            if (lf.alignment != rf.alignment) @compileError(std.fmt.comptimePrint(
                \\expected {} and {} to be isomorphic, but field {} differs in alignment:
                \\  {}.{s}: align({}) {}!= {}.{s}: align({}) {}
            ,
                .{ L, R, i, L, lf.name, lf.alignment, lf.type, R, rf.name, rf.alignment, rf.type },
            ));
        }
    }
}

test {
    expectStructsIsomorphic(struct { id: u32 }, struct { id: u32 });
}

pub fn IndexStr(comptime alphabet: []const u8) type {
    const base = alphabet.len;
    const max_len = wordLenInBase(base, std.math.maxInt(isize));
    comptime {
        for (0..base) |i|
            for (i + 1..base) |j|
                if (alphabet[i] == alphabet[j])
                    @compileError("alphabet must be unique");
    }

    return struct {
        pub const Repr = struct { buf: [max_len]u8, len: u16 };
        pub fn convert(index: usize) Repr {
            std.debug.assert(index > 0);
            var val: usize = index;
            const len = wordLenInBase(base, index);

            var ret: [max_len]u8 = undefined;
            for (0..len) |i| {
                val -= 1;
                const mod = val % base;
                ret[len - 1 - i] = alphabet[mod];
                val = @divFloor(val, base);
            }

            return .{
                .buf = ret,
                .len = @intCast(len),
            };
        }
    };
}

fn wordLenInBase(base: usize, n: usize) usize {
    std.debug.assert(base > 1);
    var pp = n;
    var ret: usize = 0;
    while (pp > 0) {
        pp = @divFloor(pp - 1, base);

        ret += 1;
    }
    return ret;
}

test {
    const Ix = IndexStr("AB");

    var ix = Ix.convert(1);
    try std.testing.expectEqualSlices(u8, "A", ix.buf[0..ix.len]);
    ix = Ix.convert(2);
    try std.testing.expectEqualSlices(u8, "B", ix.buf[0..ix.len]);
    ix = Ix.convert(3);
    try std.testing.expectEqualSlices(u8, "AA", ix.buf[0..ix.len]);
    ix = Ix.convert(4);
    try std.testing.expectEqualSlices(u8, "AB", ix.buf[0..ix.len]);
    ix = Ix.convert(5);
    try std.testing.expectEqualSlices(u8, "BA", ix.buf[0..ix.len]);
    ix = Ix.convert(6);
    try std.testing.expectEqualSlices(u8, "BB", ix.buf[0..ix.len]);
    ix = Ix.convert(7);
    try std.testing.expectEqualSlices(u8, "AAA", ix.buf[0..ix.len]);

    const Ix0 = IndexStr("ABC");
    var ix0 = Ix0.convert(1);
    try std.testing.expectEqualSlices(u8, "A", ix0.buf[0..ix0.len]);
    ix0 = Ix0.convert(2);
    try std.testing.expectEqualSlices(u8, "B", ix0.buf[0..ix0.len]);
    ix0 = Ix0.convert(3);
    try std.testing.expectEqualSlices(u8, "C", ix0.buf[0..ix0.len]);
    ix0 = Ix0.convert(4);
    try std.testing.expectEqualSlices(u8, "AA", ix0.buf[0..ix0.len]);
    ix0 = Ix0.convert(5);
    try std.testing.expectEqualSlices(u8, "AB", ix0.buf[0..ix0.len]);
    ix0 = Ix0.convert(6);
    try std.testing.expectEqualSlices(u8, "AC", ix0.buf[0..ix0.len]);
    ix0 = Ix0.convert(7);
    try std.testing.expectEqualSlices(u8, "BA", ix0.buf[0..ix0.len]);
}
