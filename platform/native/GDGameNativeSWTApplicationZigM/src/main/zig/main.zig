const std = @import("std");
const System = @import("java/lang/System.zig").System;
const BareMain = @import("org/microemu/app/BareMain.zig").BareMain;
const String = @import("java/lang/String.zig").String;
const Class = @import("java/lang/Class.zig").Class;
const GDGameMIDlet = @import("GDGameMIDlet.zig").GDGameMIDlet;
const SwtDevice = @import("org/microemu/device/swt/SwtDevice.zig").SwtDevice;

// Generated Java objects and arrays make many small allocations on the game and SWT threads.
pub const os = struct {
    pub const heap = struct {
        pub const page_allocator = std.heap.smp_allocator;
    };
};

const factories = [_]Class.Factory{
    Class.Factory.of(GDGameMIDlet),
    Class.Factory.of(SwtDevice),
    // SWT probes its image formats by Java class name when loading the icon and touch controls.
    Class.Factory.of(@import("org/eclipse/swt/internal/image/WinBMPFileFormat.zig").WinBMPFileFormat),
    Class.Factory.of(@import("org/eclipse/swt/internal/image/GIFFileFormat.zig").GIFFileFormat),
    Class.Factory.of(@import("org/eclipse/swt/internal/image/WinICOFileFormat.zig").WinICOFileFormat),
    Class.Factory.of(@import("org/eclipse/swt/internal/image/JPEGFileFormat.zig").JPEGFileFormat),
    Class.Factory.of(@import("org/eclipse/swt/internal/image/PNGFileFormat.zig").PNGFileFormat),
    Class.Factory.of(@import("org/eclipse/swt/internal/image/TIFFFileFormat.zig").TIFFFileFormat),
    Class.Factory.of(@import("org/eclipse/swt/internal/image/OS2BMPFileFormat.zig").OS2BMPFileFormat),
};

pub fn main(init: std.process.Init) void {
    System.initializeDesktop(init.environ_map);
    Class.installFactories(&factories);
    BareMain.main27(&.{}, String.literal("GDGameMIDlet"), String.literal("/gd_icon.ico"), 1280, 720, false, false);
}