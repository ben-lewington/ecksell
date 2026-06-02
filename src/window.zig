pub const Window = @import("window/Window.zig");
const glfw_wrapper = @import("window/glfw.zig");
pub const glfw = glfw_wrapper.c;

pub const Key = glfw_wrapper.Key;
pub const Action = glfw_wrapper.Action;
pub const MouseButton = glfw_wrapper.MouseButton;
pub const Modifiers = glfw_wrapper.Modifiers;
