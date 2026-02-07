// This is the main module file that exports all Raylib functionality
// with Zig-friendly wrappers for better ergonomics

const std = @import("std");

// Raw C bindings
pub const c = @cImport({
    @cInclude("raylib.h");
    // @cInclude("raymath.h");  // Uncomment if you need math functions
    // @cInclude("rlgl.h");     // Uncomment if you need OpenGL abstraction
});

// ==================== Configuration Flags ====================

pub const setConfigFlags = c.SetConfigFlags;
pub const setExitKey = c.SetExitKey;
pub const FLAG_WINDOW_RESIZABLE = c.FLAG_WINDOW_RESIZABLE;
pub const FLAG_VSYNC_HINT = c.FLAG_VSYNC_HINT;

// ==================== Common Types ====================

pub const Vector2 = c.Vector2;
pub const Vector3 = c.Vector3;
pub const Vector4 = c.Vector4;
pub const Matrix = c.Matrix;
pub const Rectangle = c.Rectangle;
pub const Color = c.Color;
pub const Texture2D = c.Texture2D;
pub const Image = c.Image;
pub const Font = c.Font;
pub const Camera2D = c.Camera2D;
pub const Camera3D = c.Camera3D;
pub const Shader = c.Shader;
pub const Music = c.Music;
pub const Sound = c.Sound;
pub const AudioStream = c.AudioStream;

// ==================== Color Constants ====================

pub const LIGHTGRAY = c.LIGHTGRAY;
pub const GRAY = c.GRAY;
pub const DARKGRAY = c.DARKGRAY;
pub const YELLOW = c.YELLOW;
pub const GOLD = c.GOLD;
pub const ORANGE = c.ORANGE;
pub const PINK = c.PINK;
pub const RED = c.RED;
pub const MAROON = c.MAROON;
pub const GREEN = c.GREEN;
pub const LIME = c.LIME;
pub const DARKGREEN = c.DARKGREEN;
pub const SKYBLUE = c.SKYBLUE;
pub const BLUE = c.BLUE;
pub const DARKBLUE = c.DARKBLUE;
pub const PURPLE = c.PURPLE;
pub const VIOLET = c.VIOLET;
pub const DARKPURPLE = c.DARKPURPLE;
pub const BEIGE = c.BEIGE;
pub const BROWN = c.BROWN;
pub const DARKBROWN = c.DARKBROWN;
pub const WHITE = c.WHITE;
pub const BLACK = c.BLACK;
pub const BLANK = c.BLANK;
pub const MAGENTA = c.MAGENTA;
pub const RAYWHITE = c.RAYWHITE;

// ==================== Core Functions (Window) ====================

pub const initWindow = c.InitWindow;
pub const closeWindow = c.CloseWindow;
pub const windowShouldClose = c.WindowShouldClose;
pub const isWindowReady = c.IsWindowReady;
pub const isWindowFullscreen = c.IsWindowFullscreen;
pub const isWindowHidden = c.IsWindowHidden;
pub const isWindowMinimized = c.IsWindowMinimized;
pub const isWindowMaximized = c.IsWindowMaximized;
pub const isWindowFocused = c.IsWindowFocused;
pub const isWindowResized = c.IsWindowResized;
pub const setWindowTitle = c.SetWindowTitle;
pub const setWindowPosition = c.SetWindowPosition;
pub const setWindowSize = c.SetWindowSize;
pub const getScreenWidth = c.GetScreenWidth;
pub const getScreenHeight = c.GetScreenHeight;

// ==================== Core Functions (Drawing) ====================

pub const beginDrawing = c.BeginDrawing;
pub const endDrawing = c.EndDrawing;

/// Clear background with color
pub fn clearBackground(color: Color) void {
    c.ClearBackground(color);
}

// ==================== Core Functions (Timing) ====================

pub const setTargetFPS = c.SetTargetFPS;
pub const getFrameTime = c.GetFrameTime;
pub const getTime = c.GetTime;
pub const getFPS = c.GetFPS;
pub const drawFPS = c.DrawFPS;

// ==================== Input - Keyboard ====================

// pub const isKeyPressed = c.IsKeyPressed;

pub fn isKeyPressed(key: i32) callconv(.c) bool {
    return c.IsKeyPressed(@intCast(key));
}

pub fn isKeyDown(key: i32) callconv(.c) bool {
    return c.IsKeyDown(@intCast(key));
}
// pub const isKeyDown = c.IsKeyDown;

pub const isKeyReleased = c.IsKeyReleased;
pub const isKeyUp = c.IsKeyUp;
pub const getKeyPressed = c.GetKeyPressed;

// ==================== Input - Mouse ====================

pub const isMouseButtonPressed = c.IsMouseButtonPressed;
pub const isMouseButtonDown = c.IsMouseButtonDown;
pub const isMouseButtonReleased = c.IsMouseButtonReleased;
pub const isMouseButtonUp = c.IsMouseButtonUp;
pub const getMouseX = c.GetMouseX;
pub const getMouseY = c.GetMouseY;
pub const getMousePosition = c.GetMousePosition;
pub const getMouseDelta = c.GetMouseDelta;
pub const setMousePosition = c.SetMousePosition;

/// Get mouse position as f32 Vector2 (Zig-friendly wrapper)
pub fn getMousePositionF() struct { x: f32, y: f32 } {
    const pos = c.GetMousePosition();
    return .{ .x = pos.x, .y = pos.y };
}

// ==================== Shapes Functions (Raw C) ====================

// Keep original C functions with different names for backward compatibility
pub const drawPixelC = c.DrawPixel;
pub const drawLineC = c.DrawLine;
pub const drawCircleC = c.DrawCircle;
pub const drawRectangleC = c.DrawRectangle;

// Also keep the original exports for compatibility
pub const drawPixel = c.DrawPixel;
pub const drawLine = c.DrawLine;
pub const drawLineEx = c.DrawLineEx;
pub const drawCircleV = c.DrawCircleV;
pub const drawRectangleRec = c.DrawRectangleRec;
pub const drawRectangleLines = c.DrawRectangleLines;

// ==================== Shapes Functions (Zig-friendly wrappers) ====================

/// Draw a rectangle with float coordinates (auto-converts to int)
/// This is the recommended function to use for game development with smooth movement
pub fn drawRectangle(x: f32, y: f32, width: f32, height: f32, color: Color) void {
    c.DrawRectangle(
        @intFromFloat(x),
        @intFromFloat(y),
        @intFromFloat(width),
        @intFromFloat(height),
        color,
    );
}

/// Draw a circle with float coordinates (auto-converts to int)
pub fn drawCircle(x: f32, y: f32, radius: f32, color: Color) void {
    c.DrawCircle(
        @intFromFloat(x),
        @intFromFloat(y),
        radius, // radius is already f32 in raylib
        color,
    );
}

/// Draw a pixel with float coordinates
pub fn drawPixelF(x: f32, y: f32, color: Color) void {
    c.DrawPixel(@intFromFloat(x), @intFromFloat(y), color);
}

/// Draw a line with float coordinates
pub fn drawLineF(startX: f32, startY: f32, endX: f32, endY: f32, color: Color) void {
    c.DrawLine(
        @intFromFloat(startX),
        @intFromFloat(startY),
        @intFromFloat(endX),
        @intFromFloat(endY),
        color,
    );
}

/// Draw a rectangle with Vector2-like struct
pub fn drawRectangleV(pos: struct { x: f32, y: f32 }, size: struct { x: f32, y: f32 }, color: Color) void {
    drawRectangle(pos.x, pos.y, size.x, size.y, color);
}

/// Draw a filled rectangle with outline
pub fn drawRectangleLinesEx(x: f32, y: f32, width: f32, height: f32, lineThick: f32, color: Color) void {
    c.DrawRectangleLinesEx(
        .{
            .x = x,
            .y = y,
            .width = width,
            .height = height,
        },
        lineThick,
        color,
    );
}

/// Draw a rectangle with rounded corners
pub fn drawRectangleRounded(x: f32, y: f32, width: f32, height: f32, roundness: f32, segments: i32, color: Color) void {
    c.DrawRectangleRounded(
        .{
            .x = x,
            .y = y,
            .width = width,
            .height = height,
        },
        roundness,
        segments,
        color,
    );
}

// ==================== Text Functions ====================

/// Draw text with float coordinates (auto-converts to int)
pub fn drawText(text: [*:0]const u8, x: f32, y: f32, fontSize: f32, color: Color) void {
    c.DrawText(
        text,
        @intFromFloat(x),
        @intFromFloat(y),
        @intFromFloat(fontSize),
        color,
    );
}

/// Draw text (raw C version for compatibility)
pub const drawTextC = c.DrawText;
pub const drawTextEx = c.DrawTextEx;
pub const measureText = c.MeasureText;
pub const loadFont = c.LoadFont;
pub const unloadFont = c.UnloadFont;

// ==================== Texture Functions ====================

pub const loadTexture = c.LoadTexture;
pub const loadTextureFromImage = c.LoadTextureFromImage;
pub const unloadTexture = c.UnloadTexture;
pub const drawTextureC = c.DrawTexture;
pub const drawTexturePro = c.DrawTexturePro;
pub const drawTextureV = c.DrawTextureV;
pub const drawTextureEx = c.DrawTextureEx;
pub const drawTextureRec = c.DrawTextureRec;

/// Draw texture with float coordinates
pub fn drawTexture(texture: Texture2D, x: f32, y: f32, tint: Color) void {
    c.DrawTexture(texture, @intFromFloat(x), @intFromFloat(y), tint);
}

// ==================== Image Functions ====================

pub const loadImage = c.LoadImage;
pub const unloadImage = c.UnloadImage;
pub const exportImage = c.ExportImage;
pub const imageResize = c.ImageResize;

// ==================== Audio Functions ====================

pub const initAudioDevice = c.InitAudioDevice;
pub const closeAudioDevice = c.CloseAudioDevice;
pub const isAudioDeviceReady = c.IsAudioDeviceReady;
pub const loadSound = c.LoadSound;
pub const unloadSound = c.UnloadSound;
pub const playSound = c.PlaySound;
pub const stopSound = c.StopSound;
pub const loadMusicStream = c.LoadMusicStream;
pub const unloadMusicStream = c.UnloadMusicStream;
pub const playMusicStream = c.PlayMusicStream;
pub const stopMusicStream = c.StopMusicStream;
pub const updateMusicStream = c.UpdateMusicStream;

// ==================== Keyboard Keys ====================

pub const KEY_NULL = c.KEY_NULL;
pub const KEY_APOSTROPHE = c.KEY_APOSTROPHE;
pub const KEY_COMMA = c.KEY_COMMA;
pub const KEY_MINUS = c.KEY_MINUS;
pub const KEY_PERIOD = c.KEY_PERIOD;
pub const KEY_SLASH = c.KEY_SLASH;
pub const KEY_ZERO = c.KEY_ZERO;
pub const KEY_ONE = c.KEY_ONE;
pub const KEY_TWO = c.KEY_TWO;
pub const KEY_THREE = c.KEY_THREE;
pub const KEY_FOUR = c.KEY_FOUR;
pub const KEY_FIVE = c.KEY_FIVE;
pub const KEY_SIX = c.KEY_SIX;
pub const KEY_SEVEN = c.KEY_SEVEN;
pub const KEY_EIGHT = c.KEY_EIGHT;
pub const KEY_NINE = c.KEY_NINE;
pub const KEY_SEMICOLON = c.KEY_SEMICOLON;
pub const KEY_EQUAL = c.KEY_EQUAL;
pub const KEY_A = c.KEY_A;
pub const KEY_B = c.KEY_B;
pub const KEY_C = c.KEY_C;
pub const KEY_D = c.KEY_D;
pub const KEY_E = c.KEY_E;
pub const KEY_F = c.KEY_F;
pub const KEY_G = c.KEY_G;
pub const KEY_H = c.KEY_H;
pub const KEY_I = c.KEY_I;
pub const KEY_J = c.KEY_J;
pub const KEY_K = c.KEY_K;
pub const KEY_L = c.KEY_L;
pub const KEY_M = c.KEY_M;
pub const KEY_N = c.KEY_N;
pub const KEY_O = c.KEY_O;
pub const KEY_P = c.KEY_P;
pub const KEY_Q = c.KEY_Q;
pub const KEY_R = c.KEY_R;
pub const KEY_S = c.KEY_S;
pub const KEY_T = c.KEY_T;
pub const KEY_U = c.KEY_U;
pub const KEY_V = c.KEY_V;
pub const KEY_W = c.KEY_W;
pub const KEY_X = c.KEY_X;
pub const KEY_Y = c.KEY_Y;
pub const KEY_Z = c.KEY_Z;
pub const KEY_SPACE = c.KEY_SPACE;
pub const KEY_ESCAPE = c.KEY_ESCAPE;
pub const KEY_ENTER = c.KEY_ENTER;
pub const KEY_TAB = c.KEY_TAB;
pub const KEY_BACKSPACE = c.KEY_BACKSPACE;
pub const KEY_INSERT = c.KEY_INSERT;
pub const KEY_DELETE = c.KEY_DELETE;
pub const KEY_RIGHT = c.KEY_RIGHT;
pub const KEY_LEFT = c.KEY_LEFT;
pub const KEY_DOWN = c.KEY_DOWN;
pub const KEY_UP = c.KEY_UP;
pub const KEY_PAGE_UP = c.KEY_PAGE_UP;
pub const KEY_PAGE_DOWN = c.KEY_PAGE_DOWN;
pub const KEY_HOME = c.KEY_HOME;
pub const KEY_END = c.KEY_END;
pub const KEY_F1 = c.KEY_F1;
pub const KEY_F2 = c.KEY_F2;
pub const KEY_F3 = c.KEY_F3;
pub const KEY_F4 = c.KEY_F4;
pub const KEY_F5 = c.KEY_F5;
pub const KEY_F6 = c.KEY_F6;
pub const KEY_F7 = c.KEY_F7;
pub const KEY_F8 = c.KEY_F8;
pub const KEY_F9 = c.KEY_F9;
pub const KEY_F10 = c.KEY_F10;
pub const KEY_F11 = c.KEY_F11;
pub const KEY_F12 = c.KEY_F12;
pub const KEY_LEFT_SHIFT = c.KEY_LEFT_SHIFT;
pub const KEY_LEFT_CONTROL = c.KEY_LEFT_CONTROL;
pub const KEY_LEFT_ALT = c.KEY_LEFT_ALT;
pub const KEY_RIGHT_SHIFT = c.KEY_RIGHT_SHIFT;
pub const KEY_RIGHT_CONTROL = c.KEY_RIGHT_CONTROL;
pub const KEY_RIGHT_ALT = c.KEY_RIGHT_ALT;

// ==================== Mouse Buttons ====================

pub const MOUSE_BUTTON_LEFT = c.MOUSE_BUTTON_LEFT;
pub const MOUSE_BUTTON_RIGHT = c.MOUSE_BUTTON_RIGHT;
pub const MOUSE_BUTTON_MIDDLE = c.MOUSE_BUTTON_MIDDLE;

// ==================== Utility Functions ====================

/// Helper to create a Vector2 from separate coordinates
pub fn vec2(x: f32, y: f32) Vector2 {
    return Vector2{ .x = x, .y = y };
}

/// Helper to create a Rectangle from coordinates
pub fn rect(x: f32, y: f32, width: f32, height: f32) Rectangle {
    return Rectangle{ .x = x, .y = y, .width = width, .height = height };
}

/// Helper to create a Color from RGBA values
pub fn rgba(r: u8, g: u8, b: u8, a: u8) Color {
    return Color{ .r = r, .g = g, .b = b, .a = a };
}

/// Helper to create a Color from RGB values (alpha = 255)
pub fn rgb(r: u8, g: u8, b: u8) Color {
    return Color{ .r = r, .g = g, .b = b, .a = 255 };
}

// ==================== Tests ====================

test "zraylib can be imported" {
    const testing = std.testing;
    // Basic smoke test
    try testing.expect(@TypeOf(WHITE) == Color);
}

test "wrapper functions compile" {
    // These should compile without errors
    _ = drawRectangle;
    _ = drawCircle;
    _ = drawText;
    _ = vec2;
    _ = rect;
    _ = rgba;
}

test "color helpers work" {
    const red = rgb(255, 0, 0);
    try std.testing.expectEqual(@as(u8, 255), red.r);
    try std.testing.expectEqual(@as(u8, 0), red.g);
    try std.testing.expectEqual(@as(u8, 0), red.b);
    try std.testing.expectEqual(@as(u8, 255), red.a);

    const semi_transparent = rgba(100, 150, 200, 128);
    try std.testing.expectEqual(@as(u8, 128), semi_transparent.a);
}
