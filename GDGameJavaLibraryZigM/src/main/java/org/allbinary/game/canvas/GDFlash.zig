// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// One running flash per behavior and object, advanced in layer time. 
pub const GDFlash = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDFlash";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    kind: ?*String = null,
    halfPeriod: f64 = 0.0,
    elapsed: i64 = 0,
    duration: i64 = 0,
    running_Field: bool = false,
    original: bool = false,
    opacity: f32 = 0.0,
    target: f64 = 0.0,
    color: ?*BasicColor = null,
    tint: ?*BasicColor = null,
    effect: ?*String = null,

    fn initFields(this: *Self) void {
        
        
        
        
        
        
        
        
        
        
        JavaRc.store(&this.effect, String.literal(""));
    }
    

    pub fn create2(kind: ?*String, period_: f64) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(kind, period_);
        return this;
    }

    pub fn jinit2(this: *Self, kind: ?*String, period_: f64) void {
        _ = &this;
        this.initFields();
        JavaRc.store(&this.kind, kind);
        this.halfPeriod = period_;
    }
    

    pub fn running(self: *Self) bool {
        return self.running_Field;
    }
    

    pub fn period(self: *Self) f64 {
        return self.halfPeriod;
    }
    

    pub fn period1(self: *Self, seconds: f64) void {
        self.halfPeriod = Inheritance.larger(f64, @as(f64, 0.001), seconds);
    }
    

    // throws Exception
    pub fn start(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState, seconds: f64, tint: ?*BasicColor, target: f64, effect: ?*String) void {
        if ((self.running_Field and !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.effect) orelse { Inheritance.raiseNull(); return; }), "equals", .{ effect })) orelse return))) {
            _ = (Inheritance.jx(self.stop(layer, state)) orelse return);
        }
        if (!self.running_Field) {
            JavaRc.store(&self.color, Inheritance.upcast(@TypeOf(self.color), Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "basicColor").*));
            self.opacity = (Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).opacity;
            self.original = (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.kind) orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("FlashEffect") })) orelse return)) Inheritance.upcast(@TypeOf(self.original), (Inheritance.jx((if (Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "effects", .{ layer })) orelse return) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ effect, String.literal("false") })) orelse return))) |value_N66653| std.ascii.eqlIgnoreCase(value_N66653.bytes, "true") else false)) orelse return)) else Inheritance.upcast(@TypeOf(self.original), (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return)));
            self.running_Field = true;
            self.elapsed = 0;
        }
        JavaRc.store(&self.tint, tint);
        JavaRc.store(&self.effect, effect);
        self.target = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 255))), target));
        self.duration = (if ((seconds > @as(f64, @floatFromInt(@as(i32, 0))))) (self.elapsed +% Inheritance.larger(i64, @as(i64, @as(i64, 1)), Inheritance.rounded(i64, (seconds * @as(f64, @floatFromInt(@as(i32, 1000))))))) else 0);
        _ = self.step(layer, state, 0);
    }
    

    // throws Exception
    pub fn stop(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState) void {
        if (self.running_Field) {
            self.running_Field = false;
            _ = (Inheritance.jx(self.apply(layer, state, false, @as(f64, @floatFromInt(@as(i32, 0))))) orelse return);
        }
    }
    

    // throws Exception
    pub fn step(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState, delta: i64) void {
        if (!self.running_Field) {
            return;
        }
        self.elapsed = (self.elapsed +% delta);
        if (((self.duration > @as(i64, 0)) and (self.elapsed >= self.duration))) {
            _ = (Inheritance.jx(self.stop(layer, state)) orelse return);
            return;
        }
        const phase: f64 = Inheritance.floatRemainder(f64, (@as(f64, @floatFromInt(self.elapsed)) / Inheritance.larger(f64, @as(f64, 1.0), (@as(f64, @floatFromInt(@as(i32, 1000))) * self.halfPeriod))), @as(f64, @floatFromInt(@as(i32, 2))));
        const t: f64 = (if ((phase <= @as(f64, @floatFromInt(@as(i32, 1))))) phase else (@as(f64, @floatFromInt(@as(i32, 2))) - phase));
        const ease: f64 = (if ((t < @as(f64, 0.5))) (((@as(f64, @floatFromInt(@as(i32, 4))) * t) * t) * t) else (@as(f64, @floatFromInt(@as(i32, 1))) - (((@as(f64, @floatFromInt(@as(i32, 4))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t))) * ((@as(f64, @floatFromInt(@as(i32, 1))) - t)))));
        _ = self.apply(layer, state, (phase < @as(f64, @floatFromInt(@as(i32, 1)))), ease);
    }
    

    // throws Exception
    pub fn apply(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState, on: bool, ease: f64) void {
        {
            const jselector_9 = JavaRc.rd(self.kind);
            const jcase_9: usize = if (Object.equals(Object.of(jselector_9), String.literal("Flash"))) 0 else if (Object.equals(Object.of(jselector_9), String.literal("FlashColor"))) 1 else if (Object.equals(Object.of(jselector_9), String.literal("FlashOpacity"))) 2 else if (Object.equals(Object.of(jselector_9), String.literal("FlashEffect"))) 3 else 4;
            if (jcase_9 == 0) {
                _ = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "setVisible", .{ (on != self.original) })) orelse return);
                
            }
            if (jcase_9 == 1) {
                JavaRc.store(&Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "basicColor").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "basicColor").*), (if (on) JavaRc.rd(self.tint) else JavaRc.rd(self.color))));
                _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).setBasicColor(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "basicColor").*))) orelse return);
                
            }
            if (jcase_9 == 2) {
                (JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).opacity = @as(f32, @floatCast(((@as(f64, @floatCast(self.opacity)) + (((self.target - @as(f64, @floatCast(self.opacity)))) * ease)))));
                _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).updateGDObject(0)) orelse return);
                
            }
            if (jcase_9 == 3) {
                _ = Inheritance.cast(?*String, (Inheritance.jx(jcall_N68948: { const jcall_N68948_jo = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "effects", .{ layer })) orelse return); const jcall_N68948_ja = .{ JavaRc.rd(self.effect), (Inheritance.jx(String.valueOf((on != self.original))) orelse return) }; break :jcall_N68948 Inheritance.call((jcall_N68948_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N68948_ja); }) orelse return));
                
            }
        }
    }
};

