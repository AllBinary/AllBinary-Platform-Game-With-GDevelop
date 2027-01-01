// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDSettingsDialog = @import("org/allbinary/game/canvas/GDSettingsDialog.zig").GDSettingsDialog;
const Integer = @import("java/lang/Integer.zig").Integer;
const Math = @import("java/lang/Math.zig").Math;

// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
pub const GDWeaponHud = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDWeaponHud";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    slots: ?*ArrayList = null,
    hotkeys: bool = false,
    width: i32 = 0,
    height: i32 = 0,
    bounds: []i32 = &.{},
    selected_Field: i32 = 0,
    changedFrame: i64 = 0,
    lastInput: i64 = 0,
    flashUntil: i64 = 0,
    flashColor: i32 = 0,
    remaining: f64 = 0.0,
    duration: f64 = 0.0,
    pub var EMPTY: ?*GDWeaponHud = null;
    pub const PANEL: i32 = 0x142231;
    pub const TEXT: i32 = 0xf3f6ff;
    pub const ACTIVE: i32 = 0x52dcff;
    pub const LOW: i32 = 0xff9455;
    pub const DISABLED: i32 = 0x405063;
    pub const FLASH_MILLIS: i32 = 120;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&EMPTY, (Inheritance.jx(GDWeaponHud.create3(0, 0, false)) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDWeaponHud");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDWeaponHud");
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
        JavaRc.store(&this.slots, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
        
        JavaRc.store(&this.bounds, array_N66147: { const array_N66147_array = Inheritance.allocateArray(i32, @intCast(2)) catch unreachable; @memset(array_N66147_array, 0); break :array_N66147 array_N66147_array; });
        
        this.changedFrame = @as(i64, -1);
        this.lastInput = @as(i64, -1);
        
        
        
        
    }
    

    pub fn create3(width: i32, height: i32, hotkeys: bool) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit3(width, height, hotkeys);
        return this;
    }

    pub fn jinit3(this: *Self, width: i32, height: i32, hotkeys: bool) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        this.width = width;
        this.height = height;
        this.hotkeys = hotkeys;
    }
    

    pub fn setSlot(self: *Self, index: i32, name: ?*String, magazine: i32, capacity: i32, reserve: i32, locked: bool) void {
        if (((index < @as(i32, 1)) or (index > @as(i32, 64)))) {
            return;
        }
        while (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) < index)) {
            const jrcl_N66798 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66798);
            _ = (Inheritance.jx(jcall_N66810: { const jcall_N66810_jo = JavaRc.rd(self.slots); const jcall_N66810_ja = .{ (Inheritance.jx(Slot.create()) orelse return) }; break :jcall_N66810 Inheritance.call((jcall_N66810_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N66810_ja); }) orelse return);
        }
        const slot: ?*Slot = Inheritance.upcast(?*Slot, Inheritance.cast(?*Slot, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "get", .{ (index -% @as(i32, 1)) })) orelse return)));
        JavaRc.store(&(slot orelse { Inheritance.raiseNull(); return; }).name, Inheritance.upcast(@TypeOf((slot orelse { Inheritance.raiseNull(); return; }).name), name));
        (slot orelse { Inheritance.raiseNull(); return; }).locked = locked;
        _ = (Inheritance.jx(GDWeaponHud.ammo4(slot, magazine, capacity, reserve)) orelse return);
        if (((self.selected_Field == @as(i32, 0)) and !locked)) {
            self.selected_Field = index;
        }
        JavaRc.store(&self.bounds, Inheritance.upcast(@TypeOf(self.bounds), array_N67270: { const array_N67270_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((@as(i32, 2) +% ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) *% @as(i32, 4)))) orelse return)) catch unreachable; @memset(array_N67270_array, 0); break :array_N67270 array_N67270_array; }));
        const step: i32 = (Inheritance.quotient(i32, self.width, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)) orelse return);
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) : (i +%= 1) {
            const at: i32 = (@as(i32, 2) +% (@as(i32, 4) *% i));
            (Inheritance.at(JavaRc.rd(self.bounds), at) orelse return).* = (step *% i);
            (Inheritance.at(JavaRc.rd(self.bounds), (at +% @as(i32, 1))) orelse return).* = @divTrunc((self.height *% @as(i32, 2)), @as(i32, 3));
            (Inheritance.at(JavaRc.rd(self.bounds), (at +% @as(i32, 2))) orelse return).* = (step -% @as(i32, 2));
            (Inheritance.at(JavaRc.rd(self.bounds), (at +% @as(i32, 3))) orelse return).* = @divTrunc(self.height, @as(i32, 3));
            }
        }
    }
    

    pub fn ammo4(slot: ?*Slot, magazine: i32, capacity: i32, reserve: i32) void {
        if (Self.jclinit()) return Inheritance.none(void);
        _ = value_N68080: { const value_N68080_jo = slot; const value_N68080_jv = Inheritance.larger(i32, @as(i32, 1), capacity); Inheritance.fieldPointer((value_N68080_jo orelse { Inheritance.raiseNull(); return; }), "capacity").* = value_N68080_jv; break :value_N68080 {}; };
        _ = value_N68152: { const value_N68152_jo = slot; const value_N68152_jv = Inheritance.smaller(i32, (slot orelse { Inheritance.raiseNull(); return; }).capacity, magazine); Inheritance.fieldPointer((value_N68152_jo orelse { Inheritance.raiseNull(); return; }), "magazine").* = value_N68152_jv; break :value_N68152 {}; };
        (slot orelse { Inheritance.raiseNull(); return; }).reserve = reserve;
    }
    

    pub fn select(self: *Self, index: i32, frame: i64) void {
        if (((((index < @as(i32, 1)) or (index > (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) or (self.selected_Field == index)) or (Inheritance.cast(?*Slot, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "get", .{ (index -% @as(i32, 1)) })) orelse return)) orelse { Inheritance.raiseNull(); return; }).locked)) {
            return;
        }
        self.selected_Field = index;
        self.changedFrame = frame;
    }
    

    pub fn selected(self: *Self) i32 {
        return self.selected_Field;
    }
    

    pub fn changed(self: *Self, state: ?*GDInstructionState, layer: ?*GDGameLayer) bool {
        const JReturn_8 = bool;
        const frame: i64 = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "frameIndex", .{  })) orelse return Inheritance.none(JReturn_8));
        if (((self.lastInput != frame) and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).layerVisible(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "gdLayerName").*))) orelse return Inheritance.none(JReturn_8)))) {
            self.lastInput = frame;
            const hit: i32 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).titleHit(layer, JavaRc.rd(self.bounds))) orelse return Inheritance.none(JReturn_8));
            if ((hit >= @as(i32, 0))) {
                _ = (Inheritance.jx(self.select((hit +% @as(i32, 1)), frame)) orelse return Inheritance.none(JReturn_8));
            } else if (self.hotkeys) {
                if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).justPressed(String.literal("q"))) orelse return Inheritance.none(JReturn_8)) and !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_8)))) {
                    _ = (Inheritance.jx(self.select(((Inheritance.remainder(i32, self.selected_Field, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "size", .{  })) orelse return Inheritance.none(JReturn_8))) orelse return Inheritance.none(JReturn_8)) +% @as(i32, 1)), frame)) orelse return Inheritance.none(JReturn_8));
                }
                {
                    var i: i32 = 1;
                    while ((i <= (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }), "size", .{  })) orelse return Inheritance.none(JReturn_8)))) : (i +%= 1) {
                    const jrcl_N69294 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69294);
                    if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).justPressed(String.plus(String.literal("Num"), i))) orelse return Inheritance.none(JReturn_8))) {
                        _ = (Inheritance.jx(self.select(i, frame)) orelse return Inheritance.none(JReturn_8));
                    }
                    }
                }
            }
        }
        return (self.changedFrame == frame);
    }
    

    pub fn ammo(self: *Self, magazine: i32, capacity: i32, reserve: i32) void {
        if ((self.selected_Field > @as(i32, 0))) {
            _ = (Inheritance.jx(GDWeaponHud.ammo4(Inheritance.cast(?*Slot, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "get", .{ (self.selected_Field -% @as(i32, 1)) })) orelse return)), magazine, capacity, reserve)) orelse return);
        }
    }
    

    pub fn reload(self: *Self, remaining: f64, duration: f64) void {
        self.remaining = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), remaining);
        self.duration = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), duration);
    }
    

    pub fn flash(self: *Self, now: i64, empty: bool) void {
        self.flashUntil = (now +% @as(i64, GDWeaponHud.FLASH_MILLIS));
        self.flashColor = (if (empty) GDWeaponHud.LOW else GDWeaponHud.TEXT);
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, x: i32, y: i32, now: i64) void {
        if ((self.selected_Field == @as(i32, 0))) {
            return;
        }
        const slot: ?*Slot = Inheritance.upcast(?*Slot, Inheritance.cast(?*Slot, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "get", .{ (self.selected_Field -% @as(i32, 1)) })) orelse return)));
        const color: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
        const accent: i32 = (if ((now < self.flashUntil)) self.flashColor else (if ((((slot orelse { Inheritance.raiseNull(); return; }).magazine >= @as(i32, 0)) and (((slot orelse { Inheritance.raiseNull(); return; }).magazine *% @as(i32, 4)) <= (slot orelse { Inheritance.raiseNull(); return; }).capacity))) GDWeaponHud.LOW else GDWeaponHud.ACTIVE));
        _ = (Inheritance.jx(GDSettingsDialog.box(graphics, x, y, self.width, self.height, GDWeaponHud.PANEL)) orelse return);
        const label: ?*String = Inheritance.upcast(?*String, (if (((slot orelse { Inheritance.raiseNull(); return; }).magazine < @as(i32, 0))) String.literal("Unlimited") else (Inheritance.jx(String.plus(String.plus((slot orelse { Inheritance.raiseNull(); return; }).magazine, String.literal(" / ")), ((if (((slot orelse { Inheritance.raiseNull(); return; }).reserve < @as(i32, 0))) Inheritance.toObject(String.literal("Unlimited")) else Inheritance.toObject(Inheritance.box(@as(i32, JavaRc.rd((slot orelse { Inheritance.raiseNull(); return; }).reserve)))))))) orelse return)));
        _ = (Inheritance.jx(GDSettingsDialog.text(graphics, JavaRc.rd((slot orelse { Inheritance.raiseNull(); return; }).name), (x +% @as(i32, 8)), (y +% @divTrunc(self.height, @as(i32, 6))), GDWeaponHud.TEXT)) orelse return);
        _ = (Inheritance.jx(GDSettingsDialog.text(graphics, label, (x +% @as(i32, 8)), (y +% @divTrunc((self.height *% @as(i32, 2)), @as(i32, 5))), accent)) orelse return);
        const fill: f64 = (if (((self.remaining > @as(f64, @floatFromInt(@as(i32, 0)))) and (self.duration > @as(f64, @floatFromInt(@as(i32, 0)))))) Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (@as(f64, @floatFromInt(@as(i32, 1))) - (self.remaining / self.duration))) else (if (((slot orelse { Inheritance.raiseNull(); return; }).magazine < @as(i32, 0))) @as(f64, @floatFromInt(@as(i32, 1))) else (@as(f64, @floatFromInt((slot orelse { Inheritance.raiseNull(); return; }).magazine)) / @as(f64, @floatFromInt((slot orelse { Inheritance.raiseNull(); return; }).capacity)))));
        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | accent) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "fillRect", .{ (x +% @as(i32, 8)), (y +% @divTrunc((self.height *% @as(i32, 11)), @as(i32, 20))), Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(((self.width -% @as(i32, 16))))) * fill))), 4 })) orelse return);
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) : (i +%= 1) {
            const jrcl_N71883 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71883);
            const at: i32 = (@as(i32, 2) +% (@as(i32, 4) *% i));
            const left: i32 = (x +% (Inheritance.at(self.bounds, at) orelse return).*);
            const top: i32 = (y +% (Inheritance.at(self.bounds, (at +% @as(i32, 1))) orelse return).*);
            const w: i32 = (Inheritance.at(self.bounds, (at +% @as(i32, 2))) orelse return).*;
            const h: i32 = (Inheritance.at(self.bounds, (at +% @as(i32, 3))) orelse return).*;
            _ = (Inheritance.jx(GDSettingsDialog.box(graphics, left, top, w, h, (if ((self.selected_Field == (i +% @as(i32, 1)))) accent else GDWeaponHud.DISABLED))) orelse return);
            _ = (Inheritance.jx(Inheritance.callStatic(GDSettingsDialog, "text", .{ graphics, (if ((Inheritance.cast(?*Slot, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.slots) orelse { Inheritance.raiseNull(); return; }), "get", .{ i })) orelse return)) orelse { Inheritance.raiseNull(); return; }).locked) Inheritance.toObject(String.literal("-")) else Inheritance.toObject((Inheritance.jx(String.valueOf((i +% @as(i32, 1)))) orelse return))), ((left +% @divTrunc(w, @as(i32, 2))) -% @as(i32, 4)), (top +% @divTrunc(h, @as(i32, 2))), (if ((self.selected_Field == (i +% @as(i32, 1)))) GDWeaponHud.PANEL else GDWeaponHud.TEXT) })) orelse return);
            }
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ color });
    }
    pub const Slot = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Slot";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        name: ?*String = null,
        magazine: i32 = 0,
        capacity: i32 = 0,
        reserve: i32 = 0,
        locked: bool = false,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.name, String.literal(""));
            
            
            
            
    }

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
        this.initFields();
    }
    };
};

