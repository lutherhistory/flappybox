const rl = @import("raylib.zig");
const rm = @import("raymath.zig");

const WIDTH = 800;
const HEIGHT = 600;

const FlappyBox = struct {
    rec: rl.Rectangle,
    rot: f32 = 0.0,
    vel: rl.Vector2 = .{ .x = 0.0, .y = 0.0 },
    color: rl.Color,

    pub fn draw(self: FlappyBox) void {
        rl.DrawRectanglePro(self.rec, .{ .x = self.rec.width / 2.0, .y = self.rec.height / 2.0 }, self.rot, self.color);
    }

    pub fn update(self: *FlappyBox, dt: f32, opp: FlappyBox) void {
        if (self.rec.x < self.rec.width / 2.0 or self.rec.x > WIDTH - self.rec.width / 2.0 or rl.CheckCollisionRecs(self.rec, opp.rec)) {
            self.vel.x *= -1;
        }

        if (self.rec.y < self.rec.width / 2.0 or self.rec.y > HEIGHT - self.rec.height / 2.0 or rl.CheckCollisionRecs(self.rec, opp.rec)) {
            self.vel.y *= -1;
        }

        self.rec.x = rm.Clamp(self.rec.x + self.vel.x * dt, 0, WIDTH);
        self.rec.y = rm.Clamp(self.rec.y + self.vel.y * dt, 0, HEIGHT);
    }
};

fn born(color: rl.Color) FlappyBox {
    return .{
        .color = color,
        .rec = .{
            .x = rm.Clamp(
                @floatFromInt(rl.GetRandomValue(0, WIDTH)),
                70.0,
                @as(f32, WIDTH),
            ),
            .y = rm.Clamp(
                @floatFromInt(rl.GetRandomValue(0, HEIGHT)),
                70.0,
                @as(f32, HEIGHT),
            ),
            .width = 70.0,
            .height = 70.0,
        },
        .vel = .{
            .x = @as(f32, @floatFromInt(rl.GetRandomValue(-1, 1))) * 300.0,
            .y = @as(f32, @floatFromInt(rl.GetRandomValue(-1, 1))) * 300.0
        }
    };
}

pub fn main() void {
    rl.InitWindow(WIDTH, HEIGHT, "Flappy Box");
    defer rl.CloseWindow();

    var box1 = born(rl.RED);
    var box2 = born(rl.BLUE);

    rl.SetTargetFPS(60);

    while (!rl.WindowShouldClose()) {
        const dt = rl.GetFrameTime();
        box1.update(dt, box2);
        box2.update(dt, box1);

        rl.BeginDrawing();
        defer rl.EndDrawing();

        rl.ClearBackground(rl.RAYWHITE);
        box1.draw();
        box2.draw();
    }
}
