// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;

// Selection and hit areas for a sprite-backed GDevelop title menu. 
pub const GDTitleMenu = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDTitleMenu";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    horizontal: bool = false,
    keyboard: bool = false,
    names: []?*String = &.{},
    disabled: []bool = &.{},
    bounds: []i32 = &.{},
    selected: i32 = 0,
    clicked_Field: ?*String = null,
    lastFrame: i64 = 0,
    focused: bool = false,
    initialized: bool = false,
    initialVisibility: bool = false,
    pub var EMPTY: ?*GDTitleMenu = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDTitleMenu.create4(false, false, array_N65694: { const array_N65694_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N65694_array, null); break :array_N65694 array_N65694_array; }, array_N65721: { const array_N65721_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65721_array, 0); break :array_N65721 array_N65721_array; })) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDTitleMenu");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDTitleMenu");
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
        
        
        
        
        
        
        JavaRc.store(&this.clicked_Field, String.literal(""));
        this.lastFrame = @as(i64, -1);
        
        
        
    }
    

    pub fn create4(horizontal: bool, keyboard: bool, names: []?*String, bounds: []i32) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit4(horizontal, keyboard, names, bounds);
        return this;
    }

    pub fn jinit4(this: *Self, horizontal: bool, keyboard: bool, names: []?*String, bounds: []i32) void {
        _ = &this;
        this.initFields();
        this.horizontal = horizontal;
        this.keyboard = keyboard;
        JavaRc.store(&this.names, names);
        JavaRc.store(&this.disabled, Inheritance.upcast(@TypeOf(this.disabled), array_N66251: { const array_N66251_array = Inheritance.allocateArray(bool, (Inheritance.arraySize((Inheritance.arrayLength(names) orelse return)) orelse return)) catch unreachable; @memset(array_N66251_array, false); break :array_N66251 array_N66251_array; }));
        JavaRc.store(&this.bounds, bounds);
    }
    

    pub fn clicked(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.clicked_Field));
    }
    

    pub fn move(self: *Self, step: i32) void {
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength(self.names) orelse return))) : (i +%= 1) {
            self.selected = (Inheritance.remainder(i32, (((self.selected +% step) +% (Inheritance.arrayLength(self.names) orelse return))), (Inheritance.arrayLength(self.names) orelse return)) orelse return);
            if (!(Inheritance.at(self.disabled, self.selected) orelse return).*) {
                break;
            }
            }
        }
    }
    

    pub fn enable(self: *Self, name: ?*String, enabled: bool) void {
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength(self.names) orelse return))) : (i +%= 1) {
            const jrcl_N66847 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66847);
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(self.names, i) orelse return).*) orelse { Inheritance.raiseNull(); return; }), "equals", .{ name })) orelse return)) {
                (Inheritance.at(JavaRc.rd(self.disabled), i) orelse return).* = !enabled;
                if ((!enabled and (self.selected == i))) {
                    _ = (Inheritance.jx(self.move(1)) orelse return);
                }
            }
            }
        }
    }
    

    pub fn show(self: *Self, layer: ?*GDGameLayer, visible: bool) void {
        if (!self.initialized) {
            self.initialVisibility = visible;
            self.initialized = true;
        }
        _ = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "setVisible", .{ visible })) orelse return);
        JavaRc.store(&self.clicked_Field, String.literal(""));
        self.focused = false;
        self.selected = 0;
        if ((((Inheritance.arrayLength(self.disabled) orelse return) > @as(i32, 0)) and (Inheritance.at(self.disabled, 0) orelse return).*)) {
            _ = (Inheritance.jx(self.move(1)) orelse return);
        }
    }
    

    pub fn reset(self: *Self, layer: ?*GDGameLayer) void {
        self.lastFrame = @as(i64, -1);
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength(self.disabled) orelse return))) : (i +%= 1) {
            (Inheritance.at(JavaRc.rd(self.disabled), i) orelse return).* = false;
            }
        }
        _ = self.show(layer, self.initialVisibility);
    }
    

    pub fn input(self: *Self, state: ?*GDInstructionState, layer: ?*GDGameLayer) bool {
        const JReturn_10 = bool;
        if ((!(Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "isVisible", .{  })) orelse return Inheritance.none(JReturn_10)) or ((Inheritance.arrayLength(self.names) orelse return Inheritance.none(JReturn_10)) == @as(i32, 0)))) {
            return false;
        }
        if ((self.lastFrame == (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "frameIndex", .{  })) orelse return Inheritance.none(JReturn_10)))) {
            return !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.clicked_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_10));
        }
        self.lastFrame = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "frameIndex", .{  })) orelse return Inheritance.none(JReturn_10));
        JavaRc.store(&self.clicked_Field, String.literal(""));
        const hit: i32 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).titleHit(layer, JavaRc.rd(self.bounds))) orelse return Inheritance.none(JReturn_10));
        if (((hit >= @as(i32, 0)) and !(Inheritance.at(self.disabled, hit) orelse return Inheritance.none(JReturn_10)).*)) {
            self.selected = hit;
            self.focused = true;
            JavaRc.store(&self.clicked_Field, Inheritance.upcast(@TypeOf(self.clicked_Field), (Inheritance.at(self.names, hit) orelse return Inheritance.none(JReturn_10)).*));
        } else if (self.keyboard) {
            const next: bool = ((Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "justPressed", .{ (if (self.horizontal) String.literal("Right") else String.literal("Down")) })) orelse return Inheritance.none(JReturn_10)) or (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "justPressed", .{ (if (self.horizontal) String.literal("d") else String.literal("s")) })) orelse return Inheritance.none(JReturn_10)));
            const previous: bool = ((Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "justPressed", .{ (if (self.horizontal) String.literal("Left") else String.literal("Up")) })) orelse return Inheritance.none(JReturn_10)) or (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "justPressed", .{ (if (self.horizontal) String.literal("a") else String.literal("w")) })) orelse return Inheritance.none(JReturn_10)));
            if ((next or previous)) {
                _ = (Inheritance.jx(self.move((if (next) @as(i32, 1) else -1))) orelse return Inheritance.none(JReturn_10));
                self.focused = true;
            }
            if ((!(Inheritance.at(self.disabled, self.selected) orelse return Inheritance.none(JReturn_10)).* and (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).justPressed(String.literal("Return"))) orelse return Inheritance.none(JReturn_10)) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).justPressed(String.literal("Space"))) orelse return Inheritance.none(JReturn_10)))))) {
                JavaRc.store(&self.clicked_Field, Inheritance.upcast(@TypeOf(self.clicked_Field), (Inheritance.at(self.names, self.selected) orelse return Inheritance.none(JReturn_10)).*));
            }
        }
        return !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.clicked_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_10));
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32) void {
        {
            var i: i32 = 0;
            while ((i < (Inheritance.arrayLength(self.names) orelse return))) : (i +%= 1) {
            const jrcl_N69331 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69331);
            const index: i32 = (@as(i32, 2) +% (@as(i32, 4) *% i));
            const left: i32 = (x +% (Inheritance.at(self.bounds, index) orelse return).*);
            const top: i32 = (y +% (Inheritance.at(self.bounds, (index +% @as(i32, 1))) orelse return).*);
            const width: i32 = (Inheritance.at(self.bounds, (index +% @as(i32, 2))) orelse return).*;
            const height: i32 = (Inheritance.at(self.bounds, (index +% @as(i32, 3))) orelse return).*;
            if ((Inheritance.at(self.disabled, i) orelse return).*) {
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ 0x393939 })) orelse return);
                {
                    var row: i32 = 0;
                    while ((row < height)) : (row = (row +% @as(i32, 3))) {
                    const jrcl_N70036 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70036);
                    _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "fillRect", .{ left, (top +% row), width, 1 })) orelse return);
                    }
                }
            } else if ((self.focused and (i == self.selected))) {
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ 0xffffff })) orelse return);
                _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRect", .{ (left -% @as(i32, 2)), (top -% @as(i32, 2)), (width +% @as(i32, 3)), (height +% @as(i32, 3)) })) orelse return);
            }
            }
        }
    }
};

