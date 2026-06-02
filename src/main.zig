const std = @import("std");
const zl = @import("zl");
const render = @import("render");
const math = @import("math");
const window = @import("window");
const Window = window.Window;
const Storage = @import("Storage.zig");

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
    .grid_item = .{ .x = 50.0, .y = 20.0 },
    .modal_dim = .{ .x = 50.0, .y = 20.0 },
    .curs_velocity = .{ .x = 6.0, .y = 4.0 },
    .font_size = 32,
};

pub fn main(init: std.process.Init) !void {
    const ttf_font: [:0]const u8 = @embedFile("res/Hack-Regular.ttf");
    // const bitmap = try init.gpa.alloc(u8, 1 << 20);
    // defer init.gpa.free(bitmap);
    // const cdata = try init.gpa.alloc(stbtt.stbtt_bakedchar, 96);
    // defer init.gpa.free(cdata);

    var text_renderer: render.Text = try .init(ttf_font, init.gpa, .{});
    defer text_renderer.deinit(init.gpa);
    try text_renderer.setCurFontSize(init.gpa, .int(32));


    var win: Window = undefined;
    try win.initPinned(init.io, "zl sheets", 600, 480);
    defer win.deinit();

    try gl.load(win.glLoader());
    gl.glEnable(gl.GL_BLEND);
    gl.glBlendFunc(gl.GL_SRC_ALPHA, gl.GL_ONE_MINUS_SRC_ALPHA);

    const p = render.programs.text_renderer;
    const text_prog = try p.make();

    const text = "Hello";
    var text_info = try text_renderer.renderText(init.gpa, text, .{0, 0});
    defer text_info.deinit(init.gpa);
    const rs = text_prog.makeRenderSourceImm(text_info.vertices);
    for (text_info.vertices) |v| {
        std.debug.print("vertex pos: {any}, uv: {any}\n", .{v.vPos.data, v.vUv.data});
    }

    var window_bounds: math.Cube2 = .@"0";
    while (!win.closed()) {
        defer win.swapBuffers();

        const width, const height = win.getWindowSize();
        gl.glViewport(0, 0, @intCast(width), @intCast(height));
        gl.glScissor(0, 0, @intCast(width), @intCast(height));
        window_bounds.set(.y, &.init(.{ @floatFromInt(width), @floatFromInt(height) }));

        gl.glClearColor(0.1, 0.1, 0.1, 0);
        gl.glClear(gl.GL_COLOR_BUFFER_BIT);

        const transform = math.vertexToGLCoordsAffine(.init(.{width, height}));
        try text_prog.render(
            .{
                .depth = .init(.{0}),
                .input_df = .init(.{text_renderer.cur_texture.?}),
                .multiplier = .init(.{100}),
                .color = .init(.{ 1.0, 1.0, 1.0 }),
                .transform = transform,
            },
            rs,
            .{ .mode = .triangles },
        );
    }
}

pub fn main1(init: std.process.Init) !void {
    var win: Window = undefined;
    try win.initPinned(init.io, "zl sheets", 600, 480);
    defer win.deinit();

    try gl.load(win.glLoader());
    gl.glEnable(gl.GL_BLEND);
    gl.glBlendFunc(gl.GL_SRC_ALPHA, gl.GL_ONE_MINUS_SRC_ALPHA);

    const prog = render.programs.box_renderer;
    const compiled = try prog.make();

    const box: math.Cube2 = .init(.{
        .x0 = 50,
        .x1 = 50,
        .y0 = 100,
        .y1 = 100,
    });

    var buf: std.ArrayList(prog.Inputs()) = try .initCapacity(init.gpa, 6);
    defer buf.deinit(init.gpa);

    var verts_it = box.iterateRenderVertices();
    while (verts_it.next()) |v| {
        std.debug.print("vertex pos: {any}, uv: {any}\n", .{v.pos.data, v.uv.data});
        try buf.append(init.gpa, .{
            .vPos = v.pos,
            .vUv = v.uv,
        });
    }
    const rs = compiled.makeRenderSourceImm(buf.items);

    const color: math.Vec3 = .init(.{ 1.0, 1.0, 1.0 });
    // const tick: f32 = 16.7;
    var prev_ts: isize = @truncate(std.Io.Clock.real.now(init.io).toNanoseconds());
    var window_bounds: math.Cube2 = .@"0";
    while (!win.closed()) {
        defer win.swapBuffers();

        const ts: isize = @truncate(std.Io.Clock.real.now(init.io).toNanoseconds());
        // const dt: f32 = @floatFromInt((ts - prev_ts));
        prev_ts = ts;
        const width, const height = win.getWindowSize();
        const ww, const wh = b:{
            var wwi, var whe = @as([2]c_int, .{0,0});
            window.glfw.glfwGetWindowSize(win.inner, &wwi, &whe);
            break :b @as([2]f32, .{@floatFromInt(wwi), @floatFromInt(whe)});
        };

        window_bounds.set(.y, &.init(.{ @floatFromInt(width), @floatFromInt(height) }));
        std.debug.print("framebuffer: {any}, win: {},{}\n", .{window_bounds.inner.data, ww, wh});

        gl.glViewport(0, 0, @intCast(width), @intCast(height));
        gl.glScissor(0, 0, @intCast(width), @intCast(height));

        gl.glClearColor(0.2, 0.2, 0.2, 0);
        gl.glClear(gl.GL_COLOR_BUFFER_BIT);

        const transform = math.vertexToGLCoordsAffine(.init(.{width, height}));
        std.debug.print("transform: {any}\n", .{transform.data});

        try compiled.render(
            .{
                .color = color,
                .depth = .@"0",
                .total_size = .init(.{ 200, 200 }),
                .corner_radius = .init(.{5}),
                .transform = transform,
            },
            rs,
            .{ .mode = .triangles },
        );

        // _ = dt / tick;
        // color.sub(&.splat(dt / (tick * 1000000000)));
    }
}

pub fn main2(init: std.process.Init) !void {
    var win: Window = undefined;
    try win.initPinned(init.io, "zl sheets", 600, 480);
    defer win.deinit();

    try gl.load(win.glLoader());

    const prog = render.programs.tris_no_uniforms_solid_color;
    const compiled = try prog.make();

    const rs = compiled.makeRenderSourceImm(&.{
        .{ .aPos = .init(.{ 0.0, 0.5, 0.0 }) },
        .{ .aPos = .init(.{ -0.5, -0.5, 0.0 }) },
        .{ .aPos = .init(.{ 0.5, -0.5, 0.0 }) },
    });


    var color: math.Vec3 = .init(.{ 1.0, 0, 1.0 });
    const tick: f32 = 16.7;
    var prev_ts: isize = @truncate(std.Io.Clock.real.now(init.io).toNanoseconds());
    while (!win.closed()) {
        const ts: isize = @truncate(std.Io.Clock.real.now(init.io).toNanoseconds());
        const dt: f32 = @floatFromInt((ts - prev_ts));
        prev_ts = ts;
        const width, const height = win.getWindowSize();

        gl.glViewport(0, 0, @intCast(width), @intCast(height));
        gl.glScissor(0, 0, @intCast(width), @intCast(height));

        gl.glClearColor(1.0, 1.0, 0, 0);
        gl.glClear(gl.GL_COLOR_BUFFER_BIT);

        try compiled.render(
            .{ .color = color },
            rs,
            .{ .mode = .triangles },
        );
        _ = dt / tick;
        color.sub(&.splat(dt / (tick * 1000000000)));

        win.swapBuffers();
    }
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
