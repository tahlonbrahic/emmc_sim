const std = @import("std");
const Emmc = @import("emmc.zig");

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const config = Emmc.EmmcConfig{
        .capacity_bytes = 1024 * 1024 * 1024,
    };

    var emmc = try Emmc.EmmcDevice.init(allocator, config);
    try emmc.deinit();

    std.debug.print("eMMC Emulator initialized ({d} bytes)\n", .{config.capacity_bytes});
}
