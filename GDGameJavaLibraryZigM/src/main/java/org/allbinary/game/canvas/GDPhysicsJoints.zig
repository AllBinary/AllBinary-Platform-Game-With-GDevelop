// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Vec2 = @import("org/jbox2d/common/Vec2.zig").Vec2;
const Body = @import("org/jbox2d/dynamics/Body.zig").Body;
const DistanceJointDef = @import("org/jbox2d/dynamics/joints/DistanceJointDef.zig").DistanceJointDef;
const FrictionJointDef = @import("org/jbox2d/dynamics/joints/FrictionJointDef.zig").FrictionJointDef;
const JointDef = @import("org/jbox2d/dynamics/joints/JointDef.zig").JointDef;
const PrismaticJointDef = @import("org/jbox2d/dynamics/joints/PrismaticJointDef.zig").PrismaticJointDef;
const PulleyJointDef = @import("org/jbox2d/dynamics/joints/PulleyJointDef.zig").PulleyJointDef;
const RevoluteJointDef = @import("org/jbox2d/dynamics/joints/RevoluteJointDef.zig").RevoluteJointDef;
const RopeJointDef = @import("org/jbox2d/dynamics/joints/RopeJointDef.zig").RopeJointDef;
const WeldJointDef = @import("org/jbox2d/dynamics/joints/WeldJointDef.zig").WeldJointDef;
const WheelJointDef = @import("org/jbox2d/dynamics/joints/WheelJointDef.zig").WheelJointDef;
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

// Build a constraint from the two independent world-space anchors supplied by Physics2. 
pub const GDPhysicsJoints = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDPhysicsJoints";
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
    

    pub fn enabled(value: ?*String) bool {
        const JReturn_2 = bool;
        return (((Inheritance.jx(Inheritance.call(String.literal("yes").?, "equalsIgnoreCase", .{ value })) orelse return Inheritance.none(JReturn_2)) or (Inheritance.jx(Inheritance.call(String.literal("1").?, "equals", .{ value })) orelse return Inheritance.none(JReturn_2))) or (Inheritance.jx((if (value) |value_N66012| std.ascii.eqlIgnoreCase(value_N66012.bytes, "true") else false)) orelse return Inheritance.none(JReturn_2)));
    }
    

    pub fn angle(degrees: f64) f32 {
        return @as(f32, @floatCast(std.math.degreesToRadians(degrees)));
    }
    

    pub fn axis(owner: ?*Body, degrees: f64) ?*Vec2 {
        const JReturn_4 = ?*Vec2;
        const angle_: f64 = (std.math.degreesToRadians(degrees) - @as(f64, @floatCast((Inheritance.jx((owner orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).getAngle()) orelse return Inheritance.none(JReturn_4)))));
        return Inheritance.upcast(?*Vec2, Vec2.of(@as(f32, @floatCast(@cos(angle_))), @as(f32, @floatCast(@sin(angle_)))));
    }
    

    // throws Exception
    pub fn position(action: ?*GDInstruction, index: i32, scale: f32) ?*Vec2 {
        const JReturn_5 = ?*Vec2;
        return Inheritance.upcast(?*Vec2, Vec2.of((@as(f32, @floatCast((Inheritance.jx((action orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).n(index)) orelse return Inheritance.none(JReturn_5)))) / scale), (@as(f32, @floatCast((Inheritance.jx((action orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).n((index +% @as(i32, 1)))) orelse return Inheritance.none(JReturn_5)))) / scale)));
    }
    

    // throws Exception
    pub fn create_Method(@"type": ?*String, a: ?*Body, b: ?*Body, data: ?*GDInstruction, scale: f32) ?*JointDef {
        const JReturn_6 = ?*JointDef;
        @setEvalBranchQuota(5952);
        const first: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx(GDPhysicsJoints.position(data, 2, scale)) orelse return Inheritance.none(JReturn_6)));
        const second: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx(GDPhysicsJoints.position(data, 5, scale)) orelse return Inheritance.none(JReturn_6)));
        const localA: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx((a orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).getLocalPoint(first)) orelse return Inheritance.none(JReturn_6)));
        const localB: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx((b orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).getLocalPoint(second)) orelse return Inheritance.none(JReturn_6)));
        var result: ?*JointDef = null;
        if ((Inheritance.jx(Inheritance.call(String.literal("Physics2::AddDistanceJoint").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_6))) {
            const distance: ?*DistanceJointDef = (Inheritance.jx(DistanceJointDef.create()) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((distance orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).initialize(a, b, first, second)) orelse return Inheritance.none(JReturn_6));
            if (((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(7)) orelse return Inheritance.none(JReturn_6)) > @as(f64, @floatFromInt(@as(i32, 0))))) {
                _ = value_N72433: { const value_N72433_jo = distance; const value_N72433_jv = (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(7)) orelse return Inheritance.none(JReturn_6)))) / scale); Inheritance.fieldPointer((value_N72433_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "length").* = value_N72433_jv; break :value_N72433 {}; };
            }
            _ = value_N72530: { const value_N72530_jo = distance; const value_N72530_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(8)) orelse return Inheritance.none(JReturn_6))))); Inheritance.fieldPointer((value_N72530_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "frequencyHz").* = value_N72530_jv; break :value_N72530 {}; };
            _ = value_N72638: { const value_N72638_jo = distance; const value_N72638_jv = (if (((Inheritance.jx(Inheritance.call(((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).p(9)) orelse return Inheritance.none(JReturn_6)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "length", .{  })) orelse return Inheritance.none(JReturn_6)) == @as(i32, 0))) @as(f32, @floatFromInt(@as(i32, 1))) else @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(9)) orelse return Inheritance.none(JReturn_6)))))); Inheritance.fieldPointer((value_N72638_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "dampingRatio").* = value_N72638_jv; break :value_N72638 {}; };
            result = Inheritance.upcast(@TypeOf(result), distance);
        } else if ((Inheritance.jx(Inheritance.call(String.literal("Physics2::AddRevoluteJointBetweenTwoBodies").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_6))) {
            const pivot: ?*RevoluteJointDef = (Inheritance.jx(RevoluteJointDef.create()) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((pivot orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorA").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localA)) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((pivot orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorB").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localB)) orelse return Inheritance.none(JReturn_6));
            _ = value_N71545: { const value_N71545_jo = pivot; const value_N71545_jv = (Inheritance.jx(GDPhysicsJoints.enabled((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).p(7)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N71545_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "enableLimit").* = value_N71545_jv; break :value_N71545 {}; };
            _ = value_N71638: { const value_N71638_jo = pivot; const value_N71638_jv = (Inheritance.jx(GDPhysicsJoints.angle((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(8)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N71638_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "referenceAngle").* = value_N71638_jv; break :value_N71638 {}; };
            _ = value_N71731: { const value_N71731_jo = pivot; const value_N71731_jv = (Inheritance.jx(GDPhysicsJoints.angle((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(9)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N71731_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "lowerAngle").* = value_N71731_jv; break :value_N71731 {}; };
            _ = value_N71824: { const value_N71824_jo = pivot; const value_N71824_jv = (Inheritance.jx(GDPhysicsJoints.angle((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(10)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N71824_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "upperAngle").* = value_N71824_jv; break :value_N71824 {}; };
            _ = value_N71917: { const value_N71917_jo = pivot; const value_N71917_jv = (Inheritance.jx(GDPhysicsJoints.enabled((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).p(11)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N71917_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "enableMotor").* = value_N71917_jv; break :value_N71917 {}; };
            _ = value_N72010: { const value_N72010_jo = pivot; const value_N72010_jv = (Inheritance.jx(GDPhysicsJoints.angle((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(12)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N72010_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "motorSpeed").* = value_N72010_jv; break :value_N72010 {}; };
            _ = value_N72103: { const value_N72103_jo = pivot; const value_N72103_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(13)) orelse return Inheritance.none(JReturn_6))))); Inheritance.fieldPointer((value_N72103_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "maxMotorTorque").* = value_N72103_jv; break :value_N72103 {}; };
            result = Inheritance.upcast(@TypeOf(result), pivot);
        } else if ((Inheritance.jx(Inheritance.call(String.literal("Physics2::AddPrismaticJoint").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_6))) {
            const slider: ?*PrismaticJointDef = (Inheritance.jx(PrismaticJointDef.create()) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((slider orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorA").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localA)) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((slider orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorB").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localB)) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx(jcall_N70561: { const jcall_N70561_jo = JavaRc.rd(Inheritance.fieldPointer((slider orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAxisA").*); const jcall_N70561_ja = .{ (Inheritance.jx(GDPhysicsJoints.axis(a, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(7)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)) }; break :jcall_N70561 (jcall_N70561_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(jcall_N70561_ja[0]); }) orelse return Inheritance.none(JReturn_6));
            _ = value_N70676: { const value_N70676_jo = slider; const value_N70676_jv = (Inheritance.jx(GDPhysicsJoints.angle((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(8)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N70676_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "referenceAngle").* = value_N70676_jv; break :value_N70676 {}; };
            _ = value_N70769: { const value_N70769_jo = slider; const value_N70769_jv = (Inheritance.jx(GDPhysicsJoints.enabled((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).p(9)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N70769_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "enableLimit").* = value_N70769_jv; break :value_N70769 {}; };
            _ = value_N70862: { const value_N70862_jo = slider; const value_N70862_jv = (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(10)) orelse return Inheritance.none(JReturn_6)))) / scale); Inheritance.fieldPointer((value_N70862_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "lowerTranslation").* = value_N70862_jv; break :value_N70862 {}; };
            _ = value_N70956: { const value_N70956_jo = slider; const value_N70956_jv = (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(11)) orelse return Inheritance.none(JReturn_6)))) / scale); Inheritance.fieldPointer((value_N70956_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "upperTranslation").* = value_N70956_jv; break :value_N70956 {}; };
            _ = value_N71050: { const value_N71050_jo = slider; const value_N71050_jv = (Inheritance.jx(GDPhysicsJoints.enabled((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).p(12)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N71050_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "enableMotor").* = value_N71050_jv; break :value_N71050 {}; };
            _ = value_N71143: { const value_N71143_jo = slider; const value_N71143_jv = (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(13)) orelse return Inheritance.none(JReturn_6)))) / scale); Inheritance.fieldPointer((value_N71143_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "motorSpeed").* = value_N71143_jv; break :value_N71143 {}; };
            _ = value_N71237: { const value_N71237_jo = slider; const value_N71237_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(14)) orelse return Inheritance.none(JReturn_6))))); Inheritance.fieldPointer((value_N71237_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "maxMotorForce").* = value_N71237_jv; break :value_N71237 {}; };
            result = Inheritance.upcast(@TypeOf(result), slider);
        } else if ((Inheritance.jx(Inheritance.call(String.literal("Physics2::AddPulleyJoint").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_6))) {
            const pulley: ?*PulleyJointDef = (Inheritance.jx(PulleyJointDef.create()) orelse return Inheritance.none(JReturn_6));
            const ratio: f32 = @as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(13)) orelse return Inheritance.none(JReturn_6))));
            _ = (Inheritance.jx(jcall_N69829: { const jcall_N69829_jo = pulley; const jcall_N69829_ja = .{ a, b, (Inheritance.jx(GDPhysicsJoints.position(data, 7, scale)) orelse return Inheritance.none(JReturn_6)), (Inheritance.jx(GDPhysicsJoints.position(data, 9, scale)) orelse return Inheritance.none(JReturn_6)), first, second, (if ((ratio > @as(f32, @floatFromInt(@as(i32, 0))))) ratio else @as(f32, @floatFromInt(@as(i32, 1)))) }; break :jcall_N69829 (jcall_N69829_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).initialize(jcall_N69829_ja[0], jcall_N69829_ja[1], jcall_N69829_ja[2], jcall_N69829_ja[3], jcall_N69829_ja[4], jcall_N69829_ja[5], jcall_N69829_ja[6]); }) orelse return Inheritance.none(JReturn_6));
            if (((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(11)) orelse return Inheritance.none(JReturn_6)) > @as(f64, @floatFromInt(@as(i32, 0))))) {
                _ = value_N70110: { const value_N70110_jo = pulley; const value_N70110_jv = (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(11)) orelse return Inheritance.none(JReturn_6)))) / scale); Inheritance.fieldPointer((value_N70110_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "lengthA").* = value_N70110_jv; break :value_N70110 {}; };
            }
            if (((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(12)) orelse return Inheritance.none(JReturn_6)) > @as(f64, @floatFromInt(@as(i32, 0))))) {
                _ = value_N70264: { const value_N70264_jo = pulley; const value_N70264_jv = (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(12)) orelse return Inheritance.none(JReturn_6)))) / scale); Inheritance.fieldPointer((value_N70264_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "lengthB").* = value_N70264_jv; break :value_N70264 {}; };
            }
            result = Inheritance.upcast(@TypeOf(result), pulley);
        } else if ((Inheritance.jx(Inheritance.call(String.literal("Physics2::AddWheelJoint").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_6))) {
            const wheel: ?*WheelJointDef = (Inheritance.jx(WheelJointDef.create()) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((wheel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorA").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localA)) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((wheel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorB").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localB)) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx(jcall_N69004: { const jcall_N69004_jo = JavaRc.rd(Inheritance.fieldPointer((wheel orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAxisA").*); const jcall_N69004_ja = .{ (Inheritance.jx(GDPhysicsJoints.axis(a, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(7)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)) }; break :jcall_N69004 (jcall_N69004_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(jcall_N69004_ja[0]); }) orelse return Inheritance.none(JReturn_6));
            _ = value_N69119: { const value_N69119_jo = wheel; const value_N69119_jv = (if (((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(8)) orelse return Inheritance.none(JReturn_6)) > @as(f64, @floatFromInt(@as(i32, 0))))) @as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(8)) orelse return Inheritance.none(JReturn_6)))) else @as(f32, @floatFromInt(@as(i32, 1)))); Inheritance.fieldPointer((value_N69119_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "frequencyHz").* = value_N69119_jv; break :value_N69119 {}; };
            _ = value_N69258: { const value_N69258_jo = wheel; const value_N69258_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(9)) orelse return Inheritance.none(JReturn_6))))); Inheritance.fieldPointer((value_N69258_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "dampingRatio").* = value_N69258_jv; break :value_N69258 {}; };
            _ = value_N69366: { const value_N69366_jo = wheel; const value_N69366_jv = (Inheritance.jx(GDPhysicsJoints.enabled((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).p(10)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N69366_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "enableMotor").* = value_N69366_jv; break :value_N69366 {}; };
            _ = value_N69459: { const value_N69459_jo = wheel; const value_N69459_jv = (Inheritance.jx(GDPhysicsJoints.angle((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(11)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N69459_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "motorSpeed").* = value_N69459_jv; break :value_N69459 {}; };
            _ = value_N69552: { const value_N69552_jo = wheel; const value_N69552_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(12)) orelse return Inheritance.none(JReturn_6))))); Inheritance.fieldPointer((value_N69552_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "maxMotorTorque").* = value_N69552_jv; break :value_N69552 {}; };
            result = Inheritance.upcast(@TypeOf(result), wheel);
        } else if ((Inheritance.jx(Inheritance.call(String.literal("Physics2::AddWeldJoint").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_6))) {
            const weld: ?*WeldJointDef = (Inheritance.jx(WeldJointDef.create()) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((weld orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorA").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localA)) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((weld orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorB").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localB)) orelse return Inheritance.none(JReturn_6));
            _ = value_N68464: { const value_N68464_jo = weld; const value_N68464_jv = (Inheritance.jx(GDPhysicsJoints.angle((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(7)) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N68464_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "referenceAngle").* = value_N68464_jv; break :value_N68464 {}; };
            _ = value_N68557: { const value_N68557_jo = weld; const value_N68557_jv = (if (((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(8)) orelse return Inheritance.none(JReturn_6)) > @as(f64, @floatFromInt(@as(i32, 0))))) @as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(8)) orelse return Inheritance.none(JReturn_6)))) else @as(f32, @floatFromInt(@as(i32, 1)))); Inheritance.fieldPointer((value_N68557_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "frequencyHz").* = value_N68557_jv; break :value_N68557 {}; };
            _ = value_N68696: { const value_N68696_jo = weld; const value_N68696_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(9)) orelse return Inheritance.none(JReturn_6))))); Inheritance.fieldPointer((value_N68696_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "dampingRatio").* = value_N68696_jv; break :value_N68696 {}; };
            result = Inheritance.upcast(@TypeOf(result), weld);
        } else if ((Inheritance.jx(Inheritance.call(String.literal("Physics2::AddRopeJoint").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_6))) {
            const rope: ?*RopeJointDef = (Inheritance.jx(RopeJointDef.create()) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((rope orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorA").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localA)) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((rope orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorB").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localB)) orelse return Inheritance.none(JReturn_6));
            _ = value_N68060: { const value_N68060_jo = rope; const value_N68060_jv = (if (((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(7)) orelse return Inheritance.none(JReturn_6)) > @as(f64, @floatFromInt(@as(i32, 0))))) (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(7)) orelse return Inheritance.none(JReturn_6)))) / scale) else (Inheritance.jx(((Inheritance.jx((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).sub(first)) orelse return Inheritance.none(JReturn_6)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).length()) orelse return Inheritance.none(JReturn_6))); Inheritance.fieldPointer((value_N68060_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "maxLength").* = value_N68060_jv; break :value_N68060 {}; };
            result = Inheritance.upcast(@TypeOf(result), rope);
        } else if ((Inheritance.jx(Inheritance.call(String.literal("Physics2::AddFrictionJoint").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_6))) {
            const friction: ?*FrictionJointDef = (Inheritance.jx(FrictionJointDef.create()) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((friction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorA").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localA)) orelse return Inheritance.none(JReturn_6));
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((friction orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "localAnchorB").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).set(localB)) orelse return Inheritance.none(JReturn_6));
            _ = value_N67644: { const value_N67644_jo = friction; const value_N67644_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(7)) orelse return Inheritance.none(JReturn_6))))); Inheritance.fieldPointer((value_N67644_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "maxForce").* = value_N67644_jv; break :value_N67644 {}; };
            _ = value_N67752: { const value_N67752_jo = friction; const value_N67752_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).n(8)) orelse return Inheritance.none(JReturn_6))))); Inheritance.fieldPointer((value_N67752_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "maxTorque").* = value_N67752_jv; break :value_N67752 {}; };
            result = Inheritance.upcast(@TypeOf(result), friction);
        } else {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ @"type" })) orelse return Inheritance.none(JReturn_6))); return Inheritance.none(JReturn_6); }
        }
        JavaRc.store(&Inheritance.fieldPointer((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "bodyA").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "bodyA").*), a));
        JavaRc.store(&Inheritance.fieldPointer((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "bodyB").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((result orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "bodyB").*), b));
        _ = value_N72937: { const value_N72937_jo = result; const value_N72937_jv = (Inheritance.jx(GDPhysicsJoints.enabled((Inheritance.jx(jcall_N72988: { const jcall_N72988_jo = data; const jcall_N72988_ja = .{ ((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).parameterCount()) orelse return Inheritance.none(JReturn_6)) -% @as(i32, 2)) }; break :jcall_N72988 (jcall_N72988_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }).p(jcall_N72988_ja[0]); }) orelse return Inheritance.none(JReturn_6)))) orelse return Inheritance.none(JReturn_6)); Inheritance.fieldPointer((value_N72937_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "collideConnected").* = value_N72937_jv; break :value_N72937 {}; };
        return Inheritance.upcast(?*JointDef, result);
    }
};

