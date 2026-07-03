const std = @import("std");
const zl = @import("zl");
const render = @import("render");
const math = @import("math");
const window = @import("window");
const Window = window.Window;
const Storage = @import("Storage.zig");
const ui = zl.ui;
const Tree = ui.Tree;
const gl = render.gl;

const Rect = math.Vec4;
const IxStr = zl.AlphabetIndex("ABCDEFGHIJKLMNOPQRSTUVWXYZ");

pub const std_options: std.Options = .{ .log_level = .info };

var state: zl.State = .{
    .mode = .normal,
    .screen = undefined,
    .current_input = std.mem.zeroes(Rect(f32)),
};

var cfg: zl.Config = .{
    .pad = 2,
    .grid_item = .init(.{ 50.0, 20.0 }),
    .modal_dim = .init(.{ 50.0, 20.0 }),
    .curs_velocity = .init(.{ 6.0, 4.0 }),
    .font_size = .int(16),
};

pub fn main(init: std.process.Init) !void {
    var win: Window = undefined;
    try win.initPinned(init.io, "zl sheets", 600, 480);
    defer win.deinit();
    try gl.load(win.glLoader());

    // const ttf: [:0]const u8 = @embedFile("./res/Hack-Regular.ttf");
    const ttf: [:0]const u8 = @embedFile("./res/JetBrainsMonoNLNerdFont-SemiBold.ttf");
    var ui_state: ui.Ui = .init(try .init(ttf, init.gpa, .{}));
    defer ui_state.deinit(init.gpa);
    try ui_state.text_renderer.setCurFontSize(init.gpa, cfg.font_size);
    var treeb: Tree.Builder = .{};
    defer treeb.inner.deinit(init.gpa);

    var btn: ui.Button = try .init(
        &ui_state.text,
        init.gpa,
        .{ .spacing = .{
            .left = .initPadding(8),
            .top = .initPadding(4),
            .right = .initPadding(8),
            .bottom = .init(4, 4),
        } },
        .{ .color = 0xFF505050, .corner_radius = 5 },
        "Click",
        .{ .color = 0xFF202020, .corner_radius = 5 },
    );

    var btn1: ui.Button = try .init(
        &ui_state.text,
        init.gpa,
        .{ .spacing = .{
            .left = .initPadding(8),
            .top = .initPadding(4),
            .right = .initPadding(8),
            .bottom = .init(4, 4),
        } },
        .{ .color = 0xFF507050, .corner_radius = 5 },
        "You can press me",
        .{ .color = 0xFF202020, .corner_radius = 0 },
    );

    var input: ui.Input = try .init(
        &ui_state.text,
        init.gpa,
        .{
            .width = .{ .type = .fixed, .px = 220 },
            .height = .{ .type = .fixed, .px = 28 },
            .spacing = .{
                .left = .initPadding(8),
                .top = .initPadding(4),
                .right = .initPadding(8),
                .bottom = .init(4, 4),
            },
            .overflow = .{ .scroll, .visible },
        },
        .{ .color = 0xFF303030, .corner_radius = 5 },
        0xFFE8E8E8,
    );

    var input1: ui.Input = try .init(
        &ui_state.text,
        init.gpa,
        .{
            .width = .{ .type = .fixed, .px = 220 },
            .height = .{ .type = .fixed, .px = 28 },
            .spacing = .{
                .left = .initPadding(8),
                .top = .initPadding(4),
                .right = .initPadding(8),
                .bottom = .init(4, 4),
            },
            .overflow = .{ .scroll, .visible },
        },
        .{ .color = 0xFF303030, .corner_radius = 5 },
        0xFFE8E8E8,
    );

    const button_ix = try treeb.pushAnyComponent(init.gpa, &btn);
    const button1_ix = try treeb.pushAnyComponent(init.gpa, &btn1);
    treeb.inner.slice().items(.next_sibling)[button_ix] = button1_ix;

    const input_ix = try treeb.pushAnyComponent(init.gpa, &input);
    treeb.inner.slice().items(.next_sibling)[button1_ix] = input_ix;

    const input1_ix = try treeb.pushAnyComponent(init.gpa, &input1);
    treeb.inner.slice().items(.next_sibling)[input_ix] = input1_ix;

    var tree = treeb.toSlice();

    const font_data = try ui_state.curFontData();
    try tree.measure(&ui_state.text, font_data);
    try tree.layout(.init(.{ .x0 = 25, .x1 = 25, .y0 = 600, .y1 = 480 }));

    const box_prog = render.programs.box;
    const box_program = try box_prog.make();

    var disp: ui.Tree.Display = .{};
    defer disp.deinit(init.gpa);

    while (!win.closed()) {
        disp.clearRetainingCapacity();
        const width, const height = win.getWindowSize();

        const cur_focused_text_ix: ?ui.TextIx = b: {
            if (ui_state.hovered_node == input_ix) break :b input.input_text_ix;
            if (ui_state.hovered_node == input1_ix) break :b input1.input_text_ix;
            break :b null;
        };

        const queue_len = @divExact(win.queue.type_erased.len, @sizeOf(Window.Event));
        var mouse_button: ?Window.Event.Mouse = null;
        if (queue_len > 0) {
            for (win.queue_buf[0..queue_len]) |ev| {
                switch (ev) {
                    // TODO: handle repeat key presses with a 350ms delay, on a 40ms repeat
                    .key => |k| {
                        std.debug.print("text_ix: {any}\n", .{ cur_focused_text_ix });
                        const text_ix = cur_focused_text_ix orelse continue;
                        if (keyToAscii(k)) |c| {
                            std.debug.print("key: {} {}\n", .{ c, k.action });
                            ui_state.text.appendBounded(text_ix, c) catch {
                                const r = ui_state.text.regions.items[text_ix.inner];
                                try ui_state.text.resizeMutRegion(init.gpa, text_ix, 2 * r.cap);
                                ui_state.text.appendBounded(text_ix, c) catch unreachable;
                            };
                        }
                        if (k.key == .backspace and k.action == .press) {
                            ui_state.text.regions.items[text_ix.inner].len -|= 1;
                            std.debug.print("backspace\n", .{});
                        }
                        // std.debug.print("key: {any}\n", .{k});
                    },
                    .mouse_button => |mb| {
                        mouse_button = mb;
                        // std.debug.print("mouse_button: {any}\n", .{mb});
                    },
                    .mouse_move => |mm| {
                        ui_state.mouse_pos = mm;
                        // std.debug.print("mouse_move: {any}\n", .{mm.data});
                    },
                    .scroll => |s| {
                        _ = s;
                        // std.debug.print("scroll: {any}\n", .{s});
                    },
                }
            }
            win.queue.type_erased.len = 0;
        }

        ui_state.updateHoveredNodeFromTree(tree);
        if (mouse_button) |mb| ui_state.handleMouseButton(mb);
        if (ui_state.takeClickedNode()) |node_ix| {
            if (node_ix == button_ix) {
                std.debug.print("button pressed\n", .{});
            } else if (node_ix == button1_ix) {
                std.debug.print("other button pressed\n", .{});
            }
        }

        try tree.measure(&ui_state.text, font_data);
        try tree.layout(.init(.{
            .x0 = 25,
            .x1 = 25,
            .y0 = @floatFromInt(width),
            .y1 = @floatFromInt(height),
        }));
        try tree.buildDisplay(
            init.gpa,
            &ui_state.text,
            &ui_state.text_renderer,
            ui_state.box_tex,
            ui_state.hovered_node,
            &disp,
        );

        const rs = box_program.makeRenderSourceImm(disp.vertices.items[0..disp.vertices.items.len]);
        gl.glEnable(gl.GL_BLEND);
        gl.glBlendFunc(gl.GL_SRC_ALPHA, gl.GL_ONE_MINUS_SRC_ALPHA);
        gl.glClearColor(0.2, 0.2, 0.2, 1);
        gl.glClear(gl.GL_COLOR_BUFFER_BIT);
        gl.glViewport(0, 0, width, height);

        const pixel_to_ndc_affine: math.Mat3x3 = .init(.{
            2 / @as(f32, @floatFromInt(width)), 0,                                    -1,
            0,                                  -2 / @as(f32, @floatFromInt(height)), 1,
            0,                                  0,                                    1,
        });

        for (disp.draw_cmds.items) |cmd| {
            gl.glEnable(gl.GL_SCISSOR_TEST);

            const clip = cmd.clip;
            const x = clip.get(.x, 0);
            const y = clip.get(.x, 1);
            const w = clip.sideLen(0);
            const h = clip.sideLen(1);

            gl.glScissor(
                @intFromFloat(x),
                height - @as(c_int, @intFromFloat(y + h)),
                @intFromFloat(w),
                @intFromFloat(h),
            );

            try box_program.render(.{
                .pix_to_ndc_affine = pixel_to_ndc_affine,
                .tex = .initScalar(cmd.texture_id),
                .total_size = cmd.total_size,
                .corner_radius = .initScalar(cmd.corner_radius),
                .depth = .initScalar(0),
            }, rs, .{
                .draw_subset = .{ cmd.vertex_start, cmd.vertex_count },
            });

            gl.glDisable(gl.GL_SCISSOR_TEST);
        }
        win.swapBuffers();
    }
}

fn keyToAscii(key_event: Window.Event.Key) ?u8 {
    if (key_event.action != .press and key_event.action != .repeat) return null;
    const shift = key_event.mods.shift == 1;
    return switch (key_event.key) {
        .space => ' ',
        .a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l, .m, .n, .o, .p, .q, .r, .s, .t, .u, .v, .w, .x, .y, .z => b: {
            const uc: u8 = @intCast(@as(c_int, @intFromEnum(key_event.key)));
            break :b if (shift) uc else uc + 32;
        },
        .zero => if (shift) ')' else '0',
        .one => if (shift) '!' else '1',
        .two => if (shift) '@' else '2',
        .three => if (shift) '#' else '3',
        .four => if (shift) '$' else '4',
        .five => if (shift) '%' else '5',
        .six => if (shift) '^' else '6',
        .seven => if (shift) '&' else '7',
        .eight => if (shift) '*' else '8',
        .nine => if (shift) '(' else '9',
        .minus => if (shift) '_' else '-',
        .equal => if (shift) '+' else '=',
        .comma => if (shift) '<' else ',',
        .period => if (shift) '>' else '.',
        .slash => if (shift) '?' else '/',
        .semicolon => if (shift) ':' else ';',
        .apostrophe => if (shift) '"' else '\'',
        .left_bracket => if (shift) '{' else '[',
        .right_bracket => if (shift) '}' else ']',
        .backslash => if (shift) '|' else '\\',
        .grave => if (shift) '~' else '`',
        else => null,
    };
}

// pub fn main1(init: std.process.Init) !void {
//     std.log.info("\n", .{});
//
//     const Dir = enum { up, down, left, right };
//     const GridRect = grid.Render;
//
//     var grid_state: GridRect = .{
//         .position = @"0"(GridRect.Pos),
//         .grid_item = cfg.grid_item,
//         .window = @"0"(Rect(f32)),
//     };
//
//     // "big" chunks of memory
//     const page_alc = std.heap.page_allocator;
//
//     // General purpose arena.
//     var arena = std.heap.ArenaAllocator.init(page_alc);
//     defer _ = arena.reset(.free_all);
//
//     // user input arena.
//     var input: std.ArrayList(u8) = try .initCapacity(init.gpa, 50);
//
//     var storage: Storage = .{
//         .store = .{
//             .cells = try .initCapacity(init.gpa, 1),
//             .text =  try .initCapacity(init.gpa, 50),
//             .reals =  try .initCapacity(init.gpa, 50),
//             .indices =  try .initCapacity(init.gpa, 50),
//             .integers =  try .initCapacity(init.gpa, 50),
//         },
//         .boundary = .{
//             .top_left = @"0"(Coord(isize)),
//             .bottom_right = @"0"(Coord(isize)),
//         },
//         .regions = try .initCapacity(init.gpa, 50),
//     };
//     // rl.SetConfigFlags(rl.FLAG_WINDOW_RESIZABLE | rl.FLAG_WINDOW_MAXIMIZED);
//     rl.InitWindow(800, 600, "ZL Sheets");
//     rl.SetTargetFPS(30);
//     rl.SetExitKey(Key.end.literally());
//
//     var dt: f32 = 0;
//     var current_cell: ?Storage.Field.Value = null;
//     while (!rl.WindowShouldClose()) {
//         state.screen = .{
//             .x = @floatFromInt(rl.GetScreenWidth()),
//             .y = @floatFromInt(rl.GetScreenHeight()),
//         };
//
//         grid_state.window = .{
//             .x = 5,
//             .y = 5,
//             .width = state.screen.x - 5 - 4,
//             .height = state.screen.y - cfg.grid_item.y - 5 - 4,
//         };
//
//         const cur = grid_state.currentCell();
//         const cursor_ix = grid_state.currentCursorIndex();
//         const grid_ix = Coord(isize).binop(.add, cursor_ix, grid_state.position.root);
//         current_cell = storage.getValueAt(grid_ix);
//
//         if (state.mode.shouldTransition()) |mode| {
//             state.mode = mode;
//             input.items.len = 0;
//         } else switch (state.mode) {
//             .normal => {
//                 const grid_move = Key.CaptureGroup(Dir, .{
//                     .unique_keys = &[_]Key{ .k, .j, .h, .l },
//                     .modifier = .null,
//                 }).getFrameKeys();
//
//                 var ac: Coord(f32) = .{ .x = 0, .y = 0 };
//
//                 if (grid_move.isKeySet(.up)) ac.y -= cfg.curs_velocity.y;
//                 if (grid_move.isKeySet(.down)) ac.y += cfg.curs_velocity.y;
//                 if (grid_move.isKeySet(.left)) ac.x -= cfg.curs_velocity.x;
//                 if (grid_move.isKeySet(.right)) ac.x += cfg.curs_velocity.x;
//
//                 ac.ibinop(.mul, Coord(f32).shear(60 * rl.GetFrameTime()));
//
//                 grid_state.moveCursor(ac, cfg.pad);
//             },
//             .insert, .find => {
//                 var key = rl.GetCharPressed();
//                 while (key > 0) {
//                     if (key >= 32 and key <= 125) try input.append(init.gpa, @intCast(key));
//                     key = rl.GetCharPressed();
//                 }
//                 if (input.items.len > 0) {
//                     const break_insert = Key.CaptureGroup(Dir, .{
//                         .unique_keys = &[_]Key{ .enter, .tab },
//                         .modifier = .left_shift,
//                     }).getFrameKeys();
//
//                     if (break_insert.inner > 0) {
//                         _ = try storage.storeValueAt(init.gpa, grid_ix, input.items);
//
//                         var thr = std.mem.zeroes(Coord(isize));
//                         if (break_insert.isKeySet(.up)) thr.y += 1;
//                         if (break_insert.isKeySet(.down)) thr.y -= 1;
//                         if (break_insert.isKeySet(.left)) thr.x += 1;
//                         if (break_insert.isKeySet(.right)) thr.x -= 1;
//
//                         grid_state.position.offset = Coord(f32)
//                             .binopChain(.add, thr, cursor_ix)
//                             .then(.mul, cfg.grid_item)
//                             .finally(.add, grid_state.window);
//
//                         state.mode = .normal;
//                     } else if (rl.IsKeyDown(Key.backspace.literally())) {
//                         if (dt >= 0.08) {
//                             input.items.len = input.items.len - 1;
//                             dt = 0;
//                         }
//                         dt += rl.GetFrameTime();
//                     } else if (rl.IsKeyPressed(Key.backspace.literally())) {
//                         input.items.len = input.items.len - 1;
//                         dt = 0;
//                     }
//                 }
//             },
//         }
//
//         std.log.debug("{}", .{storage.store});
//
//         rl.BeginDrawing();
//         rl.ClearBackground(rl.WHITE);
//         rl.GuiDrawRectangle(grid_state.window.as(), 1, rl.BLACK, rl.WHITE);
//         // _ = rl.GuiStatusBar(.{ .x = 0, .y = 0, .width = state.screen.x, .height = 20 }, "Hello");
//         var it = grid_state.iter();
//         while (it.next()) |grid_cell| {
//             const ix = grid_cell.ix;
//             const rect = grid_cell.rect;
//
//             const rc = Coord(isize)
//                 .binopChain(.add, ix, grid_state.position.root)
//                 .finally(.sub, Coord(isize).shear(1));
//
//             if (ix.x == 0 or ix.y == 0) {
//                 if (ix.x == 0 and ix.y == 0) {
//                     rl.GuiDrawRectangle(
//                         .{
//                             .x = grid_state.window.x,
//                             .y = grid_state.window.y,
//                             .width = cfg.grid_item.x,
//                             .height = grid_state.window.height,
//                         },
//                         1,
//                         rl.BLACK,
//                         rl.Fade(rl.SKYBLUE, 0.2),
//                     );
//                     rl.GuiDrawRectangle(
//                         .{
//                             .x = grid_state.window.x,
//                             .y = grid_state.window.y,
//                             .width = grid_state.window.width,
//                             .height = cfg.grid_item.y,
//                         },
//                         1,
//                         rl.BLACK,
//                         rl.Fade(rl.SKYBLUE, 0.2),
//                     );
//                     // const cur_col = IxStr.convert(if (grid_ix.x < 0) 0 else @as(usize, @intCast(grid_ix.x)));
//                     // rl.GuiDrawText(rl.TextFormat("%.*s%d", cur_col.len, cur_col.buf[0..cur_col.len].ptr, grid_ix.y), rect.as(), rl.TEXT_ALIGN_CENTER, rl.BLACK);
//                 }
//
//                 // const col = IxStr.convert(if (rc.x < 0) 0 else @as(usize, @intCast(rc.x)));
//                 // if (ix.x > 0) rl.GuiDrawText(rl.TextFormat("%.*s", col.len, col.buf[0..col.len].ptr), rect.as(), rl.TEXT_ALIGN_CENTER, rl.BLACK);
//                 // if (ix.y > 0) rl.GuiDrawText(rl.TextFormat("%d", rc.y), rect.as(), rl.TEXT_ALIGN_CENTER, rl.BLACK);
//
//                 if (ix.x == 0) {
//                     rl.DrawLineEx(.{ .x = grid_state.window.x, .y = rect.y + rect.height }, .{
//                         .x = grid_state.window.x + grid_state.window.width,
//                         .y = rect.y + rect.height,
//                     }, 1, rl.BLACK);
//                 }
//
//                 if (ix.y == 0) {
//                     rl.DrawLineEx(.{ .x = rect.x + rect.width, .y = grid_state.window.y }, .{
//                         .x = rect.x + rect.width,
//                         .y = grid_state.window.y + grid_state.window.height,
//                     }, 1, rl.BLACK);
//                 }
//             } else if (storage.hasData()) {
//                 if (storage.getValueAt(rc)) |v| {
//                     if (!Coord(isize).equ(ix, Coord(isize).binop(
//                         .add,
//                         cursor_ix,
//                         Coord(isize).shear(1),
//                     )) or state.mode != .insert) {
//                         // rl.GuiDrawText(storage.guiTextFormat(v), rect.as(), rl.TEXT_ALIGN_CENTER, rl.BLACK);
//                     }
//                     rl.DrawRectangleRec(
//                         .{ .x = rect.x + 0.5, .y = rect.y + 0.5, .width = 1, .height = 10 },
//                         // 2,
//                         Storage.Field.pallette[@intFromEnum(v)],
//                     );
//                 }
//             }
//         }
//
//         const Rt = @typeInfo(@TypeOf(rl.GuiDrawRectangle)).@"fn".params[0].type.?;
//         const mode_lbl: Rt = .{
//             .x = grid_state.window.x,
//             .y = grid_state.window.y + grid_state.window.height - 1,
//             .width = cfg.grid_item.x,
//             .height = cfg.grid_item.y,
//         };
//         const input_bar: Rt = .{
//             .x = grid_state.window.x + cfg.grid_item.x - 1,
//             .y = grid_state.window.y + grid_state.window.height - 1,
//             .width = grid_state.window.width - cfg.grid_item.x + 1,
//             .height = cfg.grid_item.y,
//         };
//         rl.GuiDrawRectangle(mode_lbl, 1, rl.BLACK, app.Mode.pallette[@intFromEnum(state.mode)]);
//
//         // _ = rl.GuiDrawText(@constCast(@ptrCast(@tagName(state.mode))), mode_lbl, 1, rl.BLACK);
//         rl.GuiDrawRectangle(input_bar, 1, rl.BLACK, rl.WHITE);
//
//         switch (state.mode) {
//             .normal => {
//                 rl.DrawRectangleLinesEx(.{
//                     .x = cur.x,
//                     .y = cur.y,
//                     .width = cur.width - 0.5,
//                     .height = cur.height - 0.5,
//                 }, 2, rl.GREEN);
//
//                 if (current_cell) |c| {
//                     _ = c;
//                     // rl.GuiDrawText(storage.guiTextFormat(c), input_bar, 1, rl.BLACK);
//                 }
//             },
//             .insert => {
//                 rl.DrawRectangleLinesEx(.{
//                     .x = cur.x,
//                     .y = cur.y,
//                     .width = cur.width - 0.5,
//                     .height = cur.height - 0.5,
//                 }, 2, rl.GREEN);
//
//                 // try input.append();
//                 if (input.items.len > 0) {
//                     const s = rl.TextFormat("%.*s", input.items.len, input.items.ptr);
//                     _ = s;
//                     // rl.GuiDrawText(s, cur.as(), 1, rl.BLACK);
//                     // rl.GuiDrawText(s, input_bar, 1, rl.BLACK);
//                 }
//             },
//             .find => {
//                 // const modal_topleft = {
//                 //     .x = gr.window.top_left.x + ((grid_dims.x - modal_dim.x) / 2),
//                 //     .y = gr.window.top_left.y + ((grid_dims.y - modal_dim.y) / 2),
//                 // };
//                 // .width = modal_dim.x,
//                 // .height = modal_dim.y,
//             },
//         }
//         rl.EndDrawing();
//     }
// }
