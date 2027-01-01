// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;

// Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
pub const GDProjectEditor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDProjectEditor";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pub var service: ?*GDProjectEditor = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&service, (Inheritance.jx(GDProjectEditor.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDProjectEditor");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDProjectEditor");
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
    

    pub fn install(service_: ?*GDProjectEditor) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDProjectEditor.service, Inheritance.upcast(@TypeOf(GDProjectEditor.service), service_));
    }
    

    pub fn getInstance() ?*GDProjectEditor {
        if (Self.jclinit()) return Inheritance.none(?*GDProjectEditor);
        return Inheritance.upcast(?*GDProjectEditor, Inheritance.upcast(?*GDProjectEditor, JavaRc.rd(GDProjectEditor.service)));
    }
    

    pub fn run(self: *Self, command: ?*String, argument: ?*String) ?*String {
        _ = command;
        _ = argument;
        _ = &self;
        return String.literal("");
    }
    

    pub fn text(self: *Self, part: ?*String, row: i32, key: ?*String) ?*String {
        _ = part;
        _ = row;
        _ = key;
        _ = &self;
        return String.literal("");
    }
    

    pub fn number(self: *Self, part: ?*String, row: i32, key: ?*String) i32 {
        _ = part;
        _ = row;
        _ = key;
        _ = &self;
        return 0;
    }
    

    pub fn mayClose(self: *Self) bool {
        _ = &self;
        return true;
    }
    

    pub fn paintPart(self: *Self, graphics: ?*Graphics, part: ?*String, x: i32, y: i32, width: i32, height: i32) void {
        _ = graphics;
        _ = part;
        _ = x;
        _ = y;
        _ = width;
        _ = height;
        _ = &self;
    }
};

