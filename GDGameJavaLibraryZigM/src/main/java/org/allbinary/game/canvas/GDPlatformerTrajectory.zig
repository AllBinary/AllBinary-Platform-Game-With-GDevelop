// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Math = @import("java/lang/Math.zig").Math;

// PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
pub const GDPlatformerTrajectory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDPlatformerTrajectory";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    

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
    }
    

    pub fn jumpY(time: f64, sustain: f64, speed: f64, gravity: f64, maxFall: f64) f64 {
        if ((gravity <= @as(f64, @floatFromInt(@as(i32, 0))))) {
            return ((-speed) * time);
        }
        const fallTime: f64 = Inheritance.smaller(f64, time, (maxFall / gravity));
        const falling: f64 = ((((gravity * fallTime) * fallTime) / @as(f64, @floatFromInt(@as(i32, 2)))) + (maxFall * ((time - fallTime))));
        const held: f64 = Inheritance.smaller(f64, time, sustain);
        const decay: f64 = Inheritance.smaller(f64, (time - held), (speed / gravity));
        return ((falling - (speed * ((held + decay)))) + (((gravity * decay) * decay) / @as(f64, @floatFromInt(@as(i32, 2)))));
    }
    

    pub fn peakTime(sustain: f64, speed: f64, gravity: f64, maxFall: f64) f64 {
        if ((gravity <= @as(f64, @floatFromInt(@as(i32, 0))))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if ((speed <= Inheritance.smaller(f64, maxFall, (gravity * sustain)))) {
            return (speed / gravity);
        }
        const peak: f64 = (((sustain + (speed / gravity))) / @as(f64, @floatFromInt(@as(i32, 2))));
        if ((peak <= (maxFall / gravity))) {
            return peak;
        }
        return (sustain + (((speed - maxFall)) / gravity));
    }
    

    pub fn speedForHeight(height: f64, sustain: f64, gravity: f64, maxFall: f64) f64 {
        if ((gravity <= @as(f64, @floatFromInt(@as(i32, 0))))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const energy: f64 = ((@as(f64, @floatFromInt(@as(i32, 2))) * Inheritance.abs(height)) * gravity);
        const heldSpeed: f64 = @sqrt(energy);
        const change: f64 = (gravity * sustain);
        if ((heldSpeed <= Inheritance.smaller(f64, change, maxFall))) {
            return heldSpeed;
        }
        const common: f64 = @sqrt((@as(f64, @floatFromInt(@as(i32, 2))) * (((change * change) + energy))));
        if ((common <= (@as(f64, @floatFromInt(@as(i32, 2))) * maxFall))) {
            return (common - change);
        }
        return ((maxFall - change) + @sqrt(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (((change * change) + energy) - (maxFall * maxFall)))));
    }
    

    pub fn crossingTime(y: f64, descending: bool, sustain: f64, speed: f64, gravity: f64, maxFall: f64) f64 {
        const JReturn_5 = f64;
        if (((gravity <= @as(f64, @floatFromInt(@as(i32, 0)))) or (maxFall <= @as(f64, @floatFromInt(@as(i32, 0)))))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const peak: f64 = (Inheritance.jx(GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall)) orelse return Inheritance.none(JReturn_5));
        if ((y <= (Inheritance.jx(GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall)) orelse return Inheritance.none(JReturn_5)))) {
            return peak;
        }
        if ((!descending and (y >= @as(f64, @floatFromInt(@as(i32, 0)))))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        var left: f64 = (if (descending) peak else @as(f64, @floatFromInt(@as(i32, 0))));
        var right: f64 = (if (descending) Inheritance.larger(f64, (sustain + (speed / gravity)), (maxFall / gravity)) else peak);
        if (descending) {
            const terminalY: f64 = (Inheritance.jx(GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall)) orelse return Inheritance.none(JReturn_5));
            if ((y >= terminalY)) {
                return (right + (((y - terminalY)) / maxFall));
            }
        }
        {
            var i: i32 = 0;
            while ((i < @as(i32, 48))) : (i +%= 1) {
            const jrcl_N68550 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68550);
            const middle: f64 = (((left + right)) / @as(f64, @floatFromInt(@as(i32, 2))));
            if (((((Inheritance.jx(GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall)) orelse return Inheritance.none(JReturn_5)) < y)) == descending)) {
                left = middle;
            } else {
                right = middle;
            }
            }
        }
        return (((left + right)) / @as(f64, @floatFromInt(@as(i32, 2))));
    }
};

