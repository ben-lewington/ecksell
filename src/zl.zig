const std = @import("std");
const math = @import("math");
pub const window = @import("window");
pub const ui = @import("ui/root.zig");
pub const render = @import("render");
pub const CellPosition = @import("CellPosition.zig");

pub const Mode = enum {
    normal,
    insert,
    find,

    const n = @typeInfo(Mode).@"enum".fields.len;
    pub const mode_transition_keys: [n][n]window.Key = [_][n]window.Key{
        [n].{ .null, .i, .slash },
        [n].{ .escape, .null, .null },
        [n].{ .escape, .null, .null },
    };

    // pub const pallette: [n]rl.Color = [_]rl.Color{ rl.SKYBLUE, rl.PINK, rl.GREEN };
    //
    // pub fn shouldTransition(mode: @This()) ?@This() {
    //     const tr_keys: [3]Key = mode_transition_keys[@intFromEnum(mode)];
    //     for (tr_keys, 0..) |k, i| {
    //         // if (rl.IsKeyPressed(k.literally()) or rl.IsKeyDown(k.literally())) return @enumFromInt(i);
    //     }
    //     return null;
    // }
};

pub const State = struct {
    mode: Mode,
    screen: math.Vec2,
    current_input: math.Vec4,
};

pub const Config = struct {
    pad: f32,
    font_size: math.Fraction,
    grid_item: math.Vec2,
    modal_dim: math.Vec2,
    curs_velocity: math.Vec2,
};

test {
    std.testing.refAllDecls(@This());
    _ = @import("store.zig");
    _ = @import("ui/widget.zig");
}
