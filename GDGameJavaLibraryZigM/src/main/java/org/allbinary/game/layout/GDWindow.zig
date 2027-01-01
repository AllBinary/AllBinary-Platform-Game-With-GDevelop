// Generated Code Do Not Modify
// package org.allbinary.game.layout

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

// Host capability to ask before the window of the program closes. A host without it closes at once. 
pub const GDWindow = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDWindow";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pub var instance: ?*GDWindow = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDWindow.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layout.GDWindow");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layout.GDWindow");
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
    

    pub fn getInstance() ?*GDWindow {
        if (Self.jclinit()) return Inheritance.none(?*GDWindow);
        return Inheritance.upcast(?*GDWindow, Inheritance.upcast(?*GDWindow, JavaRc.rd(GDWindow.instance)));
    }
    

    pub fn install(window: ?*GDWindow) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDWindow.instance, Inheritance.upcast(@TypeOf(GDWindow.instance), window));
    }
    

    pub fn watchClose(self: *Self) void {
        _ = &self;
    }
    

    pub fn close(self: *Self) void {
        _ = &self;
    }
};

