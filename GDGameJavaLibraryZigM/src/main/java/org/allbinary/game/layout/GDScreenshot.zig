// Generated Code Do Not Modify
// package org.allbinary.game.layout

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const File = @import("java/io/File.zig").File;
const System = @import("java/lang/System.zig").System;
const Exception = @import("java/lang/Exception.zig").Exception;
const UnsupportedOperationException = @import("java/lang/UnsupportedOperationException.zig").UnsupportedOperationException;

// Capture the game's published frame through the current rendering backend. 
pub const GDScreenshot = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDScreenshot";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pub var backend: ?*GDScreenshot = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&backend, (Inheritance.jx(GDScreenshot.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layout.GDScreenshot");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layout.GDScreenshot");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    pub fn create() *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn install(service: ?*GDScreenshot) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDScreenshot.backend, Inheritance.upcast(@TypeOf(GDScreenshot.backend), service));
    }
    

    pub fn getInstance() ?*GDScreenshot {
        if (Self.jclinit()) return Inheritance.none(?*GDScreenshot);
        return Inheritance.upcast(?*GDScreenshot, Inheritance.upcast(?*GDScreenshot, JavaRc.rd(GDScreenshot.backend)));
    }
    

    pub fn desktopPath(self: *Self) ?*String {
        _ = &self;
        const JReturn_3 = ?*String;
        return Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.callStatic(File, "create2", .{ (Inheritance.jx(Inheritance.callStatic(System, "getProperty", .{ String.literal("user.home") })) orelse return Inheritance.none(JReturn_3)), String.literal("Desktop") })) orelse return Inheritance.none(JReturn_3)).getPath());
    }
    

    // throws Exception
    pub fn save(self: *Self, filename: ?*String) void {
        _ = filename;
        _ = &self;
        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(UnsupportedOperationException, "create1", .{ String.literal("No screenshot backend installed") })) orelse return)); return; }
    }
};

