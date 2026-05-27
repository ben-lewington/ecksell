const math = @import("math");
const Vec2 = math.Vec2;
const Key = @import("window").Event.Key;

pub const Mode = enum {
    normal,
    insert,
    find,

    const n = @typeInfo(Mode).@"enum".fields.len;
    pub const mode_transition_keys: [n][n]Key = [_][n]Key{
        [_]Key{ .null, .i, .slash },
        [_]Key{ .escape, .null, .null },
        [_]Key{ .escape, .null, .null },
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
    screen: Vec2,
    current_input: math.Vec4,
};

pub const Config = struct {
    pad: f32,
    grid_item: Vec2,
    modal_dim: Vec2,
    curs_velocity: Vec2,
};
