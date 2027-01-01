// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;

// Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
pub const GDTextInputFocus = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDTextInputFocus";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pub const KEY_NONE: i32 = 0;
    pub const KEY_BACKSPACE: i32 = 1;
    pub const KEY_DELETE: i32 = 2;
    pub const KEY_LEFT: i32 = 3;
    pub const KEY_RIGHT: i32 = 4;
    pub const KEY_HOME: i32 = 5;
    pub const KEY_END: i32 = 6;
    pub const KEY_ENTER: i32 = 7;
    pub const KEY_ESCAPE: i32 = 8;
    pub var service: ?*GDTextInputFocus = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&service, (Inheritance.jx(GDTextInputFocus.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDTextInputFocus");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDTextInputFocus");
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
    

    pub fn install(service_: ?*GDTextInputFocus) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDTextInputFocus.service, Inheritance.upcast(@TypeOf(GDTextInputFocus.service), service_));
    }
    

    pub fn getInstance() ?*GDTextInputFocus {
        if (Self.jclinit()) return Inheritance.none(?*GDTextInputFocus);
        return Inheritance.upcast(?*GDTextInputFocus, Inheritance.upcast(?*GDTextInputFocus, JavaRc.rd(GDTextInputFocus.service)));
    }
    

    pub fn focus(self: *Self, layer: ?*GDGameLayer) void {
        _ = &self;
        _ = Inheritance.call(((Inheritance.jx(((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).getDimensionalBehavior()) orelse return) orelse { Inheritance.raiseNull(); return; }).getAnimationBehavior()) orelse return) orelse { Inheritance.raiseNull(); return; }), "setFocus", .{ true });
    }
    

    pub fn click(self: *Self, layer: ?*GDGameLayer, inside: bool) void {
        _ = &self;
        _ = Inheritance.call(((Inheritance.jx(((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).getDimensionalBehavior()) orelse return) orelse { Inheritance.raiseNull(); return; }).getAnimationBehavior()) orelse return) orelse { Inheritance.raiseNull(); return; }), "setFocus", .{ inside });
    }
    

    pub fn submissions(self: *Self, layer: ?*GDGameLayer) i32 {
        _ = layer;
        _ = &self;
        return 0;
    }
    

    pub fn press(self: *Self, layer: ?*GDGameLayer, x: i32) void {
        _ = layer;
        _ = x;
        _ = &self;
    }
    

    pub fn key(self: *Self, key_: i32, character: u16, isShift: bool, isControl: bool) bool {
        _ = key_;
        _ = character;
        _ = isShift;
        _ = isControl;
        _ = &self;
        return false;
    }
    

    pub fn copy(self: *Self, isCut: bool) ?*String {
        _ = isCut;
        _ = &self;
        return String.literal("");
    }
    

    pub fn paste(self: *Self, text: ?*String) bool {
        _ = text;
        _ = &self;
        return false;
    }
};

