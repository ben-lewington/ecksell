const std = @import("std");
const matr = @import("matrix.zig");
const Matrix = matr.Matrix;
const MatrixSpec = matr.MatrixSpec;
const elemCast = matr.elemCast;

/// A type representing a pair of coordinates/vectors, understood as opposite diagonal vertices on
/// an n-cube. the opts.Repr is expected to be a numeric type, and Component
/// is an enum(u1), that creates a enum that can be used to access the underlying Vec_2n (this
/// defaults to .x{i}, .y{i})
///
/// It is assumed that x < y in the natural ordering of K^n (i.e. each x component is strictly less
/// than each y component).
pub fn Cube(comptime n: comptime_int, comptime opts: struct {
    Repr: type = f32,
    Component: type = enum(u1) { x, y },
}) type {
    const I = std.math.IntFittingRange(0, 2 * n);
    const Names = b: {
        var outns: [2 * n][]const u8 = undefined;
        var outvs: [2 * n]I = undefined;
        for (@typeInfo(opts.Component).@"enum".fields) |c| {
            for (0..n) |i| {
                outns[c.value * n + i] = std.fmt.comptimePrint("{s}{}", .{ c.name, i });
                outvs[c.value * n + i] = @intCast(c.value * n + i);
            }
        }
        break :b @Enum(I, .exhaustive, outns[0 .. 2 * n], outvs[0 .. 2 * n]);
    };
    const spec: MatrixSpec = .{
        .n = 2 * n,
        .m = 1,
        .Repr = opts.Repr,
    };
    const vspec: MatrixSpec = .{
        .n = n,
        .m = 1,
        .Repr = opts.Repr,
    };
    return struct {
        const C = @This();
        const M = Matrix(spec);
        pub const InnerVec = Matrix(vspec);
        pub const InnerVecF = Matrix(vspec.cast(f32));
        pub const InnerVecL = Matrix(vspec.cast(i32));
        pub const AffineVecF = Matrix(.{ .n = n + 1, .m = 1, .Repr = f32 });
        pub const AffineTransformF = Matrix(.{ .n = n + 1, .m = n + 1, .Repr = f32 });
        inner: M = .@"0",

        pub const @"0" = C{ .inner = .@"0" };

        pub const AsStruct = std.enums.EnumFieldStruct(Names, opts.Repr, 0);

        pub fn init(values: AsStruct) C {
            var inner: M = .@"0";
            inline for (@typeInfo(Names).@"enum".fields) |ef| {
                inner.data[ef.value] = @field(values, ef.name);
            }
            return .{ .inner = inner };
        }

        pub fn initWithSize(sizes: InnerVec, at: InnerVec) C{
            var ret: C = .@"0";
            var sizes_at: InnerVec = at;
            sizes_at.add(&sizes);
            ret.set(.x, &at);
            ret.set(.y, &sizes_at);
            return ret;
        }

        pub fn set(self: *C, comp: opts.Component, v: *const InnerVecF) void {
            for (0..n) |i| {
                self.inner.data[@as(usize, @intFromEnum(comp)) * n + i] = v.data[i];
            }
        }

        pub fn reprCast(self: *C, Repr: type, out: *Cube(n, .{
            .Component = opts.Component,
            .Repr = Repr,
        })) void {
            self.inner.reprCast(Repr, &out.inner);
        }

        /// fields are accessed by x{i} then y{i}
        pub fn get(self: C, comp: opts.Component, ix: I) opts.Repr {
            return self.inner.data[@as(usize, @intFromEnum(comp)) * n + ix];
        }

        pub fn getPtr(self: *C, comp: opts.Component, ix: I) *opts.Repr {
            return &self.inner.data[@as(usize, @intFromEnum(comp)) * n + ix];
        }

        pub fn corner(self: *const C, components: [n]opts.Component, out: *InnerVec) void {
            for (0..n) |i| {
                inline for (@typeInfo(opts.Component).@"enum".fields) |ef| {
                    if (@intFromEnum(components[i]) == ef.value) {
                        out.data[i] = self.inner.data[ef.value * n + i];
                    }
                }
            }
        }

        pub fn contains(self: C, vec: InnerVec) bool {
            var out = false;
            inline for (0..n) |i| {
                out = out or (vec[i] >= self.inner.data[i] and vec[i] <= self.inner.data[n + i]);
            }
            return out;
        }

        pub fn sideLen(self: C, dimension_ix: I) spec.Repr {
            return @max(self.inner.data[n + dimension_ix] - self.inner.data[dimension_ix], 0);
        }

        pub fn sideLens(self: C, out: *InnerVecF) void {
            for (0..n) |i| {
                out.data[i] = @max(self.inner.data[n + i] - self.inner.data[i], 0);
            }
        }

        pub fn midPoint(self: C, dimension_ix: I) f32 {
            const s: f32 = elemCast(
                self.inner.data[dimension_ix] + self.inner.data[n + dimension_ix],
                f32,
            );
            return s / 2;
        }

        pub fn centre(self: C, out: *InnerVecF) void {
            for (0..n) |i| {
                out.data[i] = self.midPoint(@intCast(i));
            }
        }

        pub fn calcUnion(a: C, b: C, out: *C) void {
            for (0..2 * n) |i| {
                out.inner.data[i] = if (i < n) @min(a.inner.data[i], b.inner.data[i]) else @max(a.inner.data[i], b.inner.data[i]);
            }
        }

        pub fn calcIntersection(a: C, b: C, out: *C) void {
            for (0..2 * n) |i| {
                out.inner.data[i] = if (i < n) @max(a.inner.data[i], b.inner.data[i]) else @min(a.inner.data[i], b.inner.data[i]);
            }
        }

        pub fn offset(self: *C, by: InnerVec) void {
            for (@typeInfo(opts.Component).@"enum".fields, 0..) |_, k| {
                inline for (0..n) |i| {
                    self.inner.data[k * n + i] += by.data[i];
                }
            }
        }

        pub fn makeAffineTransform(self: C, into: C) AffineTransformF {
            const AM = Matrix(.{ .n = n + 1, .m = n + 1, .Repr = f32 });
            const scale: AM = .diagonal(self.makeAffineRatiosOf(into).data);
            var tmp: InnerVecF = .@"0";
            self.centerRelativeTo(into, &tmp, .{});
            const trans: AM = .translate(tmp.data);
            var out: AM = .{};
            AM.matMul(&scale, &trans, &out);
            return out;
        }

        pub fn makeAffineRatiosOf(self: C, boundary: C) AffineVecF {
            var svalues: [n + 1]f32 = undefined;
            for (0..n) |i| {
                svalues[i] = elemCast(
                    self.sideLen(@intCast(i)),
                    f32,
                ) / elemCast(
                    boundary.sideLen(@intCast(i)),
                    f32,
                );
            }
            svalues[n] = 1;
            return .init(svalues);
        }

        pub fn centerRelativeTo(self: C, boundary: C, out: *InnerVecF, options: struct {
            dimension_sign_mask: Matrix(vspec.cast(u1)) = b: {
                var data: [n]u1 = undefined;
                for (0..n) |i| {
                    data[i] = 1;
                }
                break :b .init(data);
            },
        }) void {
            boundary.centre(out);
            var tmp: InnerVecF = .@"0";
            self.centre(&tmp);
            const win: InnerVecF = .{ .data = tmp.data };
            out.sub(&tmp);
            tmp = .@"0";
            for (0..n) |i| {
                tmp.data[i] = std.math.pow(f32, -1, options.dimension_sign_mask.data[i]);
            }
            tmp.pdiv(&win);
            out.pmul(&tmp);
        }

        pub fn iterateRenderVertices(self: *const C) struct {
            comptime {
                if (n != 2) @compileError("only 2-dimensional cubes currently supported");
            }

            this: *const C,
            ix: usize = 0,

            pub fn next(this: *@This()) ?struct { pos: InnerVec, uv: InnerVecF } {
                if (this.ix == 6) return null;
                defer this.ix += 1;
                return switch (this.ix) {
                    0 => .{
                        .pos = .init(.{ this.this.get(.x, 0), this.this.get(.x, 1) }),
                        .uv = .init(.{ 0, 0 }),
                    },
                    1 => .{
                        .pos = .init(.{ this.this.get(.y, 0), this.this.get(.x, 1) }),
                        .uv = .init(.{1, 0}),
                    },
                    2 => .{
                        .pos = .init(.{ this.this.get(.x, 0), this.this.get(.y, 1) }),
                        .uv = .init(.{0, 1}),
                    },
                    3 => .{
                        .pos = .init(.{ this.this.get(.y, 0), this.this.get(.y, 1) }),
                        .uv = .init(.{1, 1}),
                    },
                    4 => .{
                        .pos = .init(.{ this.this.get(.x, 0), this.this.get(.y, 1) }),
                        .uv = .init(.{0, 1}),
                    },
                    5 => .{
                        .pos = .init(.{ this.this.get(.y, 0), this.this.get(.x, 1) }),
                        .uv = .init(.{1, 0}),
                    },
                    else => unreachable,
                };
            }
        } {
            return .{ .this = self };
        }
    };
}


test "sanity" {
    const C2 = Cube(2, .{});

    var tmp: C2.InnerVecF = .@"0";
    var sut: C2 = .@"0";

    const t: C2 = .init(.{
        .x0 = 2,
        .x1 = 2,
        .y0 = 10,
        .y1 = 12,
    });
    const t2: C2 = .init(.{
        .x0 = 0,
        .x1 = 1,
        .y0 = 10,
        .y1 = 9,
    });

    t.centre(&tmp);
    try std.testing.expectEqual(.{ 6.0, 7.0 }, tmp.data);
    tmp = .@"0";
    t2.centre(&tmp);
    try std.testing.expectEqual(.{ 5.0, 5.0 }, tmp.data);

    tmp = .@"0";
    t.sideLens(&tmp);
    try std.testing.expectEqual(.{ 8, 10 }, tmp.data);

    t.calcIntersection(t2, &sut);
    try std.testing.expectEqual(.{ 2, 2, 10, 9 }, sut.inner.data);

    sut = .@"0";
    t.calcUnion(t2, &sut);
    try std.testing.expectEqual(.{ 0, 1, 10, 12 }, sut.inner.data);

    sut = .{ .inner = .splat(1) };

    sut.offset(.init(.{ 1, 2 }));
    try std.testing.expectEqual(.{ 2, 3, 2, 3 }, sut.inner.data);

    var vsut: C2.InnerVec = .@"0";
    t.corner(.{ .x, .x }, &vsut);
    try std.testing.expectEqual(.{ 2, 2 }, vsut.data);

    vsut = .@"0";
    t.corner(.{ .y, .x }, &vsut);
    try std.testing.expectEqual(.{ 10, 2 }, vsut.data);

    vsut = .@"0";
    t.corner(.{ .x, .y }, &vsut);
    try std.testing.expectEqual(.{ 2, 12 }, vsut.data);

    vsut = .@"0";
    t.corner(.{ .y, .y }, &vsut);
    try std.testing.expectEqual(.{ 10, 12 }, vsut.data);

    const vs = t.makeAffineRatiosOf(t2);
    try std.testing.expectEqual(.{ 0.8, 1.25, 1.0 }, vs.data);

    tmp = .@"0";
    t.centerRelativeTo(t2, &tmp, .{});
    try std.testing.expectEqual(.{ 0.16666667, 0.2857143 }, tmp.data);

    const at = t.makeAffineTransform(t2);
    try std.testing.expectEqual(
        @as([9]f32, .{ 0.8, 0.0, 0.8 / 6.0, 0, 1.25, 1.25 * 2.0 / 7.0, 0.0, 0.0, 1.0 }),
        at.data,
    );
}
