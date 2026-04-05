const std = @import("std");
const mem = std.mem;

pub const State = enum(u8) {
    Idle = 0,
    Ready = 1,
    Ident = 2,
    Stby = 3,
    Tran = 4,
    Prog = 5,
    Dis = 6,
    Rt_Bk = 7,
};

// pub const ResponseType = enum {
//     None,   // CMD0
//     R1,     // 1 byte
//     R1b,    // 1 byte + busy
//     R2,     // 128 bits (CID/CSD)
//     R3,     // 32 bits (OCR)
//     R4,     // 32 bits
//     R5,     // 16 bits
//     R6,     // 32 bits (RCA + status)
//     R7,     // 32 bits (VHS + status)
// };

pub const EmmcConfig = struct {
    capacity_bytes: u64 = 1024 * 1024 * 1024, // 1GB default
    // cid: [16]u8 = [_]u8{0} ** 16,
    // csd: [16]u8 = [_]u8{0} ** 16,
    // ext_csd: [512]u8 = [_]u8{0} ** 512,
    // backing_file: ?[]const u8 = null,
};

// JEDEC Standard eMMC 5.1 interface
pub const EmmcDevice = struct {
    state: State,
    //card_status: u32,

    // Backing storage
    config: EmmcConfig,
    backing: []u8,
    allocator: mem.Allocator,

    pub fn init(allocator: std.mem.Allocator, config: EmmcConfig) !EmmcDevice {
      const backing = try allocator.alloc(u8, config.capacity_bytes);
      @memset(backing, 0xFF);

      return EmmcDevice{
          .state = .Idle,
          .allocator = allocator,
          .config = config,
          .backing = backing,
      };
    }

    pub fn deinit(self: *EmmcDevice) !void {
        self.allocator.free(self.backing);
    }

    // interface = struct {
    //   CLK: I,
    //    DS: O/PP,
    //    DAT0: I/O/PP,
    // }

    // registers
    // registers = struct {
    //    CID
    //    RCA
    //    DSR
    //    CSD
    //    OCR
    //    EXT_CSD
    //}
};
