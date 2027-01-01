// Generated Code Do Not Modify
// package org.allbinary.game.layout

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const Math = @import("java/lang/Math.zig").Math;

// Per-instance aiming and post-event movement from the Turret behavior. 
pub const GDTurret = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDTurret";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    name: ?*String = null,
    minimum: f64 = 0.0,
    maximum: f64 = 0.0,
    speedMax: f64 = 0.0,
    acceleration: f64 = 0.0,
    deceleration: f64 = 0.0,
    rotate: bool = false,
    origin: f64 = 0.0,
    angle_Field: f64 = 0.0,
    speed: f64 = 0.0,
    clockwise: bool = false,
    counterClockwise: bool = false,
    moved: bool = false,

    fn initFields(this: *Self) void {
        _ = this;
        
        
        
        
        
        
        
        
        
        
        
        
        
    }
    

    pub fn create7(name: ?*String, minimum: f64, maximum: f64, speedMax: f64, acceleration: f64, deceleration: f64, rotate: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit7(name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
        return this;
    }

    pub fn jinit7(this: *Self, name: ?*String, minimum: f64, maximum: f64, speedMax: f64, acceleration: f64, deceleration: f64, rotate: bool) void {
        _ = &this;
        this.initFields();
        JavaRc.store(&this.name, name);
        this.minimum = minimum;
        this.maximum = maximum;
        this.speedMax = speedMax;
        this.acceleration = acceleration;
        this.deceleration = deceleration;
        this.rotate = rotate;
        this.angle_Field = (Inheritance.jx(this.limit((((minimum + maximum)) / @as(f64, @floatFromInt(@as(i32, 2)))))) orelse return);
        this.origin = ((((minimum + maximum)) / @as(f64, @floatFromInt(@as(i32, 2)))) - @as(f64, @floatFromInt(@as(i32, 180))));
    }
    

    pub fn degrees(value: f64) f64 {
        return (value - (@as(f64, @floatFromInt(@as(i32, 360))) * @floor((value / @as(f64, @floatFromInt(@as(i32, 360)))))));
    }
    

    pub fn limit(self: *Self, value: f64) f64 {
        if ((self.minimum == self.maximum)) {
            return GDTurret.degrees(value);
        }
        if ((self.minimum < self.maximum)) {
            return Inheritance.larger(f64, self.minimum, Inheritance.smaller(f64, self.maximum, value));
        }
        return value;
    }
    

    pub fn target(self: *Self, anyType: ?*GDObject, x: f64, y: f64) f64 {
        const JReturn_4 = f64;
        const direction: f64 = std.math.radiansToDegrees(std.math.atan2((y - @as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).Y()) orelse return Inheritance.none(JReturn_4))))), (x - @as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).X()) orelse return Inheritance.none(JReturn_4)))))));
        return (self.origin + (Inheritance.jx(GDTurret.degrees((direction - self.origin))) orelse return Inheritance.none(JReturn_4)));
    }
    

    pub fn angle(self: *Self) f64 {
        return self.angle_Field;
    }
    

    pub fn moving(self: *Self) bool {
        return self.moved;
    }
    

    pub fn moveClockwise(self: *Self) void {
        self.clockwise = true;
    }
    

    pub fn moveCounterClockwise(self: *Self) void {
        self.counterClockwise = true;
    }
    

    pub fn moveToward(self: *Self, anyType: ?*GDObject, x: f64, y: f64, margin: f64) void {
        const target_: f64 = (Inheritance.jx(self.target(anyType, x, y)) orelse return);
        if ((self.minimum < self.maximum)) {
            if ((self.angle_Field > (target_ + margin))) {
                _ = (Inheritance.jx(self.moveCounterClockwise()) orelse return);
            }
            if ((self.angle_Field < (target_ - margin))) {
                _ = (Inheritance.jx(self.moveClockwise()) orelse return);
            }
        } else if ((self.minimum == self.maximum)) {
            if (((Inheritance.jx(GDTurret.degrees(((@as(f64, @floatFromInt(@as(i32, 180))) + target_) - self.angle_Field))) orelse return) < (@as(f64, @floatFromInt(@as(i32, 180))) - margin))) {
                _ = (Inheritance.jx(self.moveCounterClockwise()) orelse return);
            }
            if (((Inheritance.jx(GDTurret.degrees(((@as(f64, @floatFromInt(@as(i32, 180))) + self.angle_Field) - target_))) orelse return) < (@as(f64, @floatFromInt(@as(i32, 180))) - margin))) {
                _ = (Inheritance.jx(self.moveClockwise()) orelse return);
            }
        }
    }
    

    pub fn aimToward(self: *Self, layer: ?*GDGameLayer, x: f64, y: f64) void {
        _ = self.aim(layer, (Inheritance.jx(self.target(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), x, y)) orelse return));
    }
    

    pub fn aim(self: *Self, layer: ?*GDGameLayer, value: f64) void {
        self.angle_Field = (Inheritance.jx(self.limit(value)) orelse return);
        if (self.rotate) {
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).setAngle2(Inheritance.number(i16, Inheritance.toInteger(i32, self.angle_Field)), layer)) orelse return);
        }
    }
    

    pub fn step(self: *Self, layer: ?*GDGameLayer, elapsedMillis: i64) void {
        const seconds: f64 = (@as(f64, @floatFromInt(elapsedMillis)) / @as(f64, 1000.0));
        if ((self.clockwise == self.counterClockwise)) {
            if ((self.speed > @as(f64, @floatFromInt(@as(i32, 0))))) {
                self.speed = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (self.speed - (self.deceleration * seconds)));
            } else if ((self.speed < @as(f64, @floatFromInt(@as(i32, 0))))) {
                self.speed = Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 0))), (self.speed + (self.deceleration * seconds)));
            }
        } else {
            self.speed = (self.speed + (((if (self.clockwise) self.acceleration else (-self.acceleration))) * seconds));
            self.speed = Inheritance.larger(f64, (-self.speedMax), Inheritance.smaller(f64, self.speedMax, self.speed));
        }
        _ = (Inheritance.jx(self.aim(layer, (self.angle_Field + (self.speed * seconds)))) orelse return);
        self.moved = (self.speed != @as(f64, @floatFromInt(@as(i32, 0))));
        self.clockwise = false;
        self.counterClockwise = false;
    }
};

