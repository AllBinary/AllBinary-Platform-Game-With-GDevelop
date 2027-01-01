// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

// Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
pub const GDPreview = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDPreview";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pub var service: ?*GDPreview = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&service, (Inheritance.jx(GDPreview.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDPreview");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDPreview");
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
    

    pub fn install(service_: ?*GDPreview) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDPreview.service, Inheritance.upcast(@TypeOf(GDPreview.service), service_));
    }
    

    pub fn getInstance() ?*GDPreview {
        if (Self.jclinit()) return Inheritance.none(?*GDPreview);
        return Inheritance.upcast(?*GDPreview, Inheritance.upcast(?*GDPreview, JavaRc.rd(GDPreview.service)));
    }
    

    pub fn load(self: *Self, path: ?*String) void {
        _ = path;
        _ = &self;
    }
    

    pub fn show(self: *Self) void {
        _ = &self;
    }
    

    pub fn show2(self: *Self, path: ?*String, text: ?*String) void {
        _ = path;
        _ = text;
        _ = &self;
    }
};

