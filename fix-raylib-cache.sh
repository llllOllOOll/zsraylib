#!/bin/bash

# Script to fix raylib cache compatibility with Zig 0.16
# This script patches the cached raylib build.zig file to work with newer Zig APIs

CACHE_PATH="$HOME/.cache/zig/p/raylib-5.6.0-dev-whq8uL0uDQV54ynAiTxKedMd6J0Xhee5PeLzOG0PqzNr"
BUILD_ZIG="$CACHE_PATH/build.zig"
WORKING_BUILD="/home/seven/repos/build/raylib/build.zig"

if [ ! -f "$BUILD_ZIG" ]; then
    echo "❌ Raylib cache not found at: $BUILD_ZIG"
    echo "Run 'zig build' first to download the dependency."
    exit 1
fi

echo "🔧 Fixing raylib cache for Zig 0.16 compatibility..."

# Check if already fixed
if grep -q "std.Io.Threaded" "$BUILD_ZIG"; then
    echo "✅ Raylib cache already fixed!"
    exit 0
fi

echo "📝 Applying compatibility fixes..."

# Check if file is corrupted (too small or missing critical parts)
if [ $(wc -l < "$BUILD_ZIG" | cut -d' ' -f1) -lt 100 ]; then
    echo "⚠️  Cached build.zig appears corrupted, restoring from working version..."
    if [ ! -f "$WORKING_BUILD" ]; then
        echo "❌ Working build.zig not found at: $WORKING_BUILD"
        echo "You'll need to manually restore or delete cache and try again."
        exit 1
    fi
    cp "$WORKING_BUILD" "$BUILD_ZIG"
    echo "✅ Restored working build.zig from: $WORKING_BUILD"
    exit 0
fi

# Apply the three critical fixes needed for Zig 0.16 compatibility:
echo "🔧 Applying 3 critical fixes for Zig 0.16..."

# Fix 1: Comment out android_ndk line (line 451)
sed -i 's|^\s*\.android_ndk = b\.option.*getEnvVarOwned.*|            // .android_ndk = b.option([]const u8, "android_ndk", "specify path to android ndk") orelse std.process.getEnvVarOwned(b.allocator, "ANDROID_NDK_HOME") catch "",|' "$BUILD_ZIG"

# Fix 2: Replace fs.cwd block with std.Io.Dir (around line 526)
# This is a complex multi-line replacement, so use Python
python3 -c "
import sys
with open('$BUILD_ZIG', 'r') as f:
    content = f.read()

# Replace the filesystem API block - working version has proper structure
old_fs_block = '''    var dir = try std.fs.cwd().openDir(b.pathFromRoot(module_subpath), .{ .iterate = true });
    defer dir.close();
    var iter = dir.iterate();'''
new_fs_block = '''    var threaded: std.Io.Threaded = .init_single_threaded;
    const io = threaded.io();
    var dir = try std.Io.Dir.openDir(.cwd(), io, b.pathFromRoot(module_subpath), .{ .iterate = true });
    defer dir.close(io);
    var iter = dir.iterate();'''

content = content.replace(old_fs_block, new_fs_block)
with open('$BUILD_ZIG', 'w') as f:
    f.write(content)
"

# Fix 3: Update iter.next() call to use io parameter
sed -i 's|while (try iter\.next()) |entry| {|while (try iter.next(io)) |entry| {|' "$BUILD_ZIG"

echo "✅ Raylib cache fixed successfully!"
echo "🚀 You can now run 'zig build' without compatibility errors."