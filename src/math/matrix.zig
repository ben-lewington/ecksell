const std = @import("std");

pub fn Matrix(comptime spec: MatrixSpec) type {
    return struct {
        const M = @This();
        pub const @"0" = std.mem.zeroes(M);
        pub const @"1": M = b: {
            expectSquareMatrix();
            var o: [spec.len()]spec.Repr = @splat(0);
            for (0..spec.n) |rix| {
                for (0..spec.m) |cix| {
                    if (rix == cix) o[rix * spec.m + cix] = 1;
                }
            }
            break :b .{ .data = o };
        };

        comptime matrix_spec: MatrixSpec = spec,
        data: [spec.len()]spec.Repr = @splat(0),

        pub fn init(data: [spec.len()]spec.Repr) M {
            return .{ .data = data };
        }

        pub fn initScalar(data: spec.Repr) M {
            expectScalarLike();
            return .{ .data = .{data} };
        }

        pub fn splat(data: spec.Repr) M {
            return .{ .data = @splat(data) };
        }

        pub fn scale(self: *M, k: spec.Repr) void {
            for (&self.data) |*s| s.* *= k;
        }

        pub fn add(self: *M, other: *const M) void {
            for (&self.data, other.data) |*s, o| s.* += o;
        }

        pub fn sub(self: *M, other: *const M) void {
            for (&self.data, other.data) |*s, o| s.* -= o;
        }

        pub fn pmul(self: *M, other: *const M) void {
            for (&self.data, other.data) |*s, o| s.* *= o;
        }

        pub fn pdiv(self: *M, other: *const M) void {
            for (&self.data, other.data) |*s, o| s.* /= o;
        }

        pub fn pinvert(self: *M) void {
            for (&self.data) |*s| s.* = @divExact(1, s.*);
        }

        pub fn diagonal(values: [spec.n]spec.Repr) M {
            expectSquareMatrix();
            var ret: M = .@"0";
            for (0..spec.n) |r| for (0..spec.m) |c| {
                if (r == c)
                    ret.data[r * spec.n + c] = values[r];
            };
            return ret;
        }

        pub fn translate(values: [spec.n - 1]spec.Repr) M {
            expectSquareMatrix();
            var ret: M = .@"1";
            for (values, 0..) |v, i| {
                ret.data[(i + 1) * spec.n - 1] = v;
            }
            return ret;
        }

        pub fn reprCast(self: *const M, comptime Repr: type, out: *Matrix(spec.cast(Repr))) void {
            for (self.data, 0..) |d, i| out.data[i] = elemCast(d, Repr);
        }

        /// for vectors and points, we don't need to mutate any runtime data to transpose.
        /// as such, we can use a const pointer
        pub fn transposeLinear(self: *const M) *const Matrix(spec.transpose()) {
            expectLinear();
            return @ptrCast(self);
        }

        pub fn transpose(self: *M) *Matrix(spec.transpose()) {
            // for linear matrices (points or vectors), transpose only affects the comptime metadata
            if (spec.n == 1 or spec.m == 1) return @ptrCast(self);
            // for square matrices, a transpose as a permutation can be decomposed into disjoint swaps.
            // it is sufficient to walk the upper half triangle and swap each.
            if (spec.n == spec.m) {
                for (0..spec.m) |c| for (0..spec.n) |r| if (c > r)
                    std.mem.swap(
                        spec.Repr,
                        &self.data[r * spec.n + c],
                        &self.data[c * spec.n + r],
                    );
                return @ptrCast(self);
            }
            // for rectangular matrices, a transpose as a permutation can create abritrary cycles.
            // to walk this effectively, we keep track of which cells we have visited, and consume any
            // cycles by chaining swaps
            var visited: [spec.len()]bool = @splat(false);
            for (0..spec.m) |c_in| {
                for (0..spec.n) |r_in| {
                    const start_ix = r_in * spec.m + c_in;
                    if (visited[start_ix]) continue;

                    var cur_ix = start_ix;
                    var tmp = self.data[cur_ix];
                    var r = r_in;
                    var c = c_in;
                    while (true) {
                        const next_ix = c * spec.n + r;

                        if (next_ix == start_ix) {
                            self.data[next_ix] = tmp;
                            visited[cur_ix] = true;
                            visited[next_ix] = true;
                            break;
                        }
                        std.mem.swap(spec.Repr, &tmp, &self.data[next_ix]);

                        visited[cur_ix] = true;
                        cur_ix = next_ix;

                        r = @divFloor(cur_ix, spec.m);
                        c = @mod(cur_ix, spec.m);
                    }
                }
            }
            return @ptrCast(self);
        }

        pub fn matMul(self: *const M, other: *const M, out: *M) void {
            expectSquareMatrix();
            anyMatMul(self, other, out);
        }

        pub fn dot(self: *const M, other: *const M) spec.Repr {
            expectVectorLike();
            var outp: Matrix(.{ .n = 1, .m = 1, .Repr = spec.Repr }) = .@"0";
            anyMatMul(self.transposeLinear(), other, &outp);
            return outp.popScalar();
        }

        pub fn popScalar(self: *const M) spec.Repr {
            expectScalarLike();
            return self.data[0];
        }

        pub fn euclideanLen2(self: *const M) spec.Repr {
            expectVectorLike();
            var out: spec.Repr = 0;
            for (self.data) |d| {
                out += d * d;
            }
            return out;
        }

        pub fn manhattanLen(self: *const M) spec.Repr {
            expectVectorLike();
            var out: spec.Repr = 0;
            for (self.data) |d| {
                out += @abs(d);
            }
            return out;
        }

        pub fn normalize(self: *M) void {
            expectVectorLike();
            const l: spec.Repr = std.math.sqrt(self.euclideanLen2());
            self.scale(1 / l);
        }

        pub fn projectHomogenous(
            self: *const M,
            out: *Matrix(self.matrix_spec.homogenousSpec()),
            opts: struct { dim_ix: ?usize = null },
        ) !void {
            expectVectorLike();
            const dim_ix = opts.dim_ix orelse self.matrix_spec.n - 1;
            const divisor = self.data[dim_ix];
            if (divisor == 0) return error.DivisionByZero;
            var ix: usize = 0;
            for (self.data, 0..) |d, tix| {
                if (tix == dim_ix) continue;
                out.data[ix] = d / divisor;
                ix += 1;
            }
        }

        comptime {
            std.debug.assert(@sizeOf(M) == @sizeOf(spec.Repr) * spec.len());
        }

        fn expectScalarLike() void {
            if (spec.m != 1 or spec.n != 1) @compileError(std.fmt.comptimePrint(
                "{}expected a 1x1 matrix, got {}x{}",
                .{ M, spec.n, spec.m },
            ));
        }

        fn expectVectorLike() void {
            if (spec.m != 1) @compileError("expected a vector with one column");
        }

        fn expectLinear() void {
            if (spec.m != 1 and spec.n != 1) @compileError("expected a vector or a point");
        }

        fn expectSquareMatrix() void {
            if (spec.m != spec.n) @compileError("expected a square matrix");
        }
    };
}

pub const MatrixSpec = struct {
    n: comptime_int,
    m: comptime_int,
    Repr: type = f32,

    fn vector(comptime n: comptime_int, Repr: type) MatrixSpec {
        return .{
            .n = n,
            .m = 1,
            .Repr = Repr,
        };
    }

    pub fn len(self: MatrixSpec) usize {
        return @intCast(self.n * self.m);
    }

    pub fn cast(comptime self: MatrixSpec, comptime Repr: type) MatrixSpec {
        return .{ .n = self.n, .m = self.m, .Repr = Repr };
    }

    pub fn transpose(self: MatrixSpec) MatrixSpec {
        return .{
            .n = self.m,
            .m = self.n,
            .Repr = self.Repr,
        };
    }

    pub fn mulSpec(comptime self: MatrixSpec, comptime other: MatrixSpec) MatrixSpec {
        if (self.m != other.n) @compileError("incompatible matrix dimensions");
        if (self.Repr != other.Repr) @compileError("incompatible matrix backing types");
        return .{
            .n = self.n,
            .m = other.m,
            .Repr = self.Repr,
        };
    }

    pub fn homogenousSpec(comptime self: MatrixSpec) MatrixSpec {
        if (self.n != 1 and self.m != 1) @compileError("expected vector or point");
        if (self.n == 1 and self.m == 1) @compileError("unable to homogenize a scalar");
        return .{
            .n = if (self.n == 1) 1 else self.n - 1,
            .m = if (self.m == 1) 1 else self.m - 1,
            .Repr = self.Repr,
        };
    }
};

pub fn isMatrix(comptime T: type) void {
    const errf = "expected a matrix type, got {}";
    comptime {
        const ti = switch (@typeInfo(T)) {
            .@"struct" => |s| s.fields,
            else => @compileError(std.fmt.comptimePrint(errf, .{T})),
        };
        if (ti.len != 2) @compileError(std.fmt.comptimePrint(errf, .{T}));
        var name_ix: ?comptime_int = null;
        for (ti, 0..) |f, i| {
            if (std.mem.eql(u8, f.name, "matrix_spec")) name_ix = i;
        }

        if (name_ix == null) @compileError(std.fmt.comptimePrint(errf, .{T}));
        const nix: usize = @intCast(name_ix.?);
        if (ti[nix].type != MatrixSpec) @compileError(std.fmt.comptimePrint(errf, .{T}));
        if (ti[nix].default_value_ptr) |p| {
            const dsp: *const MatrixSpec = @ptrCast(p);
            const data_fc = ti[1 - nix];
            if (!std.mem.eql(u8, data_fc.name, "data")) @compileError(std.fmt.comptimePrint(errf, .{T}));
            const D = data_fc.type;
            switch (@typeInfo(D)) {
                .array => |a| {
                    if (a.len != dsp.len() or a.child != dsp.Repr) @compileError(std.fmt.comptimePrint(errf, .{T}));
                },
                else => @compileError(std.fmt.comptimePrint(errf, .{T})),
            }
        } else @compileError(std.fmt.comptimePrint(errf, .{T}));
    }
}

pub fn matrixCast(v: anytype) Matrix(v.matrix_spec) {
    isMatrix(@TypeOf(v));
    return v;
}

fn anyMatMul(left: anytype, right: anytype, out: *Matrix(MatrixSpec.mulSpec(left.matrix_spec, right.matrix_spec))) void {
    const lsp = left.matrix_spec;
    const rsp = right.matrix_spec;

    const new_rows = lsp.n;
    const new_cols = rsp.m;
    const shared_rc = lsp.m;

    for (0..new_rows) |r| {
        for (0..new_cols) |c| {
            const out_ix = r * new_cols + c;
            out.data[out_ix] = 0;
            // c_{i, j} = sum_{k in shared_rc} a_{i, k} * b_{k, i}
            for (0..lsp.m) |s| {
                out.data[out_ix] += left.data[r * shared_rc + s] * right.data[s * new_cols + c];
            }
        }
    }
}

pub fn elemCast(elem: anytype, Into: type) Into {
    return switch (@typeInfo(@TypeOf(elem))) {
        .int => switch (@typeInfo(Into)) {
            .int => @intCast(elem),
            .float => @floatFromInt(elem),
            else => unreachable,
        },
        .float => switch (@typeInfo(Into)) {
            .int => @trunc(elem),
            .float => @floatCast(elem),
            else => unreachable,
        },
        else => unreachable,
    };
}

test {
    std.testing.refAllDecls(@This());
}

test "anyMatMul" {
    const a: Matrix(.{ .n = 3, .m = 2 }) = .init(.{ 0, 1, 2, 3, 4, 5 });
    const b: Matrix(.{ .n = 2, .m = 1 }) = .init(.{ 0, 1 });
    var c: Matrix(.{ .n = 3, .m = 1 }) = .@"0";

    anyMatMul(a, b, &c);
    try std.testing.expectEqual(.{ 1, 3, 5 }, c.data);
}

test "transpose_works" {
    var m: Matrix(.{ .n = 2, .m = 3 }) = .init(.{ 0, 1, 2, 3, 4, 5 });

    try std.testing.expectEqual(.{ 0, 1, 2, 3, 4, 5 }, m.data);
    try std.testing.expectEqual(.{ 0, 3, 1, 4, 2, 5 }, m.transpose().data);
}

test "dot" {
    const x: Matrix(.{ .n = 3, .m = 1 }) = .init(.{ 0, 1, 2 });
    const y: Matrix(.{ .n = 3, .m = 1 }) = .init(.{ 1, 2, 3 });

    try std.testing.expectEqual(8, x.dot(&y));
}

test "homogenous" {
    var x: Matrix(.{ .n = 3, .m = 1 }) = .init(.{ 0, 1, 2 });
    var o: Matrix(.{ .n = 2, .m = 1 }) = .@"0";
    try x.projectHomogenous(&o, .{});

    try std.testing.expectEqual(.{ 0.0, 0.5 }, o.data);

    o = .@"0";
    try x.projectHomogenous(&o, .{ .dim_ix = 1 });

    try std.testing.expectEqual(.{ 0.0, 2.0 }, o.data);

    try std.testing.expectError(error.DivisionByZero, x.projectHomogenous(&o, .{ .dim_ix = 0 }));
}

test "lens" {
    var x: Matrix(.{ .n = 3, .m = 1 }) = .init(.{ 0, 1, 2 });

    isMatrix(Matrix(.{ .n = 3, .m = 1 }));
    try std.testing.expectEqual(5, x.euclideanLen2());
    try std.testing.expectEqual(3, x.manhattanLen());

    x.normalize();

    try std.testing.expectApproxEqRel(1, x.euclideanLen2(), 0.001);
}
