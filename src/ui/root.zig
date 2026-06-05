const std = @import("std");
const widget = @import("widget.zig");
pub const NodeIx = u32;
pub const TextIx = u32;

pub const Ui = struct {
    tree: widget.Tree = .{},
    text: TextStore = .{},

    pub fn deinit(self: *Ui, alloc: std.mem.Allocator) void {
        self.text.deinit(alloc);
        self.tree.deinit(alloc);
    }
};

pub const TextStore = struct {
    spans: std.ArrayList(Slice) = .empty,
    buffer: std.ArrayList(u8) = .empty,

    pub const Slice = struct {
        offs: u32,
        len: u32,
    };

    pub fn intern(self: *TextStore, text: []const u8, alloc: std.mem.Allocator) !TextIx {
        const s: Slice = if (std.mem.indexOf(u8, self.buffer.items, text)) |start_ix| .{
            .offs = @intCast(start_ix),
            .len = @intCast(text.len),
        } else b: {
            const start_ix = self.buffer.items.len;
            try self.buffer.appendSlice(alloc, text);
            break :b .{
                .offs = @intCast(start_ix),
                .len = @intCast(text.len),
            };
        };
        const out_ix = self.spans.items.len;
        try self.spans.append(alloc, s);
        return @intCast(out_ix);
    }

    pub fn retreive(self: *const TextStore, ix: TextIx) ?[]const u8 {
        const s = self.spans.items[ix];
        return self.buffer.items[@intCast(s.offs)..@intCast(s.offs + s.len)];
    }

    pub fn deinit(self: *TextStore, alloc: std.mem.Allocator) void {
        self.spans.deinit(alloc);
        self.buffer.deinit(alloc);
    }
};

test {
    std.testing.refAllDecls(@This());
}
