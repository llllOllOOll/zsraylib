# zraylib

Zig bindings for [Raylib](https://www.raylib.com/) - A simple and easy-to-use library to enjoy videogames programming.

## Features

- ✅ Direct C bindings to Raylib
- ✅ Re-exported common types and constants
- ✅ Minimal wrapper, close to C API
- ✅ Easy to use as a Zig module
- ✅ System Raylib support

## Prerequisites

Install Raylib on your system:

**Linux (Ubuntu/Debian):**
```bash
sudo apt install libraylib-dev
```

**macOS:**
```bash
brew install raylib
```

**Arch Linux:**
```bash
sudo pacman -S raylib
```

## Installation

### As a dependency (from GitHub)

Add to your `build.zig.zon`:

```zig
.{
    .name = "your-project",
    .version = "0.1.0",
    .dependencies = .{
        .zraylib = .{
            .url = "https://github.com/your-username/zraylib/archive/main.tar.gz",
            .hash = "1220...", // Zig will tell you the correct hash
        },
    },
}
```

In your `build.zig`:

```zig
const zraylib_dep = b.dependency("zraylib", .{
    .target = target,
    .optimize = optimize,
});

const zraylib = zraylib_dep.module("zraylib");

exe.root_module.addImport("zraylib", zraylib);
```

### Local development

Add to your `build.zig.zon`:

```zig
.{
    .name = "your-project",
    .version = "0.1.0",
    .dependencies = .{
        .zraylib = .{
            .path = "../zraylib",  // Local path
        },
    },
}
```

## Usage

```zig
const std = @import("std");
const rl = @import("zraylib");

pub fn main() !void {
    rl.initWindow(800, 450, "Hello zraylib!");
    defer rl.closeWindow();

    rl.setTargetFPS(60);

    while (!rl.windowShouldClose()) {
        rl.beginDrawing();
        defer rl.endDrawing();

        rl.clearBackground(rl.RAYWHITE);
        rl.drawText("Hello from zraylib!", 190, 200, 20, rl.LIGHTGRAY);
    }
}
```

## Examples

Run the basic example:

```bash
zig build run
```

Run tests:

```bash
zig build test
```

## API

zraylib provides direct access to Raylib's C API. All functions and types are re-exported with the same names:

### Common Types
- `Vector2`, `Vector3`, `Vector4`
- `Color`, `Rectangle`
- `Texture2D`, `Image`, `Font`
- `Camera2D`, `Camera3D`
- `Sound`, `Music`

### Common Functions
- `initWindow()`, `closeWindow()`, `windowShouldClose()`
- `beginDrawing()`, `endDrawing()`, `clearBackground()`
- `drawText()`, `drawRectangle()`, `drawCircle()`
- `loadTexture()`, `unloadTexture()`, `drawTexture()`
- `isKeyPressed()`, `isKeyDown()`, `getMousePosition()`

### Color Constants
- `WHITE`, `BLACK`, `RED`, `GREEN`, `BLUE`
- `RAYWHITE`, `LIGHTGRAY`, `GRAY`, `DARKGRAY`
- And many more...

For full API documentation, see [Raylib Cheatsheet](https://www.raylib.com/cheatsheet/cheatsheet.html).

## Project Structure

```
zraylib/
├── build.zig          # Build configuration
├── build.zig.zon      # Package metadata
├── src/
│   └── root.zig       # Main module with all Raylib bindings
├── examples/
│   └── basic.zig      # Basic usage example
└── README.md
```

## Why zraylib?

- **Simple**: Minimal wrapper around Raylib C API
- **Familiar**: If you know Raylib, you know zraylib
- **Flexible**: Use system Raylib or bundle your own
- **Reusable**: Share across multiple projects
- **Community**: Follows Zig gamedev conventions (like zgpu, zgui)

## License

MIT License - see LICENSE file for details.

Raylib is licensed under the zlib/libpng license.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Resources

- [Raylib Official Website](https://www.raylib.com/)
- [Raylib Cheatsheet](https://www.raylib.com/cheatsheet/cheatsheet.html)
- [Raylib Examples](https://www.raylib.com/examples.html)
- [Zig Language](https://ziglang.org/)
