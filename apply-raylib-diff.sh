#!/bin/bash

# Script to apply diff from fixed_cache_build.zig to raylib cache
# This creates a patch and applies it to the cached build.zig file

CACHE_PATH="$HOME/.cache/zig/p/raylib-5.6.0-dev-whq8uL0uDQV54ynAiTxKedMd6J0Xhee5PeLzOG0PqzNr"
BUILD_ZIG="$CACHE_PATH/build.zig"
FIXED_BUILD="/home/seven/repos/zig/zsraylib/fixed_cache_build.zig"
PATCH_FILE="/tmp/raylib_fix.patch"

if [ ! -f "$BUILD_ZIG" ]; then
    echo "❌ Raylib cache not found at: $BUILD_ZIG"
    echo "Run 'zig build' first to download the dependency."
    exit 1
fi

if [ ! -f "$FIXED_BUILD" ]; then
    echo "❌ Fixed build.zig not found at: $FIXED_BUILD"
    exit 1
fi

echo "🔧 Creating patch from fixed_cache_build.zig to apply to cache..."

# Create a temporary copy of the original for diff
TEMP_ORIGINAL="/tmp/original_build.zig"
cp "$BUILD_ZIG" "$TEMP_ORIGINAL"

# Create the patch
diff -u "$TEMP_ORIGINAL" "$FIXED_BUILD" > "$PATCH_FILE" 2>/dev/null

if [ ! -s "$PATCH_FILE" ]; then
    echo "❌ No differences found or patch creation failed"
    rm -f "$TEMP_ORIGINAL" "$PATCH_FILE"
    exit 1
fi

echo "📝 Applying patch to raylib cache..."

# Apply the patch
if patch -p1 "$BUILD_ZIG" < "$PATCH_FILE"; then
    echo "✅ Raylib cache patched successfully!"
    echo "🚀 You can now run 'zig build' without compatibility errors."
else
    echo "❌ Failed to apply patch"
    echo "You may need to apply the changes manually"
    rm -f "$TEMP_ORIGINAL" "$PATCH_FILE"
    exit 1
fi

# Cleanup
rm -f "$TEMP_ORIGINAL" "$PATCH_FILE"