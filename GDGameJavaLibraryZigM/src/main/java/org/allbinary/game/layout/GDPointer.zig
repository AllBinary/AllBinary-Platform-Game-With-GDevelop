// Generated Code Do Not Modify
// package org.allbinary.game.layout

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const GDPointer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDPointer";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    visible: bool = false,
    latestButton_Field: i32 = 0,
    rightPresses_Field: i32 = 0,
    pub var instance: ?*GDPointer = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDPointer.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layout.GDPointer");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layout.GDPointer");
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

    fn initFields(this: *Self) void {
        this.visible = true;
        this.latestButton_Field = 1;
        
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
        this.initFields();
    }
    

    pub fn watchButtons(self: *Self) void {
        _ = &self;
    }
    

    pub fn recordButton(self: *Self, button: i32) void {
        if ((button == @as(i32, 3))) {
            self.rightPresses_Field = (self.rightPresses_Field +% @as(i32, 1));
        }
        self.latestButton_Field = button;
    }
    

    pub fn rightPresses(self: *Self) i32 {
        return self.rightPresses_Field;
    }
    

    pub fn latestButton(self: *Self) i32 {
        return self.latestButton_Field;
    }
    

    pub fn getInstance() ?*GDPointer {
        if (Self.jclinit()) return Inheritance.none(?*GDPointer);
        return Inheritance.upcast(?*GDPointer, Inheritance.upcast(?*GDPointer, JavaRc.rd(GDPointer.instance)));
    }
    

    pub fn install(pointer: ?*GDPointer) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDPointer.instance, Inheritance.upcast(@TypeOf(GDPointer.instance), pointer));
    }
    

    pub fn setVisible(self: *Self, show: bool) void {
        if ((self.visible != show)) {
            self.visible = show;
            _ = (Inheritance.jx(Inheritance.call(self, "updateCursor", .{ show })) orelse return);
        }
    }
    

    pub fn updateCursor(self: *Self, show: bool) void {
        _ = show;
        _ = &self;
    }
};

