const render = @import("../render.zig");

pub const xyuvrgba_vs: render.Shader = .{
    .type = .vertex,
    .code =
    \\#version 330 core
    \\layout(location = 0) in vec2 pos;
    \\layout(location = 1) in vec2 uv_in;
    \\layout(location = 2) in uint rgba_in;
    \\out vec2 uv;
    \\out vec4 rgba;
    \\uniform mat3x3 pix_to_ndc_affine;
    \\uniform float depth;
    \\
    \\vec4 unpack_rgba(uint c)
    \\{
    \\    return vec4(
    \\        float((c >>  0u) & 0xffu),
    \\        float((c >>  8u) & 0xffu),
    \\        float((c >> 16u) & 0xffu),
    \\        float((c >> 24u) & 0xffu)
    \\    ) / 255.0;
    \\}
    \\
    \\void main() {
    \\    vec3 to_ndc = pix_to_ndc_affine * vec3(pos, 1.0);
    \\    gl_Position = vec4(to_ndc.xy, depth, 1.0);
    \\    uv = uv_in;
    \\    rgba = unpack_rgba(rgba_in);
    \\}
    ,
    .uniforms = .{ .names = &.{ "pix_to_ndc_affine", "depth" }, .types = &.{ .mat3x3, .float } },
    .inputs = .{
        .names = &.{ "pos", "uv_in", "rgba_in" },
        .types = &.{ .float2, .float2, .uint },
    },
    .outputs = .{ .names = &.{ "uv", "rgba" }, .types = &.{ .float2, .float4 } },
};

pub const box: render.Program = .{
    .vertex = xyuvrgba_vs,
    .fragment = .{
        .type = .fragment,
        .code =
        \\#version 330
        \\in vec2 uv;
        \\in vec4 rgba;
        \\
        \\out vec4 fragment;
        \\
        \\uniform sampler2D tex;
        \\uniform vec2 total_size;
        \\uniform float corner_radius;
        \\
        \\void main()
        \\{
        \\    fragment = rgba * texture(tex, uv);
        \\    if (corner_radius <= 0.0) return;
        \\
        \\    vec2 p = uv * total_size;
        \\    vec2 half_size = total_size * 0.5;
        \\    float radius = min(corner_radius, min(half_size.x, half_size.y));
        \\    vec2 q = abs(p - half_size) - (half_size - vec2(radius));
        \\    float dist = length(max(q, 0.0)) - radius;
        \\    float alpha = 1.0 - smoothstep(0.0, 1.0, dist);
        \\    fragment.a *= alpha;
        \\}
        ,
        .uniforms = .{ .names = &.{ "tex", "total_size", "corner_radius" }, .types = &.{ .image, .float2, .float } },
        .inputs = .{ .names = &.{ "uv", "rgba" }, .types = &.{ .float2, .float4 } },
        .outputs = .{ .names = &.{"fragment"}, .types = &.{.float4} },
    },
};

pub const XyUvRgba = box.Inputs();
