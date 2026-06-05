const std = @import("std");
const mat = @import("matrix.zig");
const geom = @import("geometry.zig");

pub fn Vector(comptime n: comptime_int, Repr: type) type {
    return Matrix(.{ .n = n, .m = 1, .Repr = Repr });
}

pub const Matrix = mat.Matrix;
pub const isMatrix = mat.isMatrix;
pub const matrixCast = mat.matrixCast;

pub const Point1 = Matrix(.{ .n = 1, .m = 1 });
pub const Point2 = Matrix(.{ .n = 1, .m = 2 });
pub const Point3 = Matrix(.{ .n = 1, .m = 3 });
pub const Point4 = Matrix(.{ .n = 1, .m = 4 });

pub const Vec1 = Matrix(.{ .n = 1, .m = 1 });
pub const Vec2 = Matrix(.{ .n = 2, .m = 1 });
pub const Vec3 = Matrix(.{ .n = 3, .m = 1 });
pub const Vec4 = Matrix(.{ .n = 4, .m = 1 });

pub const Lattice1 = Matrix(.{ .n = 1, .m = 1, .Repr = i32 });
pub const Lattice2 = Matrix(.{ .n = 2, .m = 1, .Repr = i32 });
pub const Lattice3 = Matrix(.{ .n = 3, .m = 1, .Repr = i32 });
pub const Lattice4 = Matrix(.{ .n = 4, .m = 1, .Repr = i32 });

pub const PosLattice1 = Matrix(.{ .n = 1, .m = 1, .Repr = u32 });
pub const PosLattice2 = Matrix(.{ .n = 2, .m = 1, .Repr = u32 });
pub const PosLattice3 = Matrix(.{ .n = 3, .m = 1, .Repr = u32 });
pub const PosLattice4 = Matrix(.{ .n = 4, .m = 1, .Repr = u32 });

pub const WordPosLattice1 = Matrix(.{ .n = 1, .m = 1, .Repr = usize });
pub const WordPosLattice2 = Matrix(.{ .n = 2, .m = 1, .Repr = usize });
pub const WordPosLattice3 = Matrix(.{ .n = 3, .m = 1, .Repr = usize });
pub const WordPosLattice4 = Matrix(.{ .n = 4, .m = 1, .Repr = usize });

pub const Mat2x2 = Matrix(.{ .n = 2, .m = 2 });
pub const Mat3x3 = Matrix(.{ .n = 3, .m = 3 });
pub const Mat4x4 = Matrix(.{ .n = 4, .m = 4 });

pub const Cube = geom.Cube;
pub const Cube2 = Cube(2, .{});
pub const PixelCube2 = Cube(2, .{ .Repr = i32 });

pub fn vertexToGLCoordsAffine(win_size: WordPosLattice2) Mat3x3 {
    const w, const h = @as([2]f32, .{
        @floatFromInt(win_size.data[0]),
        @floatFromInt(win_size.data[1]),
    });
    return .init(.{ 2 / w, 0, -1, 0, -2 / h, 1, 0, 0, 1 });
}

pub fn affineTransformPixelSpace(scale: Vec2, translate: Vec2) Mat3x3 {
    return .init(.{ scale.data[0], 0, translate.data[0], 0, scale.data[1], translate.data[1], 0, 0, 1 });
}

pub const Fraction = packed struct (u32) {
    num: i16,
    denom: i16,

    pub const @"0": Fraction = .{0, 1};
    pub const @"1": Fraction = .{1, 1};
    pub const inf: Fraction = .{1, 0};
    pub const ninf: Fraction = .{-1, 0};

    pub fn int(num: i16) Fraction {
        return .{
            .num = num,
            .denom = 1,
        };
    }

    pub fn init(num: i16, denom: i16) !Fraction {
        var ret: Fraction = .{
            .num = num,
            .denom = denom,
        };

        try ret.reduce();

        return ret;
    }

    fn reduce(self: *Fraction) !void {
        if (self.denom == 0) return error.ReducingInfiniteFraction;
        const d = std.math.gcd(self.num, self.denom);
        self.num = @divExact(self.num, d);
        self.denom = @divExact(self.denom, d);
    }

    pub fn real(self: Fraction) f32 {
        const n: f32 = @floatFromInt(self.num);
        const d: f32 = @floatFromInt(self.denom);
        return n / d;
    }

    pub fn eql(self: Fraction, other: Fraction) bool {
        return self.num * other.denom == other.num * self.denom;
    }

    pub fn mul(self: Fraction, other: Fraction) Fraction {
        return .{
            .num = self.num * other.num,
            .denom = self.denom * other.denom,
        };
    }

    pub fn add(self: Fraction, other: Fraction) Fraction {
        return .{
            .num = self.num * other.denom + self.denom * other.num,
            .denom = self.denom * other.denom,
        };
    }
};

test {
    std.testing.refAllDecls(@This());
}
