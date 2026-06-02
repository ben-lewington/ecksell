const Shader = @import("../render.zig").Shader;

pub const xy: Shader = .{
    .type = .vertex,
    .code =
    \\#version 330 core
    \\layout (location = 0) in vec3 aPos;
    \\
    \\void main()
    \\{
    \\    gl_Position = vec4(aPos, 1.0);
    \\}
    ,
    .inputs = .{ .names = &.{"aPos"}, .types = &.{.float3} },
    .outputs = .{},
};

pub const xyt: Shader = .{
    .type = .vertex,
    .code =
    \\#version 330
    \\in vec2 vPos;
    \\uniform mat3x3 transform = mat3x3(
    \\    1.0, 0.0, 0.0,
    \\    0.0, 1.0, 0.0,
    \\    0.0, 0.0, 1.0
    \\);
    \\uniform float depth = 0.0;
    \\void main()
    \\{
    \\    vec3 transformed = transform * vec3(vPos, 1.0);
    \\    gl_Position = vec4(transformed.x, transformed.y, depth, transformed.z);
    \\}
    ,
    .uniforms = .{
        .names = &.{ "transform", "depth" },
        .types = &.{ .mat3x3, .float },
    },
};

pub const xyuvt: Shader = .{
    .type = .vertex,
    .code =
    \\#version 330
    \\in vec2 vUv;
    \\in vec2 vPos;
    \\out vec2 uv;
    \\uniform mat3x3 transform = mat3x3(
    \\    1, 0.0, 0.0,
    \\    0.0, 1, 0.0,
    \\    0.0, 0.0, 1.0
    \\);
    \\uniform float depth = 0.0;
    \\void main()
    \\{
    \\    vec3 transformed = transform * vec3(vPos, 1.0);
    \\    gl_Position = vec4(transformed.x, transformed.y, depth, 1.0);
    \\    uv = vUv;
    \\}
    ,
    .uniforms = .{
        .names = &.{ "transform", "depth" },
        .types = &.{ .mat3x3, .float },
    },
    .inputs = .{ .names = &.{"vUv", "vPos"}, .types = &.{.float2, .float2} },
    .outputs = .{ .names = &.{"uv"}, .types = &.{.float2} },
};

pub const solid_color: Shader = .{
    .type = .fragment,
    .code =
    \\#version 330
    \\out vec4 fragment;
    \\uniform vec3 color;
    \\void main()
    \\{
    \\    fragment = vec4(color, 1.0);
    \\}
    ,
    .uniforms = .{
        .names = &.{"color"},
        .types = &.{.float3},
    },
    .inputs = .{},
    .outputs = .{ .names = &.{"fragment"}, .types = &.{.float4} },
};

pub const image_sampler_rgba: Shader = .{
    .type = .fragment,
    .code =
    \\#version 330
    \\in vec2 uv;
    \\out vec4 fragment;
    \\uniform sampler2D input_image;
    \\void main()
    \\{
    \\    fragment = texture(input_image, vec2(uv.x, uv.y));
    \\}
    ,
    .uniforms = .{
        .names = &.{"input_image"},
        .types = &.{.image},
    },
    .inputs = .{ .names = &.{"uv"}, .types = &.{.float2} },
    .outputs = .{ .names = &.{"fragment"}, .types = &.{.float4} },
};

pub const image_sampler_grayscale: Shader = .{
    .type = .fragment,
    .code =
    \\#version 330
    \\in vec2 uv;
    \\out vec4 fragment;
    \\uniform sampler2D input_image;
    \\void main()
    \\{
    \\    float color = texture(input_image, vec2(uv.x, uv.y)).r;
    \\    fragment = vec4(color, color, color, 1.0);
    \\}
    ,
    .uniforms = .{
        .names = &.{"input_image"},
        .types = &.{.image},
    },
    .inputs = .{ .names = &.{"uv"}, .types = &.{.float2} },
    .outputs = .{ .names = &.{"fragment"}, .types = &.{.float4} },
};

pub const box: Shader = .{
    .type = .fragment,
    .code =
    \\#version 330
    \\in vec2 uv;
    \\out vec4 fragment;
    \\uniform vec3 color;
    \\uniform vec2 total_size;
    \\uniform float corner_radius;
    \\
    \\bool inCorner(vec2 corner_coord) {
    \\    bool x_out = corner_coord.x >= total_size.x - corner_radius;
    \\    bool y_out = corner_coord.y >= total_size.y - corner_radius;
    \\    return x_out && y_out;
    \\}
    \\
    \\void main()
    \\{
    \\    vec2 pixel_coord = uv * total_size;
    \\    vec2 corner_coord = (abs(uv - 0.5) + 0.5) * total_size;
    \\    if (inCorner(corner_coord)) {
    \\        vec2 rel_0 = corner_coord - total_size + corner_radius;
    \\        if (rel_0.x * rel_0.x + rel_0.y * rel_0.y > corner_radius * corner_radius) discard;
    \\    }
    \\    fragment = vec4(color, 1.0);
    \\}
    ,
    .uniforms = .{
        .names = &.{
            "color",
            "total_size",
            "corner_radius",
        },
        .types = &.{
            .float3,
            .float2,
            .float,
        },
    },
    .inputs = .{ .names = &.{"uv"}, .types = &.{.float2} },
    .outputs = .{ .names = &.{"fragment"}, .types = &.{.float4} },
};

pub const text: Shader = .{
    .type = .fragment,
    .code =
    \\#version 330
    \\in vec2 uv;
    \\out vec4 fragment;
    \\uniform sampler2D input_df;
    \\uniform float multiplier = 100.0;
    \\uniform vec3 color;
    \\void main()
    \\{
    \\    float distance = texture(input_df, uv).r;
    \\    float N = 1.0 / multiplier;
    \\    float alpha = smoothstep(-N, N, distance);
    \\    fragment = vec4(color, alpha);
    \\}
    ,
    .uniforms = .{
        .names = &.{
            "input_df",
            "multiplier",
            "color",
        },
        .types = &.{
            .image,
            .float,
            .float3,
        }
    },
    .inputs = .{ .names = &.{"uv"}, .types = &.{.float2} },
    .outputs = .{ .names = &.{"fragment"}, .types = &.{.float4} },
};

pub const text_bitmap: Shader = .{
    .type = .fragment,
    .code =
    \\#version 330
    \\in vec2 uv;
    \\out vec4 fragment;
    \\uniform sampler2D input_df;
    \\uniform float multiplier = 100.0;
    \\uniform vec3 color;
    \\void main()
    \\{
    \\    float alpha = texture(input_df, uv).r;
    \\    fragment = vec4(color, alpha);
    \\}
    ,
    .uniforms = .{
        .names = &.{
            "input_df",
            "multiplier",
            "color",
        },
        .types = &.{
            .image,
            .float,
            .float3,
        }
    },
    .inputs = .{ .names = &.{"uv"}, .types = &.{.float2} },
    .outputs = .{ .names = &.{"fragment"}, .types = &.{.float4} },
};
