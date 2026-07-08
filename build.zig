const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const module = b.addModule("clap2",.{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize
    });
    const lib = b.addLibrary(.{
        .linkage = .static,
        .name = "clap2",
        .root_module = module
    });
    b.installArtifact(lib);
}
