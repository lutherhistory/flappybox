const rl = @import("raylib.zig");
const rm = @import("raymath.zig");

const WIDTH = 800;
const HEIGHT = 600;

pub fn main() void {
    rl.InitWindow(WIDTH, HEIGHT, "Flappy Box");
    defer rl.CloseWindow();

    const speed = 100.0;
    var box = rl.Rectangle{ .x = WIDTH / 2.0, .y = HEIGHT / 2.0, .width = 50, .height = 50 };

    var vel = rl.Vector2{ .x = speed * @as(f32, @floatFromInt(rl.GetRandomValue(-1, 1))), .y = speed * @as(f32, @floatFromInt(rl.GetRandomValue(-1, 1))) };

    rl.SetTargetFPS(60);

    while (!rl.WindowShouldClose()) {
        const dt = rl.GetFrameTime();

        if (box.x < box.width / 2.0 or box.x > WIDTH - box.width / 2.0) {
            vel.x *= -1;
        }

        if (box.y < box.height / 2.0 or box.y > HEIGHT - box.height / 2.0) {
            vel.y *= -1;
        }

        box.x = rm.Clamp(box.x + vel.x * dt, 0, WIDTH);
        box.y = rm.Clamp(box.y + vel.y * dt, 0, HEIGHT);

        rl.BeginDrawing();
        defer rl.EndDrawing();

        rl.ClearBackground(rl.RAYWHITE);
        rl.DrawRectanglePro(box, rl.Vector2{ .x = box.width / 2.0, .y = box.height / 2.0 }, 0.0, rl.RED);
    }
}
