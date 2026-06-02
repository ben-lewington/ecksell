const render = @import("../render.zig");
const shaders = @import("shaders.zig");

pub const tris_no_uniforms_solid_color: render.Program = .{
    .vertex = shaders.xy,
    .fragment = shaders.solid_color,
};

pub const box_renderer: render.Program = .{
    .vertex = shaders.xyuvt,
    .fragment = shaders.box,
};

pub const text_renderer: render.Program = .{
    .vertex = shaders.xyuvt,
    .fragment = shaders.text_bitmap,
};
