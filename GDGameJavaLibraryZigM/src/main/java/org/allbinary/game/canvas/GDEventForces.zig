// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
pub const GDEventForces = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDEventForces";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    motions: ?*WeakHashMap = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.motions, (Inheritance.jx(WeakHashMap.create()) orelse return));
    }

    pub fn create() *Self {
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
    

    pub fn setVelocity(self: *Self, layer: ?*GDGameLayer, x: f64, y: f64) void {
        const motion: ?*Motion = (Inheritance.jx(Motion.create()) orelse return);
        (motion orelse { Inheritance.raiseNull(); return; }).vx = x;
        (motion orelse { Inheritance.raiseNull(); return; }).vy = y;
        _ = Inheritance.cast(?*Motion, Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "put", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), motion }));
    }
    

    pub fn add(self: *Self, layer: ?*GDGameLayer, degrees: f64, speed_: f64) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) {
            _ = Inheritance.cast(?*Motion, (Inheritance.jx(jcall_N66324: { const jcall_N66324_jo = JavaRc.rd(self.motions); const jcall_N66324_ja = .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), (Inheritance.jx(Motion.create()) orelse return) }; break :jcall_N66324 Inheritance.call((jcall_N66324_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N66324_ja); }) orelse return));
        }
        const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)));
        (motion orelse { Inheritance.raiseNull(); return; }).vx = ((motion orelse { Inheritance.raiseNull(); return; }).vx + (@cos(std.math.degreesToRadians(degrees)) * speed_));
        (motion orelse { Inheritance.raiseNull(); return; }).vy = ((motion orelse { Inheritance.raiseNull(); return; }).vy + (@sin(std.math.degreesToRadians(degrees)) * speed_));
    }
    

    pub fn speed(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_3 = f64;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_3))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_3))));
        return Inheritance.callStatic(Math, "hypot", .{ (motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).vx, (motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).vy });
    }
    

    pub fn angle(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_4 = f64;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_4))) {
            return @as(f64, @floatFromInt((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).ForceAngle()));
        }
        const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_4))));
        return Inheritance.floatRemainder(f64, ((@as(f64, @floatFromInt(@as(i32, 360))) + std.math.radiansToDegrees(std.math.atan2((motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).vy, (motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).vx)))), @as(f64, @floatFromInt(@as(i32, 360))));
    }
    

    pub fn reflectNormal(self: *Self, layer: ?*GDGameLayer, nx: f64, ny: f64) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) {
            return;
        }
        const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)));
        const dot: f64 = (((motion orelse { Inheritance.raiseNull(); return; }).vx * nx) + ((motion orelse { Inheritance.raiseNull(); return; }).vy * ny));
        if ((dot >= @as(f64, @floatFromInt(@as(i32, 0))))) {
            return;
        }
        (motion orelse { Inheritance.raiseNull(); return; }).vx = ((motion orelse { Inheritance.raiseNull(); return; }).vx - ((@as(f64, @floatFromInt(@as(i32, 2))) * dot) * nx));
        (motion orelse { Inheritance.raiseNull(); return; }).vy = ((motion orelse { Inheritance.raiseNull(); return; }).vy - ((@as(f64, @floatFromInt(@as(i32, 2))) * dot) * ny));
        (motion orelse { Inheritance.raiseNull(); return; }).xFraction = @as(f64, @floatFromInt(@as(i32, 0)));
        (motion orelse { Inheritance.raiseNull(); return; }).yFraction = @as(f64, @floatFromInt(@as(i32, 0)));
    }
    

    pub fn reflect(self: *Self, layer: ?*GDGameLayer, horizontal: bool, sign: i32) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) {
            return;
        }
        const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)));
        if (horizontal) {
            _ = value_N68396: { const value_N68396_jo = motion; const value_N68396_jv = (@as(f64, @floatFromInt(sign)) * Inheritance.abs((motion orelse { Inheritance.raiseNull(); return; }).vx)); Inheritance.fieldPointer((value_N68396_jo orelse { Inheritance.raiseNull(); return; }), "vx").* = value_N68396_jv; break :value_N68396 {}; };
            (motion orelse { Inheritance.raiseNull(); return; }).xFraction = @as(f64, @floatFromInt(@as(i32, 0)));
        } else {
            _ = value_N68255: { const value_N68255_jo = motion; const value_N68255_jv = (@as(f64, @floatFromInt(sign)) * Inheritance.abs((motion orelse { Inheritance.raiseNull(); return; }).vy)); Inheritance.fieldPointer((value_N68255_jo orelse { Inheritance.raiseNull(); return; }), "vy").* = value_N68255_jv; break :value_N68255 {}; };
            (motion orelse { Inheritance.raiseNull(); return; }).yFraction = @as(f64, @floatFromInt(@as(i32, 0)));
        }
    }
    

    pub fn stop(self: *Self, layer: ?*GDGameLayer) void {
        _ = Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "remove", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return));
        _ = (layer orelse { Inheritance.raiseNull(); return; }).StopForce();
    }
    

    // throws Exception
    pub fn impulse(self: *Self, layer: ?*GDGameLayer, degrees: f64, speed_: f64, elapsed: i64) void {
        if (((elapsed <= @as(i64, 0)) or (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
            return;
        }
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) {
            _ = Inheritance.cast(?*Motion, (Inheritance.jx(jcall_N68892: { const jcall_N68892_jo = JavaRc.rd(self.motions); const jcall_N68892_ja = .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), (Inheritance.jx(Motion.create()) orelse return) }; break :jcall_N68892 Inheritance.call((jcall_N68892_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N68892_ja); }) orelse return));
        }
        const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)));
        const distance: f64 = ((speed_ * @as(f64, @floatFromInt(elapsed))) / @as(f64, 1000.0));
        _ = self.advance(layer, motion, (@cos(std.math.degreesToRadians(degrees)) * distance), (@sin(std.math.degreesToRadians(degrees)) * distance), elapsed);
    }
    

    pub fn component(self: *Self, layer: ?*GDGameLayer, horizontal: bool, frame: i64) f64 {
        const JReturn_9 = f64;
        const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_9))));
        if (Object.isNull(motion)) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const base: f64 = (if (horizontal) (motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).vx else (motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).vy);
        if (((motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).impulseFrame != frame)) {
            return base;
        }
        return (base + ((if (horizontal) (motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).frameX else (motion orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).frameY)));
    }
    

    pub fn impulseXY(self: *Self, layer: ?*GDGameLayer, vx: f64, vy: f64, elapsed: i64) void {
        _ = self.moveBy(layer, ((vx * @as(f64, @floatFromInt(elapsed))) / @as(f64, 1000.0)), ((vy * @as(f64, @floatFromInt(elapsed))) / @as(f64, 1000.0)), elapsed);
    }
    

    pub fn impulseXY5(self: *Self, layer: ?*GDGameLayer, vx: f64, vy: f64, elapsed: i64, frame: i64) void {
        _ = (Inheritance.jx(self.impulseXY(layer, vx, vy, elapsed)) orelse return);
        const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)));
        if (((motion orelse { Inheritance.raiseNull(); return; }).impulseFrame != frame)) {
            (motion orelse { Inheritance.raiseNull(); return; }).frameX = @as(f64, @floatFromInt(@as(i32, 0)));
            (motion orelse { Inheritance.raiseNull(); return; }).frameY = @as(f64, @floatFromInt(@as(i32, 0)));
            (motion orelse { Inheritance.raiseNull(); return; }).impulseFrame = frame;
        }
        (motion orelse { Inheritance.raiseNull(); return; }).frameX = ((motion orelse { Inheritance.raiseNull(); return; }).frameX + vx);
        (motion orelse { Inheritance.raiseNull(); return; }).frameY = ((motion orelse { Inheritance.raiseNull(); return; }).frameY + vy);
    }
    

    pub fn moveBy(self: *Self, layer: ?*GDGameLayer, dx: f64, dy: f64, elapsed: i64) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) {
            _ = Inheritance.cast(?*Motion, (Inheritance.jx(jcall_N70755: { const jcall_N70755_jo = JavaRc.rd(self.motions); const jcall_N70755_ja = .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), (Inheritance.jx(Motion.create()) orelse return) }; break :jcall_N70755 Inheritance.call((jcall_N70755_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N70755_ja); }) orelse return));
        }
        _ = self.advance(layer, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)), dx, dy, elapsed);
    }
    

    // throws Exception
    pub fn rotate(self: *Self, layer: ?*GDGameLayer, degrees: f64) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) {
            _ = Inheritance.cast(?*Motion, (Inheritance.jx(jcall_N71124: { const jcall_N71124_jo = JavaRc.rd(self.motions); const jcall_N71124_ja = .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), (Inheritance.jx(Motion.create()) orelse return) }; break :jcall_N71124 Inheritance.call((jcall_N71124_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N71124_ja); }) orelse return));
        }
        const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)));
        (motion orelse { Inheritance.raiseNull(); return; }).angleFraction = ((motion orelse { Inheritance.raiseNull(); return; }).angleFraction + degrees);
        const turn: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (motion orelse { Inheritance.raiseNull(); return; }).angleFraction));
        (motion orelse { Inheritance.raiseNull(); return; }).angleFraction = ((motion orelse { Inheritance.raiseNull(); return; }).angleFraction - @as(f64, @floatFromInt(turn)));
        if ((turn != @as(i32, 0))) {
            _ = (Inheritance.jx(jcall_N71488: { const jcall_N71488_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N71488_ja = .{ Inheritance.number(i16, ((@as(i32, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)) +% turn))), layer }; break :jcall_N71488 (jcall_N71488_jo orelse { Inheritance.raiseNull(); return; }).setAngle2(jcall_N71488_ja[0], jcall_N71488_ja[1]); }) orelse return);
        }
    }
    

    pub fn advance(self: *Self, layer: ?*GDGameLayer, motion: ?*Motion, x: f64, y: f64, elapsed: i64) void {
        _ = &self;
        (motion orelse { Inheritance.raiseNull(); return; }).xFraction = ((motion orelse { Inheritance.raiseNull(); return; }).xFraction + x);
        (motion orelse { Inheritance.raiseNull(); return; }).yFraction = ((motion orelse { Inheritance.raiseNull(); return; }).yFraction + y);
        const dx: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (motion orelse { Inheritance.raiseNull(); return; }).xFraction));
        const dy: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (motion orelse { Inheritance.raiseNull(); return; }).yFraction));
        (motion orelse { Inheritance.raiseNull(); return; }).xFraction = ((motion orelse { Inheritance.raiseNull(); return; }).xFraction - @as(f64, @floatFromInt(dx)));
        (motion orelse { Inheritance.raiseNull(); return; }).yFraction = ((motion orelse { Inheritance.raiseNull(); return; }).yFraction - @as(f64, @floatFromInt(dy)));
        _ = (Inheritance.jx(jcall_N72036: { const jcall_N72036_jo = layer; const jcall_N72036_ja = .{ ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% dx), ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% dy), (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N72036 (jcall_N72036_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N72036_ja[0], jcall_N72036_ja[1], jcall_N72036_ja[2]); }) orelse return);
        _ = (layer orelse { Inheritance.raiseNull(); return; }).updateGDObject(elapsed);
    }
    

    // throws Exception
    pub fn step(self: *Self, layers: ?*BasicArrayList, elapsed: i64) void {
        if ((elapsed <= @as(i64, 0))) {
            return;
        }
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N72389 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72389);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return) or (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
                continue;
            }
            const motion: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)));
            _ = (Inheritance.jx(self.advance(layer, motion, (((motion orelse { Inheritance.raiseNull(); return; }).vx * @as(f64, @floatFromInt(elapsed))) / @as(f64, 1000.0)), (((motion orelse { Inheritance.raiseNull(); return; }).vy * @as(f64, @floatFromInt(elapsed))) / @as(f64, 1000.0)), elapsed)) orelse return);
            }
        }
    }
    

    pub fn reset(self: *Self) void {
        _ = Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    pub const Motion = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Motion";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        vx: f64 = 0.0,
        vy: f64 = 0.0,
        xFraction: f64 = 0.0,
        yFraction: f64 = 0.0,
        angleFraction: f64 = 0.0,
        impulseFrame: i64 = 0,
        frameX: f64 = 0.0,
        frameY: f64 = 0.0,

    fn initFields(this: *Self1) void {
            
            
            
            
            
            this.impulseFrame = @as(i64, -1);
            
            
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

