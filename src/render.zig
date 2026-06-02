const std = @import("std");
const math = @import("math");
pub const glb = @import("render/gl.zig");
pub const gl = @import("gl");
pub const shaders = @import("render/shaders.zig");
pub const programs = @import("render/programs.zig");
pub const Text = @import("render/Text.zig");
const utils = @import("utils.zig");

pub const Program = struct {
    vertex: Shader,
    fragment: Shader,

    pub fn make(comptime self: Program) !Compiled(self) {
        const vshader = try self.vertex.make();
        defer gl.glDeleteShader(vshader);
        const fshader = try self.fragment.make();
        defer gl.glDeleteShader(fshader);
        const program = gl.glCreateProgram();

        gl.glAttachShader(program, vshader);
        gl.glAttachShader(program, fshader);
        gl.glLinkProgram(program);
        var status: c_int = 0;
        gl.glGetProgramiv(program, gl.GL_LINK_STATUS, &status);

        if (status == gl.GL_TRUE) return .{ .program = program };

        var buf: [1024]u8 = undefined;
        var len: gl.GLsizei = 0;
        gl.glGetProgramInfoLog(program, buf.len, &len, &buf);
        std.log.err("Program linking failed: {s}", .{buf[0..@intCast(len)]});
        return error.ProgramLinkFailed;
    }

    pub fn Inputs(comptime self: Program) type {
        return Shader.GpuParams(self.vertex.inputs.names, self.vertex.inputs.types);
    }

    pub fn Compiled(comptime self: Program) type {
        const Uniforms = Shader.Uniforms(&.{ self.vertex, self.fragment });
        return struct {
            const Prog = @This();
            pub const ProgVertexElem = self.Inputs();
            pub const ProgRenderSource = RenderSource.Typed(ProgVertexElem);
            pub const ProgBuffer = Buffer.Typed(ProgVertexElem);

            program: gl.GLuint,

            pub fn makeRenderSource(this: Prog, buf: ProgBuffer) ProgRenderSource {
                var rs: ProgRenderSource = .init();
                rs.bindData(this.program, buf);
                return rs;
            }

            pub fn makeRenderSourceImm(this: Prog, data: []const ProgVertexElem) ProgRenderSource {
                var rs: ProgRenderSource = .init();
                rs.bindData(this.program, .init(data));
                return rs;
            }

            pub fn render(
                this: Prog,
                uniforms: Uniforms,
                data: ProgRenderSource,
                options: struct {
                    mode: glb.DrawMode = .triangles,
                },
            ) !void {
                gl.glUseProgram(this.program);
                gl.glBindVertexArray(data.inner.vao);
                inline for (@typeInfo(@TypeOf(uniforms)).@"struct".fields) |sf| {
                    const loc = gl.glGetUniformLocation(this.program, sf.name);
                    const val = @field(uniforms, sf.name);
                    std.debug.print("{s}: {}: {any}\n", .{sf.name, loc, val.data});
                    // std.debug.print("{s}: {}\n", .{sf.name, loc});
                    if (loc >= 0) {
                        switch (sf.type) {
                            math.Vector(1, gl.GLuint) => {
                                gl.glActiveTexture(gl.GL_TEXTURE0);
                                gl.glBindTexture(gl.GL_TEXTURE_2D, val.data[0]);
                                gl.glUniform1i(loc, 0);
                            },
                            math.Vec1 => gl.glUniform1f(loc, val.data[0]),
                            math.Vec2 => gl.glUniform2f(loc, val.data[0], val.data[1]),
                            math.Vec3 => gl.glUniform3f(loc, val.data[0], val.data[1], val.data[2]),
                            math.Vec4 => gl.glUniform4f(loc, val.data[0], val.data[1], val.data[2], val.data[3]),
                            math.Lattice1 => gl.glUniform1i(loc, val.data[0]),
                            math.PosLattice1 => gl.glUniform1ui(loc, val.data[0]),
                            math.Mat3x3 => gl.glUniformMatrix3fv(loc, 1, gl.GL_TRUE, &val.data),
                            math.Mat4x4 => gl.glUniformMatrix4fv(loc, 1, gl.GL_TRUE, &val.data),
                            []math.Mat4x4 => gl.glUniformMatrix4fv(loc, val.len, gl.GL_FALSE, val.ptr),
                            else => unreachable,
                        }
                    }
                }
                gl.glDrawArrays(@intFromEnum(options.mode), 0, @intCast(data.inner.len));
            }
        };
    }
};

pub const RenderSource = struct {
    vao: gl.GLuint,
    len: usize = 0,

    pub fn init() RenderSource {
        var vao: gl.GLuint = 0;
        gl.glCreateVertexArrays(1, &vao);
        return .{ .vao = vao };
    }

    pub fn Typed(comptime Elem: type) type {
        return struct {
            const Self = @This();
            comptime Type: type = Elem,
            inner: RenderSource,

            pub fn init() Self {
                return .{ .inner = .init() };
            }

            pub fn bindData(self: *Self, program: gl.GLuint, data: Buffer.Typed(Elem)) void {
                const binding_index = 0;
                gl.glVertexArrayVertexBuffer(self.inner.vao, binding_index, data.inner.bo, 0, @sizeOf(Elem));

                inline for (@typeInfo(Elem).@"struct".fields) |field| {
                    const loc = gl.glGetAttribLocation(program, field.name);
                    if (loc >= 0) {
                        gl.glEnableVertexArrayAttrib(self.inner.vao, @intCast(loc));
                        const ai = @typeInfo(@FieldType(field.type, "data")).array;
                        const num_elems = ai.len;
                        const gl_type = switch (@typeInfo(ai.child)) {
                            .float => |fi| switch (fi.bits) {
                                32 => gl.GL_FLOAT,
                                else => @compileError("Unhandled gl float bits"),
                            },
                            .int => |ii| switch (ii.signedness) {
                                .signed => {
                                    switch (ii.bits) {
                                        8 => gl.GL_BYTE,
                                        16 => gl.GL_SHORT,
                                        32 => gl.GL_INT,
                                        else => @compileError("Unhandled gl uint bits"),
                                    }
                                },
                                .unsigned => {
                                    switch (ii.bits) {
                                        8 => gl.GL_UNSIGNED_BYTE,
                                        16 => gl.GL_UNSIGNED_SHORT,
                                        32 => gl.GL_UNSIGNED_INT,
                                        else => @compileError("Unhandled gl uint bits"),
                                    }
                                },
                            },
                            else => unreachable,
                        };
                        const offs = @offsetOf(Elem, field.name);
                        switch (gl_type) {
                            gl.GL_FLOAT => {
                                gl.glVertexArrayAttribFormat(
                                    self.inner.vao,
                                    @intCast(loc),
                                    num_elems,
                                    gl_type,
                                    gl.GL_FALSE,
                                    @intCast(offs),
                                );
                            },
                            gl.GL_BYTE,
                            gl.GL_SHORT,
                            gl.GL_INT,
                            gl.GL_UNSIGNED_BYTE,
                            gl.GL_UNSIGNED_SHORT,
                            gl.GL_UNSIGNED_INT,
                            => {
                                gl.glVertexArrayAttribIFormat(
                                    self.inner.vao,
                                    @intCast(loc),
                                    num_elems,
                                    gl_type,
                                    @intCast(offs),
                                );
                            },
                            else => @compileError("Unknown type"),
                        }
                        gl.glVertexArrayAttribBinding(self.inner.vao, @intCast(loc), binding_index);
                    }
                }

                self.inner.len = data.inner.len;
            }
        };
    }
};

pub const Buffer = struct {
    bo: gl.GLuint,
    len: usize = 0,

    pub fn init() Buffer {
        var bo: gl.GLuint = 0;
        gl.glCreateBuffers(1, &bo);
        return .{ .bo = bo };
    }

    pub fn Typed(comptime Elem: type) type {
        return struct {
            const Self = @This();
            comptime Type: type = Elem,
            inner: Buffer,

            pub fn init(data: []const Elem) Self {
                var inner: Buffer = .init();
                gl.glNamedBufferData(inner.bo, @intCast(data.len * @sizeOf(Elem)), data.ptr, gl.GL_STATIC_DRAW);
                inner.len = data.len;
                return .{ .inner = inner };
            }

            pub fn updateData(self: *Self, data: []const Elem) void {
                gl.glNamedBufferData(self.inner.bo, @intCast(data.len * @sizeOf(Elem)), data.ptr, gl.GL_STATIC_DRAW);
                self.inner.len = data.len;
            }
        };
    }
};

pub const Shader = struct {
    type: enum {
        vertex,
        fragment,

        pub fn toGL(self: @This()) c_uint {
            return switch (self) {
                .vertex => gl.GL_VERTEX_SHADER,
                .fragment => gl.GL_FRAGMENT_SHADER,
            };
        }
    },
    code: [:0]const u8,
    uniforms: struct {
        names: []const []const u8 = &.{},
        types: []const Uniform = &.{},
    } = .{},
    inputs: struct {
        names: []const []const u8 = &.{},
        types: []const Uniform = &.{},
    },
    outputs: struct {
        names: []const []const u8 = &.{},
        types: []const Uniform = &.{},
    },

    pub fn make(comptime self: Shader) !gl.GLuint {
        const shader = gl.glCreateShader(self.type.toGL());
        gl.glShaderSource(shader, 1, @ptrCast(&self.code), null);
        gl.glCompileShader(shader);

        var status: c_int = 0;
        gl.glGetShaderiv(shader, gl.GL_COMPILE_STATUS, &status);

        if (status == gl.GL_TRUE) return shader;

        var buf: [1024]u8 = undefined;
        var len: gl.GLsizei = 0;
        gl.glGetShaderInfoLog(shader, buf.len, &len, &buf);
        std.log.err("Shader compilation failed: {s}", .{buf[0..@intCast(len)]});
        return error.ShaderCompilationFailed;
    }

    pub fn Uniforms(comptime input_shaders: []const Shader) type {
        comptime {
            var total_uniform_names = 0;
            for (input_shaders) |shader| {
                total_uniform_names += shader.uniforms.names.len;
            }
            var outp_names: [total_uniform_names][]const u8 = undefined;
            var outp_types: [total_uniform_names]Uniform = undefined;
            var ix = 0;
            var PrevOutput: ?type = null;
            for (input_shaders) |shader| {
                for (shader.uniforms.names, shader.uniforms.types) |name, t| {
                    var found = false;
                    for (0..ix) |i| {
                        if (std.mem.eql(u8, outp_names[i], name)) {
                            if (outp_types[i] != t)
                                @compileError("uniform appears twice with different types");
                            found = true;
                        }
                    }
                    if (!found) {
                        outp_names[ix] = name;
                        outp_types[ix] = t;
                        ix += 1;
                    }
                }
                const CurInput = GpuParams(shader.inputs.names, shader.inputs.types);
                if (PrevOutput) |P| {
                    utils.expectStructsIsomorphic(P, CurInput);
                }
                PrevOutput = GpuParams(shader.outputs.names, shader.outputs.types);
            }

            return GpuParams(outp_names[0..ix], outp_types[0..ix]);
        }
    }

    fn GpuParams(
        comptime names: []const []const u8,
        comptime types: []const Uniform,
    ) type {
        const real_types: *const [types.len]type = comptime b: {
            var tys: [types.len]type = undefined;
            for (types, 0..) |uty, i| {
                tys[i] = uty.Reify();
            }
            break :b tys[0..types.len];
        };

        const attrs: [types.len]std.builtin.Type.StructField.Attributes = @splat(.{});

        return @Struct(.auto, null, names, real_types, &attrs);
    }
};

pub const Uniform = enum {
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

    pub fn Reify(comptime self: Uniform) type {
        return switch (self) {
            .image => math.Vector(1, gl.GLuint),
            .float => math.Vec1,
            .float2 => math.Vec2,
            .float3 => math.Vec3,
            .float4 => math.Vec4,
            .int => math.Lattice1,
            .uint => math.PosLattice1,
            .mat3x3 => math.Mat3x3,
            .mat4x4 => math.Mat4x4,
            .mat4x4_arr => []math.Mat4x4,
        };
    }
};

test {
    std.testing.refAllDecls(@This());
}
