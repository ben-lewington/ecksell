const raylib = @import("raylib");
const std = @import("std");

pub fn buildWindow(b: *std.Build, optimize: std.builtin.OptimizeMode) *std.Build.Module {
    const glfw_zig = b.addTranslateC(.{
        .root_source_file = b.path("src/window/glfw.h"),
        .target = b.graph.host,
        .optimize = optimize,
        .link_libc = true,
    });
    glfw_zig.linkSystemLibrary("glfw", .{});

    const glfw_mod = b.createModule(.{
        .root_source_file = b.path("src/window.zig"),
        .target = b.graph.host,
        .optimize = optimize,
        .imports = &.{
            .{ .name = "glfw", .module = b.createModule(.{
                .root_source_file = glfw_zig.getOutput(),
                .target = b.graph.host,
                .optimize = optimize,
                .link_libc = true,
            }) },
        },
    });

    glfw_mod.linkSystemLibrary("glfw", .{});

    return glfw_mod;
}

pub fn buildGL(b: *std.Build, optimize: std.builtin.OptimizeMode, gl_exts: []const []const u8) *std.Build.Module {
    const gl_zig = b.addTranslateC(.{
        .root_source_file = b.path("src/render/gl.h"),
        .target = b.graph.host,
        .optimize = optimize,
    });
    gl_zig.linkSystemLibrary("GL", .{});

    const loader_gen = b.addExecutable(.{
        .name = "inject_loader",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/render/gl_loader.zig"),
            .target = b.graph.host,
            .optimize = optimize,
        }),
    });

    loader_gen.root_module.addAnonymousImport("XmlParser", .{
        .root_source_file = b.path("src/XmlParser.zig"),
    });

    const run_loader_gen = b.addRunArtifact(loader_gen);
    run_loader_gen.addFileArg(gl_zig.getOutput());
    const gl_with_loader = run_loader_gen.addOutputFileArg("gl.zig");

    for (gl_exts) |extension| {
        run_loader_gen.addArg(extension);
    }

    const gl = b.createModule(.{
        .root_source_file = gl_with_loader,
        .target = b.graph.host,
    });
    gl.linkSystemLibrary("GL", .{});

    return gl;
}

pub fn build(b: *std.Build) void {
    const optimize = b.standardOptimizeOption(.{});
    const target = b.standardTargetOptions(.{});

    const math = b.createModule(.{
        .root_source_file = b.path("src/math/root.zig"),
        .target = b.graph.host,
        .optimize = optimize,
    });

    const gl = buildGL(b, optimize, &.{});
    const render = b.createModule(
        .{ .root_source_file = b.path("src/render.zig"), .imports = &.{
            .{ .name = "gl", .module = gl },
        }, .target = b.graph.host },
    );
    render.addImport("math", math);
    render.addAnonymousImport("stbtt", .{
        .root_source_file = b.path("src/render/stbtt.zig"),
        .link_libc = true,
    });

    const window = buildWindow(b, optimize);
    window.addImport("math", math);

    const zl = b.addModule("zl", .{
        .root_source_file = b.path("src/zl.zig"),
        .target = b.graph.host,
    });
    zl.addImport("math", math);
    zl.addImport("render", render);
    zl.addImport("window", window);

    const exe = b.addExecutable(.{
        .name = "zl_sheets",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .optimize = optimize,
            .target = target,
        }),
    });
    exe.root_module.addImport("math", math);
    exe.root_module.addImport("zl", zl);
    exe.root_module.addImport("render", render);
    exe.root_module.addImport("window", window);
    exe.root_module.linkSystemLibrary("glfw", .{});

    b.installArtifact(exe);

    const run = b.addRunArtifact(exe);

    run.step.dependOn(b.getInstallStep());

    if (b.args) |args| {
        run.addArgs(args);
    }

    const run_step = b.step("run", "run the app");
    run_step.dependOn(&run.step);

    const test_step = b.step("test", "Run tests");
    inline for (&.{ math, render, window, zl }) |mod| {
        const mod_tests = b.addTest(.{ .root_module = mod });
        const run_mod_tests = b.addRunArtifact(mod_tests);

        test_step.dependOn(&run_mod_tests.step);
    }

    const exe_tests = b.addTest(.{ .root_module = exe.root_module });
    const run_exe_tests = b.addRunArtifact(exe_tests);

    test_step.dependOn(&run_exe_tests.step);
}
