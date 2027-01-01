// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Vec2 = @import("org/jbox2d/common/Vec2.zig").Vec2;
const Joint = @import("org/jbox2d/dynamics/joints/Joint.zig").Joint;
const DistanceJoint = @import("org/jbox2d/dynamics/joints/DistanceJoint.zig").DistanceJoint;
const FrictionJoint = @import("org/jbox2d/dynamics/joints/FrictionJoint.zig").FrictionJoint;
const GearJoint = @import("org/jbox2d/dynamics/joints/GearJoint.zig").GearJoint;
const MouseJoint = @import("org/jbox2d/dynamics/joints/MouseJoint.zig").MouseJoint;
const PrismaticJoint = @import("org/jbox2d/dynamics/joints/PrismaticJoint.zig").PrismaticJoint;
const PulleyJoint = @import("org/jbox2d/dynamics/joints/PulleyJoint.zig").PulleyJoint;
const RevoluteJoint = @import("org/jbox2d/dynamics/joints/RevoluteJoint.zig").RevoluteJoint;
const RopeJoint = @import("org/jbox2d/dynamics/joints/RopeJoint.zig").RopeJoint;
const WeldJoint = @import("org/jbox2d/dynamics/joints/WeldJoint.zig").WeldJoint;
const WheelJoint = @import("org/jbox2d/dynamics/joints/WheelJoint.zig").WheelJoint;
const Integer = @import("java/lang/Integer.zig").Integer;
const Double = @import("java/lang/Double.zig").Double;
const Math = @import("java/lang/Math.zig").Math;

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
pub const GDPhysicsJointSettings = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDPhysicsJointSettings";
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
    

    pub fn axisAngle(axis: ?*Vec2) f64 {
        const JReturn_1 = f64;
        return std.math.radiansToDegrees(std.math.atan2(@as(f64, @floatCast(Inheritance.fieldPointer((axis orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "y").*)), @as(f64, @floatCast(Inheritance.fieldPointer((axis orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "x").*))));
    }
    

    pub fn id(joints: ?*HashMap, joint: ?*Joint) i32 {
        const JReturn_2 = i32;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Integer, (Inheritance.jx(Inheritance.call((joints orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "keySet", .{  })) orelse return Inheritance.none(JReturn_2)))) orelse return Inheritance.none(JReturn_2))) |key| {
            const jrcl_N66126 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66126);
            _ = JavaRc.rd(key);
            if (Object.same(joint, Inheritance.cast(?*Joint, (Inheritance.jx(Inheritance.call((joints orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "get", .{ key })) orelse return Inheritance.none(JReturn_2))))) {
                return (Inheritance.unboxed(i32, key) orelse return Inheritance.none(JReturn_2));
            }
        }
        return 0;
    }
    

    pub fn read(joints: ?*HashMap, joint: ?*Joint, property: ?*String, scale: f32, inverseDt: f32) f64 {
        const JReturn_4 = f64;
        @setEvalBranchQuota(5152);
        if (Object.instanceOf(Object.of(joint), DistanceJoint)) {
            const current: ?*DistanceJoint = Inheritance.upcast(?*DistanceJoint, (Inheritance.jx(Inheritance.cast(?*DistanceJoint, joint)) orelse return Inheritance.none(JReturn_4)));
            if ((Inheritance.jx(Inheritance.call(String.literal("DistanceJointDampingRatio").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getDampingRatio()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("DistanceJointFrequency").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getFrequency()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("DistanceJointLength").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getLength()) orelse return Inheritance.none(JReturn_4)) * scale)));
            }
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (Object.instanceOf(Object.of(joint), RevoluteJoint)) {
            const current: ?*RevoluteJoint = Inheritance.upcast(?*RevoluteJoint, (Inheritance.jx(Inheritance.cast(?*RevoluteJoint, joint)) orelse return Inheritance.none(JReturn_4)));
            if ((Inheritance.jx(Inheritance.call(String.literal("RevoluteJointReferenceAngle").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return std.math.radiansToDegrees(@as(f64, @floatCast((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getReferenceAngle()) orelse return Inheritance.none(JReturn_4)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("RevoluteJointAngle").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return std.math.radiansToDegrees(@as(f64, @floatCast((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getJointAngle()) orelse return Inheritance.none(JReturn_4)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("RevoluteJointSpeed").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return std.math.radiansToDegrees(@as(f64, @floatCast((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getJointSpeed()) orelse return Inheritance.none(JReturn_4)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("RevoluteJointMinAngle").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return std.math.radiansToDegrees(@as(f64, @floatCast((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getLowerLimit()) orelse return Inheritance.none(JReturn_4)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("RevoluteJointMaxAngle").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return std.math.radiansToDegrees(@as(f64, @floatCast((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getUpperLimit()) orelse return Inheritance.none(JReturn_4)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("RevoluteJointMaxMotorTorque").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMaxMotorTorque()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("RevoluteJointMotorTorque").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMotorTorque(inverseDt)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("RevoluteJointMotorSpeed").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return std.math.radiansToDegrees(@as(f64, @floatCast((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMotorSpeed()) orelse return Inheritance.none(JReturn_4)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("RevoluteJointMotorEnabled").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatFromInt((if ((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).isMotorEnabled()) orelse return Inheritance.none(JReturn_4))) @as(i32, 1) else 0)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("RevoluteJointLimitsEnabled").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatFromInt((if ((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).isLimitEnabled()) orelse return Inheritance.none(JReturn_4))) @as(i32, 1) else 0)));
            }
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (Object.instanceOf(Object.of(joint), PrismaticJoint)) {
            const current: ?*PrismaticJoint = Inheritance.upcast(?*PrismaticJoint, (Inheritance.jx(Inheritance.cast(?*PrismaticJoint, joint)) orelse return Inheritance.none(JReturn_4)));
            if ((Inheritance.jx(Inheritance.call(String.literal("PrismaticJointAxisAngle").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return GDPhysicsJointSettings.axisAngle((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getLocalAxisA()) orelse return Inheritance.none(JReturn_4)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PrismaticJointSpeed").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getJointSpeed()) orelse return Inheritance.none(JReturn_4)) * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PrismaticJointTranslation").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getJointTranslation()) orelse return Inheritance.none(JReturn_4)) * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PrismaticJointReferenceAngle").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return std.math.radiansToDegrees(@as(f64, @floatCast((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getReferenceAngle()) orelse return Inheritance.none(JReturn_4)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PrismaticJointMinTranslation").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getLowerLimit()) orelse return Inheritance.none(JReturn_4)) * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PrismaticJointMaxTranslation").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getUpperLimit()) orelse return Inheritance.none(JReturn_4)) * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PrismaticJointMotorForce").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMotorForce(inverseDt)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PrismaticJointMotorSpeed").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMotorSpeed()) orelse return Inheritance.none(JReturn_4)) * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PrismaticJointMaxMotorForce").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMaxMotorForce()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PrismaticJointMotorEnabled").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatFromInt((if ((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).isMotorEnabled()) orelse return Inheritance.none(JReturn_4))) @as(i32, 1) else 0)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PrismaticJointLimitsEnabled").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatFromInt((if ((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).isLimitEnabled()) orelse return Inheritance.none(JReturn_4))) @as(i32, 1) else 0)));
            }
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (Object.instanceOf(Object.of(joint), PulleyJoint)) {
            const current: ?*PulleyJoint = Inheritance.upcast(?*PulleyJoint, (Inheritance.jx(Inheritance.cast(?*PulleyJoint, joint)) orelse return Inheritance.none(JReturn_4)));
            if ((Inheritance.jx(Inheritance.call(String.literal("PulleyJointFirstLength").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getLengthA()) orelse return Inheritance.none(JReturn_4)) * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PulleyJointSecondLength").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getLengthB()) orelse return Inheritance.none(JReturn_4)) * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PulleyJointFirstGroundAnchorX").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((Inheritance.fieldPointer(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getGroundAnchorA()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "x").* * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PulleyJointFirstGroundAnchorY").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((Inheritance.fieldPointer(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getGroundAnchorA()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "y").* * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PulleyJointSecondGroundAnchorX").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((Inheritance.fieldPointer(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getGroundAnchorB()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "x").* * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PulleyJointSecondGroundAnchorY").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((Inheritance.fieldPointer(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getGroundAnchorB()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "y").* * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("PulleyJointRatio").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getRatio()));
            }
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (Object.instanceOf(Object.of(joint), GearJoint)) {
            const current: ?*GearJoint = Inheritance.upcast(?*GearJoint, (Inheritance.jx(Inheritance.cast(?*GearJoint, joint)) orelse return Inheritance.none(JReturn_4)));
            if ((Inheritance.jx(Inheritance.call(String.literal("GearJointRatio").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getRatio()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("GearJointFirstJoint").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatFromInt(GDPhysicsJointSettings.id(joints, (Inheritance.jx(Inheritance.call((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getJoint1", .{  })) orelse return Inheritance.none(JReturn_4)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("GearJointSecondJoint").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatFromInt(GDPhysicsJointSettings.id(joints, (Inheritance.jx(Inheritance.call((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getJoint2", .{  })) orelse return Inheritance.none(JReturn_4)))));
            }
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (Object.instanceOf(Object.of(joint), MouseJoint)) {
            const current: ?*MouseJoint = Inheritance.upcast(?*MouseJoint, (Inheritance.jx(Inheritance.cast(?*MouseJoint, joint)) orelse return Inheritance.none(JReturn_4)));
            if ((Inheritance.jx(Inheritance.call(String.literal("MouseJointTargetX").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((Inheritance.fieldPointer(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getTarget()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "x").* * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("MouseJointTargetY").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((Inheritance.fieldPointer(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getTarget()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "y").* * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("MouseJointMaxForce").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMaxForce()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("MouseJointFrequency").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getFrequency()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("MouseJointDampingRatio").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getDampingRatio()));
            }
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (Object.instanceOf(Object.of(joint), WheelJoint)) {
            const current: ?*WheelJoint = Inheritance.upcast(?*WheelJoint, (Inheritance.jx(Inheritance.cast(?*WheelJoint, joint)) orelse return Inheritance.none(JReturn_4)));
            if ((Inheritance.jx(Inheritance.call(String.literal("WheelJointAxisAngle").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return GDPhysicsJointSettings.axisAngle((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getLocalAxisA()) orelse return Inheritance.none(JReturn_4)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("WheelJointTranslation").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getJointTranslation()) orelse return Inheritance.none(JReturn_4)) * scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("WheelJointSpeed").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return std.math.radiansToDegrees(@as(f64, @floatCast((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getJointSpeed()) orelse return Inheritance.none(JReturn_4)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("WheelJointMaxMotorTorque").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMaxMotorTorque()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("WheelJointMotorTorque").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMotorTorque(inverseDt)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("WheelJointMotorSpeed").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return std.math.radiansToDegrees(@as(f64, @floatCast((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMotorSpeed()) orelse return Inheritance.none(JReturn_4)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("WheelJointFrequency").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getSpringFrequencyHz()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("WheelJointDampingRatio").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getSpringDampingRatio()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("WheelJointMotorEnabled").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatFromInt((if ((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).isMotorEnabled()) orelse return Inheritance.none(JReturn_4))) @as(i32, 1) else 0)));
            }
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (Object.instanceOf(Object.of(joint), FrictionJoint)) {
            const current: ?*FrictionJoint = Inheritance.upcast(?*FrictionJoint, (Inheritance.jx(Inheritance.cast(?*FrictionJoint, joint)) orelse return Inheritance.none(JReturn_4)));
            if ((Inheritance.jx(Inheritance.call(String.literal("FrictionJointMaxForce").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMaxForce()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("FrictionJointMaxTorque").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMaxTorque()));
            }
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (Object.instanceOf(Object.of(joint), RopeJoint)) {
            const current: ?*RopeJoint = Inheritance.upcast(?*RopeJoint, (Inheritance.jx(Inheritance.cast(?*RopeJoint, joint)) orelse return Inheritance.none(JReturn_4)));
            if ((Inheritance.jx(Inheritance.call(String.literal("RopeJointMaxLength").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast(((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getMaxLength()) orelse return Inheritance.none(JReturn_4)) * scale)));
            }
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (Object.instanceOf(Object.of(joint), WeldJoint)) {
            const current: ?*WeldJoint = Inheritance.upcast(?*WeldJoint, (Inheritance.jx(Inheritance.cast(?*WeldJoint, joint)) orelse return Inheritance.none(JReturn_4)));
            if ((Inheritance.jx(Inheritance.call(String.literal("WeldJointReferenceAngle").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return std.math.radiansToDegrees(@as(f64, @floatCast((Inheritance.jx((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getReferenceAngle()) orelse return Inheritance.none(JReturn_4)))));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("WeldJointFrequency").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getFrequency()));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("WeldJointDampingRatio").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_4))) {
                return @as(f64, @floatCast((current orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getDampingRatio()));
            }
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        return @as(f64, @floatFromInt(@as(i32, 0)));
    }
    

    pub fn update(joint: ?*Joint, property: ?*String, value: f64, scale: f32) void {
        if (((Inheritance.jx(std.math.isNan(value)) orelse return) or (Inheritance.jx(std.math.isInf(value)) orelse return))) {
            return;
        }
        const v: f32 = @as(f32, @floatCast(value));
        if (Object.instanceOf(Object.of(joint), DistanceJoint)) {
            const target: ?*DistanceJoint = Inheritance.upcast(?*DistanceJoint, (Inheritance.jx(Inheritance.cast(?*DistanceJoint, joint)) orelse return));
            if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("DistanceJointLength") })) orelse return) and (v > @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setLength((v / scale))) orelse return);
            } else if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("DistanceJointFrequency") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setFrequency(v)) orelse return);
            } else if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("DistanceJointDampingRatio") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setDampingRatio(v)) orelse return);
            }
        } else if (Object.instanceOf(Object.of(joint), RevoluteJoint)) {
            const target: ?*RevoluteJoint = Inheritance.upcast(?*RevoluteJoint, (Inheritance.jx(Inheritance.cast(?*RevoluteJoint, joint)) orelse return));
            if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("RevoluteJointMaxMotorTorque") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setMaxMotorTorque(v)) orelse return);
            } else if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("RevoluteJointMotorSpeed") })) orelse return)) {
                _ = (Inheritance.jx(jcall_N75083: { const jcall_N75083_jo = target; const jcall_N75083_ja = .{ @as(f32, @floatCast(std.math.degreesToRadians(value))) }; break :jcall_N75083 (jcall_N75083_jo orelse { Inheritance.raiseNull(); return; }).setMotorSpeed(jcall_N75083_ja[0]); }) orelse return);
            }
        } else if (Object.instanceOf(Object.of(joint), PrismaticJoint)) {
            const target: ?*PrismaticJoint = Inheritance.upcast(?*PrismaticJoint, (Inheritance.jx(Inheritance.cast(?*PrismaticJoint, joint)) orelse return));
            if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("PrismaticJointMaxMotorForce") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setMaxMotorForce(v)) orelse return);
            } else if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("PrismaticJointMotorSpeed") })) orelse return)) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setMotorSpeed((v / scale))) orelse return);
            }
        } else if (Object.instanceOf(Object.of(joint), MouseJoint)) {
            const target: ?*MouseJoint = Inheritance.upcast(?*MouseJoint, (Inheritance.jx(Inheritance.cast(?*MouseJoint, joint)) orelse return));
            if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("MouseJointFrequency") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setFrequency(v)) orelse return);
            } else if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("MouseJointDampingRatio") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setDampingRatio(v)) orelse return);
            } else if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("MouseJointMaxForce") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setMaxForce(v)) orelse return);
            }
        } else if (Object.instanceOf(Object.of(joint), WheelJoint)) {
            const target: ?*WheelJoint = Inheritance.upcast(?*WheelJoint, (Inheritance.jx(Inheritance.cast(?*WheelJoint, joint)) orelse return));
            if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("WheelJointFrequency") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setSpringFrequencyHz(v)) orelse return);
            } else if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("WheelJointDampingRatio") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setSpringDampingRatio(v)) orelse return);
            } else if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("WheelJointMaxMotorTorque") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setMaxMotorTorque(v)) orelse return);
            } else if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("WheelJointMotorSpeed") })) orelse return)) {
                _ = (Inheritance.jx(jcall_N73973: { const jcall_N73973_jo = target; const jcall_N73973_ja = .{ @as(f32, @floatCast(std.math.degreesToRadians(value))) }; break :jcall_N73973 (jcall_N73973_jo orelse { Inheritance.raiseNull(); return; }).setMotorSpeed(jcall_N73973_ja[0]); }) orelse return);
            }
        } else if (Object.instanceOf(Object.of(joint), WeldJoint)) {
            const target: ?*WeldJoint = Inheritance.upcast(?*WeldJoint, (Inheritance.jx(Inheritance.cast(?*WeldJoint, joint)) orelse return));
            if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("WeldJointFrequency") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setFrequency(v)) orelse return);
            } else if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("WeldJointDampingRatio") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setDampingRatio(v)) orelse return);
            }
        } else if (Object.instanceOf(Object.of(joint), FrictionJoint)) {
            const target: ?*FrictionJoint = Inheritance.upcast(?*FrictionJoint, (Inheritance.jx(Inheritance.cast(?*FrictionJoint, joint)) orelse return));
            if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("FrictionJointMaxTorque") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setMaxTorque(v)) orelse return);
            } else if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("FrictionJointMaxForce") })) orelse return) and (v >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return; }).setMaxForce(v)) orelse return);
            }
        } else if ((Object.instanceOf(Object.of(joint), GearJoint) and (Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("GearJointRatio") })) orelse return))) {
            _ = (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*GearJoint, joint)) orelse return)) orelse { Inheritance.raiseNull(); return; }).setRatio(v)) orelse return);
        } else if (((Object.instanceOf(Object.of(joint), RopeJoint) and (Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("RopeJointMaxLength") })) orelse return)) and (v > @as(f32, @floatFromInt(@as(i32, 0)))))) {
            _ = (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*RopeJoint, joint)) orelse return)) orelse { Inheritance.raiseNull(); return; }).setMaxLength((v / scale))) orelse return);
        }
    }
};

