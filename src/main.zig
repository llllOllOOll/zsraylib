const raylib = @import("zsraylib");

pub fn main() void {
    const screenWidth = 800;
    const screenHeight = 450;

    raylib.initWindow(screenWidth, screenHeight, "Zig Raylib Window");
    defer raylib.closeWindow();

    raylib.setTargetFPS(60);

    while (!raylib.windowShouldClose()) {
        raylib.beginDrawing();
        raylib.clearBackground(raylib.RAYWHITE);

        raylib.drawText("Hello, Zig Raylib!", 190, 200, 20, raylib.LIGHTGRAY);

        raylib.endDrawing();
    }
}
