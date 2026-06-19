const math = @import("math");
const render = @import("../render.zig");

pub const xyuvrgba_vs: render.Shader = .{
    .type = .vertex,
    .code =
    \\#version 330 core
    \\layout(location = 0) in vec2 pos;
    \\layout(location = 1) in vec2 uv;
    \\layout(location = 2) in uint rgba;
    \\out vec2 uv_out;
    \\out vec4 rgba_out;
    \\uniform mat3x3 pix_to_ndc_affine;
    \\uniform float depth;
    \\
    \\void main() {
    \\    vec3 to_ndc = pix_to_ndc_affine * vec3(pos, 1.0);
    \\    gl_Position = vec4(to_ndc.xy, depth, 1.0);
    \\    uv_out = uv;
    \\    rgba_out = vec4(
    \\        float((rgba >>  0u) & 0xffu),
    \\        float((rgba >>  8u) & 0xffu),
    \\        float((rgba >> 16u) & 0xffu),
    \\        float((rgba >> 24u) & 0xffu)
    \\    ) / 255.0;
    \\}
    ,
    .uniforms = .{ .names = &.{ "pix_to_ndc_affine", "depth" }, .types = &.{ .mat3x3, .float } },
    .Inputs = XyUvRgba,
    .Outputs = struct {
        uv_out: math.Vec2,
        rgba_out: math.Vec4,
    },
};

pub const XyUvRgba = struct {
    pos: math.Vec2,
    uv: math.Vec2,
    rgba: math.PosLattice1,
};

pub const box: render.Program = .{
    .vertex = xyuvrgba_vs,
    .fragment = .{
        .type = .fragment,
        .code =
        \\#version 330
        \\in vec2 uv_out;
        \\in vec4 rgba_out;
        \\
        \\out vec4 fragment;
        \\
        \\uniform sampler2D tex;
        \\uniform vec2 total_size;
        \\uniform float corner_radius;
        \\
        \\void main()
        \\{
        \\    fragment = rgba_out * texture(tex, uv_out);
        \\    if (corner_radius <= 0.0) return;
        \\
        \\    vec2 p = uv_out * total_size;
        \\    vec2 half_size = total_size * 0.5;
        \\    float radius = min(corner_radius, min(half_size.x, half_size.y));
        \\    vec2 q = abs(p - half_size) - (half_size - vec2(radius));
        \\    float dist = length(max(q, 0.0)) - radius;
        \\    float alpha = 1.0 - smoothstep(0.0, 1.0, dist);
        \\    fragment.a *= alpha;
        \\}
        ,
        .uniforms = .{
            .names = &.{ "tex", "total_size", "corner_radius" },
            .types = &.{ .image, .float2, .float },
        },
        .Inputs = struct {
            uv_out: math.Vec2,
            rgba_out: math.Vec4,
        },
        .Outputs = struct {
            fragment: math.Vec4,
        },
    },
};
