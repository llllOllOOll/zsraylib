const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const raylib_dep = b.dependency("raylib", .{
        .target = target,
        .optimize = optimize,
    });

    const raylib_artifact = raylib_dep.artifact("raylib");

    const zsraylib_mod = b.addModule("zsraylib", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
    });

    zsraylib_mod.linkLibrary(raylib_artifact);

    const exe = b.addExecutable(.{
        .name = "zsraylib",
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
    b.installArtifact(exe);

    if (target.query.os_tag == .emscripten) {
        // For now, create a basic WASM library
        const wasm = b.addLibrary(.{
            .name = "zsraylib",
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

        // Note: Full WebAssembly support requires emscripten setup
        // This creates the WASM file but you'll need to set up emscripten manually
        b.installArtifact(wasm);
    }
}
