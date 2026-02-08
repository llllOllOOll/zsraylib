# zsraylib

Zig bindings for Raylib - A simple and easy-to-use library to enjoy videogames programming.

## Overview

This project provides Zig language bindings for Raylib, a simple C library designed to make videogames programming easy and fun. It uses modern Zig 0.16 features and provides a clean interface to Raylib's functionality.

## Prerequisites

- Zig 0.16.0-dev.2261+d6b3dd25 (exact version required)
- C compiler (usually included with Zig)
- System libraries for graphics:
  - Linux: `libgl1-mesa-dev`, `libx11-dev`, `libxrandr-dev`, `libxinerama-dev`, `libxcursor-dev`, `libxi-dev`
  - macOS: Xcode Command Line Tools
  - Windows: Visual Studio Build Tools or MinGW-w64

## Installation

1. Clone this repository:
   ```bash
   git clone <repository-url>
   cd zsraylib
   ```

2. Build the project:
   ```bash
   zig build
   ```

## Using zsraylib in Your Project

### Adding as a Dependency

1. Add zsraylib to your `build.zig.zon`:
   ```bash
   zig fetch --save git+https://github.com/llllOllOOll/zsraylib
   ```

2. Update your `build.zig` to import zsraylib:
   ```zig
   pub fn build(b: *std.Build) void {
       const target = b.standardTargetOptions(.{});
       const optimize = b.standardOptimizeOption(.{});

       // Get the zsraylib dependency
       const zsraylib_dep = b.dependency("zraylib", .{
           .target = target,
           .optimize = optimize,
       });

       // Import the zsraylib module (this includes the raylib C library internally)
       const zsraylib_mod = zsraylib_dep.module("zsraylib");

       // Create your executable
       const exe = b.addExecutable(.{
           .name = "your_game",
           .root_module = b.createModule(.{
               .root_source_file = b.path("src/main.zig"),
               .target = target,
               .optimize = optimize,
               .link_libc = true,
               .imports = &.{
                   .{ .name = "zsraylib", .module = zsraylib_mod },
               },
           }),
       });

       // Install the executable
       b.installArtifact(exe);

       // Add run step
       const run_cmd = b.addRunArtifact(exe);
       const run_step = b.step("run", "Run the app");
       run_step.dependOn(&run_cmd.step);
       run_cmd.step.dependOn(b.getInstallStep());

       if (b.args) |args| {
           run_cmd.addArgs(args);
       }
   }
   ```

3. Import zsraylib in your source code:
   ```zig
   const zsraylib = @import("zsraylib");
   ```

### Example Usage

```zig
const zsraylib = @import("zsraylib");

pub fn main() void {
    const screenWidth = 800;
    const screenHeight = 450;

    zsraylib.initWindow(screenWidth, screenHeight, "zig raylib [core] example - basic window");
    defer zsraylib.closeWindow();

    zsraylib.setTargetFPS(60);

    while (!zsraylib.windowShouldClose()) {
        zsraylib.beginDrawing();
        defer zsraylib.endDrawing();

        zsraylib.clearBackground(zsraylib.WHITE);

        zsraylib.drawText("Hello, raylib-zig!", 190, 200, 20, zsraylib.LIGHTGRAY);
    }
}
```

### Key Points

- **Module Only**: Import zsraylib as a **module** only - no separate artifact linking needed since zsraylib bundles raylib internally
- **Color Constants**: Use predefined color constants like `zsraylib.WHITE`, `zsraylib.RED`, etc.
- **Helper Functions**: Use Zig-friendly wrapper functions like `zsraylib.vec2()`, `zsraylib.rect()`, `zsraylib.rgb()`
- **All Raylib Features**: Full raylib C API is available through the `zsraylib` module

### Building Your Project

```bash
# Build for native platform
zig build

# Build for different targets
zig build -Dtarget=x86_64-windows    # Windows
zig build -Dtarget=aarch64-macos       # macOS ARM64
zig build -Dtarget=wasm32-emscripten    # WebAssembly

# Run your application
zig build run

# Optimized builds
zig build -Doptimize=ReleaseFast   # Maximum performance
zig build -Doptimize=ReleaseSmall   # Smallest binary
zig build -Doptimize=ReleaseSafe   # Safety checks enabled
```

## Known Issues with Zig 0.16

Due to API changes in Zig 0.16, the cached Raylib build file needs compatibility fixes. If you encounter errors like:

```
error: root source file struct 'process' has no member named 'getEnvVarOwned'
error: root source file struct 'fs' has no member named 'cwd'
```

Run the provided fix script:

```bash
./apply-raylib-diff.sh
```

This script patches the Raylib cache file to be compatible with Zig 0.16 APIs.

## Building

### Standard Build

```bash
zig build
```

### Run the Application

```bash
zig build run
```

### Build Options

You can customize the build with standard Zig options:

```bash
# Debug build (default)
zig build

# Release optimized build
zig build -Doptimize=ReleaseFast

# Small release build
zig build -Doptimize=ReleaseSmall

# Safe release build
zig build -Doptimize=ReleaseSafe
```

### Cross-compilation

```bash
# Build for different targets
zig build -Dtarget=x86_64-windows
zig build -Dtarget=aarch64-macos
zig build -Dtarget=wasm32-emscripten
```

## Usage

The library provides Zig bindings to Raylib's functionality. Here's a basic example:

```zig
const std = @import("std");
const zsraylib = @import("zsraylib");

pub fn main() !void {
    // Initialize Raylib
    const screen_width = 800;
    const screen_height = 450;
    
    zsraylib.initWindow(screen_width, screen_height, "My Zig Raylib Game");
    defer zsraylib.closeWindow();

    zsraylib.setTargetFPS(60);

    while (!zsraylib.windowShouldClose()) {
        zsraylib.beginDrawing();
        zsraylib.clearBackground(zsraylib.RAYWHITE);
        
        // Your drawing code here
        zsraylib.drawText("Hello from Zig!", 190, 200, 20, zsraylib.MAROON);
        
        zsraylib.endDrawing();
    }
}
```

## Project Structure

```
zsraylib/
├── src/
│   ├── main.zig          # Example/main application
│   └── root.zig          # Zig bindings to Raylib
├── build.zig             # Build configuration
├── build.zig.zon         # Dependencies
├── apply-raylib-diff.sh  # Fix script for Zig 0.16 compatibility
├── fix-raylib-cache.sh   # Alternative fix script
└── fixed_cache_build.zig # Fixed Raylib build template
```

## Development

### Adding Raylib Features

To add new Raylib bindings, edit `src/root.zig` and add the necessary function declarations and types based on the Raylib C API.

### Testing Changes

After making changes:

```bash
zig build
zig build run
```

### Dependencies

The project uses the official Raylib Zig package as a dependency, specified in `build.zig.zon`.

## Troubleshooting

### Cache Issues

If you encounter build issues related to the Raylib cache, try:

1. Clear the cache:
   ```bash
   rm -rf ~/.cache/zig/p/raylib-*
   ```

2. Run the fix script:
   ```bash
   ./apply-raylib-diff.sh
   ```

3. Rebuild:
   ```bash
   zig build
   ```

### Compilation Errors

For API compatibility errors with Zig 0.16, ensure you've run the compatibility fix script:

```bash
./apply-raylib-diff.sh
```

This patches the cached Raylib build.zig file to use the correct Zig 0.16 APIs.

## License

This project follows the same license as Raylib (zlib/libpng license). See the Raylib repository for more details.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## Resources

- [Raylib Official Website](https://www.raylib.com/)
- [Raylib GitHub](https://github.com/raysan5/raylib)
- [Zig Programming Language](https://ziglang.org/)
- [Raylib Cheatsheet](https://www.raylib.com/cheatsheet/cheatsheet.html)