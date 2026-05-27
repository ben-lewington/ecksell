const std = @import("std");
const mat = @import("matrix.zig");

pub fn Vector(comptime n: comptime_int, Repr: type) type {
    return Matrix(.{.n = n, .m = 1, .Repr = Repr});
}

pub const Matrix = mat.Matrix;
pub const isMatrix = mat.isMatrix;
pub const matrixCast = mat.matrixCast;


pub const Point2 = Matrix(.{ .n = 1, .m = 2 });
pub const Point3 = Matrix(.{ .n = 1, .m = 3 });
pub const Point4 = Matrix(.{ .n = 1, .m = 4 });

pub const Vec2 = Matrix(.{ .n = 2, .m = 1 });
pub const Vec3 = Matrix(.{ .n = 3, .m = 1 });
pub const Vec4 = Matrix(.{ .n = 4, .m = 1 });

pub const Mat2x2 = Matrix(.{ .n = 2, .m = 2 });
pub const Mat3x3 = Matrix(.{ .n = 3, .m = 3 });
pub const Mat4x4 = Matrix(.{ .n = 4, .m = 4 });


test {
    std.testing.refAllDecls(@This());
}
