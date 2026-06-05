const std = @import("std");
const math = @import("math");
const glfw = @import("glfw.zig");
const c = glfw.c;

const Window = @This();

io: std.Io,
inner: *c.struct_GLFWwindow = undefined,
queue_buf: [1024]Event = undefined,
queue: std.Io.Queue(Event) = undefined,

pub const Event = union(enum) {
    key: Key,
    mouse_move: math.Point2,
    mouse_button: Mouse,
    scroll: f32,

    pub const Key = struct {
        action: glfw.Action,
        key: glfw.Key,
        mods: glfw.Modifiers,
    };

    pub const Mouse = struct {
        action: glfw.Action,
        button: glfw.MouseButton,
        mods: glfw.Modifiers,
    };
};

pub fn initPinned(self: *Window, io: std.Io, name: [:0]const u8, window_width: comptime_int, window_height: comptime_int) !void {
    _ = c.glfwSetErrorCallback(errorCallbackGlfw);

    if (c.glfwInit() != c.GLFW_TRUE) {
        return error.GLFWInit;
    }
    errdefer c.glfwTerminate();

    c.glfwWindowHint(c.GLFW_CONTEXT_VERSION_MAJOR, 3);
    c.glfwWindowHint(c.GLFW_CONTEXT_VERSION_MINOR, 3);
    c.glfwWindowHint(c.GLFW_OPENGL_PROFILE, c.GLFW_OPENGL_CORE_PROFILE);
    c.glfwWindowHint(c.GLFW_OPENGL_DEBUG_CONTEXT, 1);
    c.glfwWindowHint(c.GLFW_SAMPLES, 4);

    const window = c.glfwCreateWindow(window_width, window_height, name, null, null);
    if (window == null) {
        return error.CreateWindow;
    }
    errdefer c.glfwDestroyWindow(window);

    _ = c.glfwSetKeyCallback(window, keyCallbackGlfw);
    _ = c.glfwSetCursorPosCallback(window, cursorPositionCallbackGlfw);
    _ = c.glfwSetMouseButtonCallback(window, mouseButtonCallbackGlfw);
    _ = c.glfwSetScrollCallback(window, scrollCallbackGlfw);

    c.glfwMakeContextCurrent(window);
    c.glfwSwapInterval(1);

    c.glfwSetWindowUserPointer(window, self);

    self.inner = window.?;
    self.io = io;
    self.queue = .init(&self.queue_buf);
}

pub fn glLoader(_: *Window) *const fn ([*c]const u8) callconv(.c) ?*const fn () callconv(.c) void {
    return @ptrCast(&c.glfwGetProcAddress);
}

pub fn deinit(self: *Window) void {
    c.glfwDestroyWindow(self.inner);
    c.glfwTerminate();
}

pub fn closed(self: *Window) bool {
    return c.glfwWindowShouldClose(self.inner) == c.GLFW_TRUE;
}

pub fn getWindowSize(self: *Window) struct { c_int, c_int } {
    var width: c_int = 0;
    var height: c_int = 0;
    c.glfwGetFramebufferSize(self.inner, &width, &height);
    return .{ @intCast(width), @intCast(height) };
}

pub fn swapBuffers(self: *Window) void {
    c.glfwSwapBuffers(self.inner);
    c.glfwPollEvents();
}

pub fn enableCursor(self: *Window) void {
    c.glfwSetInputMode(self.inner, c.GLFW_CURSOR, c.GLFW_CURSOR_NORMAL);
}

pub fn disableCursor(self: *Window) void {
    c.glfwSetInputMode(self.inner, c.GLFW_CURSOR, c.GLFW_CURSOR_DISABLED);
}

fn logError(comptime msg: []const u8, e: anyerror, trace: ?*std.builtin.StackTrace) void {
    std.log.err(msg ++ ": {s}", .{@errorName(e)});
    if (trace) |t| std.debug.dumpErrorReturnTrace(t);
}

fn errorCallbackGlfw(_: c_int, description: [*c]const u8) callconv(.c) void {
    std.log.err("Error: {s}\n", .{std.mem.span(description)});
}

fn keyCallbackGlfw(glfw_window: ?*c.GLFWwindow, ikey: c_int, _: c_int, iaction: c_int, imodifiers: c_int) callconv(.c) void {
    const window: *Window = @ptrCast(@alignCast(c.glfwGetWindowUserPointer(glfw_window)));

    const key = std.enums.fromInt(glfw.Key, ikey) orelse return;
    const action: glfw.Action = @enumFromInt(iaction);
    const modifiers: glfw.Modifiers = @bitCast(imodifiers);
    window.queue.putOneUncancelable(window.io, .{ .key = .{
        .action = action,
        .key = key,
        .mods = modifiers,
    } }) catch |e| {
        logError("Failed to write key press", e, @errorReturnTrace());
    };
}

fn cursorPositionCallbackGlfw(glfw_window: ?*c.GLFWwindow, xpos: f64, ypos: f64) callconv(.c) void {
    const window: *Window = @ptrCast(@alignCast(c.glfwGetWindowUserPointer(glfw_window)));
    window.queue.putOneUncancelable(window.io, .{
        .mouse_move = .init(.{ @floatCast(xpos), @floatCast(ypos) }),
    }) catch |e| {
        logError("Failed to write mouse movement", e, @errorReturnTrace());
    };
}

fn mouseButtonCallbackGlfw(glfw_window: ?*c.GLFWwindow, ibutton: c_int, iaction: c_int, imodifiers: c_int) callconv(.c) void {
    const window: *Window = @ptrCast(@alignCast(c.glfwGetWindowUserPointer(glfw_window)));
    const button: glfw.MouseButton = @enumFromInt(ibutton);
    const action: glfw.Action = @enumFromInt(iaction);
    const modifiers: glfw.Modifiers = @bitCast(imodifiers);

    window.queue.putOneUncancelable(window.io, .{ .mouse_button = .{
        .action = action,
        .button = button,
        .mods = modifiers,
    } }) catch |e| {
        logError("Failed to write mouse press/release", e, @errorReturnTrace());
    };
}

fn scrollCallbackGlfw(glfw_window: ?*c.GLFWwindow, _: f64, y: f64) callconv(.c) void {
    const window: *Window = @ptrCast(@alignCast(c.glfwGetWindowUserPointer(glfw_window)));
    window.queue.putOneUncancelable(window.io, .{
        .scroll = @floatCast(y),
    }) catch |e| {
        logError("Failed to write scroll", e, @errorReturnTrace());
    };
}

test {
    std.testing.refAllDecls(@This());
}
