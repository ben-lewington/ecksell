const std = @import("std");
const gl = @import("gl");

pub const DrawMode = enum (c_uint) {
   points =  gl.GL_POINTS,
   line_strip =  gl.GL_LINE_STRIP,
   line_loop =  gl.GL_LINE_LOOP,
   lines =  gl.GL_LINES,
   line_strip_adjacency =  gl.GL_LINE_STRIP_ADJACENCY,
   lines_adjacency =  gl.GL_LINES_ADJACENCY,
   triangle_strip =  gl.GL_TRIANGLE_STRIP,
   triangle_fan =  gl.GL_TRIANGLE_FAN,
   triangles =  gl.GL_TRIANGLES,
   triangle_strip_adjacency =  gl.GL_TRIANGLE_STRIP_ADJACENCY,
   triangles_adjacency =  gl.GL_TRIANGLES_ADJACENCY,
   patches =  gl.GL_PATCHES,
};

test {
    _ = DrawMode;
}
