const std = @import("std");
const math = @import("math");
const Vec2 = math.Vec2;
const Lattice2 = math.Vector(2, isize);

position: struct {
    root: Lattice2,
    offset: Vec2,
},
window: Vec2,
grid_item: Vec2,

const CellPosition = @This();

pub fn max(self: *const CellPosition) Lattice2 {
    return .init(.{
        @intFromFloat(@divFloor(self.window.width, self.grid_item.x)),
        @intFromFloat(@divFloor(self.window.height, self.grid_item.y)),
    });
}

pub fn asCursorIndex(grid_item: Vec2, position: Vec2) Lattice2 {
    var lattice: Vec2 = grid_item.pmul(.splat(1.5));
    lattice.add(position);
    lattice.div(grid_item);
    var ret: Lattice2 = undefined;
    lattice.reprCast(isize, &ret);
    ret.add(.splat(1));
    return ret;
}

pub fn currentCursorIndex(self: *const CellPosition) Lattice2 {
    return asCursorIndex(self.grid_item, self.position.offset);
}

pub fn currentCell(self: *const CellPosition) math.Vec4 {
    const lattice = b:{
        var l: Vec2 = .splat(1.5);
        l.pmul(self.grid_item);
        l.add(self.position.offset);
        break :b l;
    };

    return .init(.{
        self.window[0] + self.grid_item[0] * std.math.floor(lattice[0] / self.grid_item[0]),
        self.window[1] + self.grid_item[1] * std.math.floor(lattice[1] / self.grid_item[1]),
        self.grid_item[0],
        self.grid_item[1],
    });
}

pub fn moveCursor(self: *CellPosition, offset: Vec2, pad: f32) void {
    std.log.debug("offset {}", .{offset});
    const imax = self.max();
    if (offset == Vec2.@"0") return;

    self.position.offset.add(offset);

    const cur_gi = self.currentCursorIndex();
    if (cur_gi[0] < 0) {
        self.position.offset[0] = 0;
        self.position.root[0] = (self.position.root[0] - 1) * @intFromBool(self.position.root[0] > 1);
    }
    if (cur_gi[1] < 0) {
        self.position.offset[1] = 0;
        self.position.root[1] = (self.position.root[1] - 1) * @intFromBool(self.position.root[1] > 1);
    }
    if (cur_gi[0] >= imax[0] - 1) {
        self.position.offset[0] = @as(f32, @floatFromInt(imax[0] - 2)) * self.grid_item[0] - pad;
        self.position.root[0] += 1;
    }
    if (cur_gi[1] >= imax[1] - 1) {
        self.position.offset[1] = @as(f32, @floatFromInt(imax[1] - 2)) * self.grid_item[1] - pad;
        self.position.root[1] += 1;
    }
}

pub fn iter(self: CellPosition) IterVisible {
    const gmax = self.max();
    return .{
        .view = self,
        .cur = 0,
        .width = gmax.x,
        .total = gmax.x * gmax.y,
    };
}

const IterVisible = struct {
    view: CellPosition,
    cur: isize,
    width: isize,
    total: isize,

    pub fn next(self: *@This()) ?struct {
        ix: Lattice2,
        rect: math.Vec4,
    } {
        if (self.cur == self.total) return null;
        defer self.cur += 1;
        var grid_ix: Vec2 = .init(.{
            @mod(self.cur, self.width),
            @divFloor(self.cur, self.width),
        });
        grid_ix.pmul(self.view.grid_item);
        grid_ix.add(self.view.window);

        var ix: Lattice2 = .@"0";
        grid_ix.reprCast(isize, &ix);

        return .{ .ix = ix, .rect = .init(.{
            grid_ix[0],
            grid_ix[1],
            self.view.grid_item[0],
            self.view.grid_item[1],
        }) };
    }
};
