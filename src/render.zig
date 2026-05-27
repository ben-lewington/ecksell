const std = @import("std");
const math = @import("math");
pub const gl = @import("gl");

pub const Uniform = struct {
    pub const Type = enum {
        image,
        float,
        float2,
        float3,
        float4,
        int,
        uint,
        mat3x3,
        mat4x4,
        mat4x4_arr,
    };

    pub const Value = union(Type) {

        fn fromMatrix(val: anytype) Value {
            const m = math.matrixCast(val);
            _ = m;
        }
    };
};

test {
    std.testing.refAllDecls(@This());
}
