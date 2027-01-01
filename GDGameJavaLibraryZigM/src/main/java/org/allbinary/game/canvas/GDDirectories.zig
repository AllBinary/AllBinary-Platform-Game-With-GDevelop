// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;

// Host capability for the synchronous, single-directory GDevelop action. 
pub const GDDirectories = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDDirectories";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pub const OK: ?*String = String.literal("ok");
    pub const ERROR: ?*String = String.literal("error");
    pub var service: ?*GDDirectories = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&service, (Inheritance.jx(GDDirectories.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDDirectories");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDDirectories");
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
    

    pub fn install(service_: ?*GDDirectories) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDDirectories.service, Inheritance.upcast(@TypeOf(GDDirectories.service), service_));
    }
    

    pub fn getInstance() ?*GDDirectories {
        if (Self.jclinit()) return Inheritance.none(?*GDDirectories);
        return Inheritance.upcast(?*GDDirectories, Inheritance.upcast(?*GDDirectories, JavaRc.rd(GDDirectories.service)));
    }
    

    pub fn desktopPath(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, FileSystem.DesktopPath());
    }
    

    pub fn documentsPath(self: *Self) ?*String {
        _ = &self;
        return String.literal("");
    }
    

    pub fn makeDirectory(self: *Self, path: ?*String) bool {
        _ = path;
        _ = &self;
        return false;
    }
};

