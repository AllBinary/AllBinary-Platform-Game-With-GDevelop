// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const GDPhysicsJoints = @import("org/allbinary/game/canvas/GDPhysicsJoints.zig").GDPhysicsJoints;
const Integer = @import("java/lang/Integer.zig").Integer;
const Double = @import("java/lang/Double.zig").Double;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
pub const GDJointConnector = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDJointConnector";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    joint: i32 = 0,
    distance: f64 = 0.0,
    frequency: f64 = 0.0,
    damping: f64 = 0.0,
    breakingForce: f64 = 0.0,
    motor: bool = false,
    speed: f64 = 0.0,
    torque: f64 = 0.0,
    limits: bool = false,
    lower: f64 = 0.0,
    upper: f64 = 0.0,
    pub const ID: ?*String = String.literal("JointID");
    pub const WELD_FREQUENCY: f64 = @as(f64, @floatFromInt(@as(i32, 30)));
    pub const WELD_DAMPING: f64 = @as(f64, @floatFromInt(@as(i32, 1)));

    fn initFields(this: *Self) void {
        _ = this;
        
        
        
        
        
        
        
        
        
        
        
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
    

    pub fn configure(self: *Self, distance: f64, frequency: f64, damping: f64, breakingForce: f64, motor: bool, speed: f64, torque: f64, limits: bool, lower: f64, upper: f64) void {
        self.distance = distance;
        self.frequency = frequency;
        self.damping = damping;
        self.breakingForce = breakingForce;
        self.motor = motor;
        self.speed = speed;
        self.torque = torque;
        self.limits = limits;
        self.lower = lower;
        self.upper = upper;
    }
    

    pub fn contains(area: ?*GDObject, point: ?*GDObject) bool {
        const JReturn_2 = bool;
        const angle: f64 = std.math.degreesToRadians(@as(f64, @floatFromInt((Inheritance.jx((area orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).Angle()) orelse return Inheritance.none(JReturn_2)))));
        const cos: f64 = @cos(angle);
        const sin: f64 = @sin(angle);
        const dx: f64 = @as(f64, @floatFromInt(((Inheritance.jx((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).CenterX()) orelse return Inheritance.none(JReturn_2)) -% (Inheritance.jx((area orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).CenterX()) orelse return Inheritance.none(JReturn_2)))));
        const dy: f64 = @as(f64, @floatFromInt(((Inheritance.jx((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).CenterY()) orelse return Inheritance.none(JReturn_2)) -% (Inheritance.jx((area orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).CenterY()) orelse return Inheritance.none(JReturn_2)))));
        return ((Inheritance.abs(((dx * cos) + (dy * sin))) <= (@as(f64, @floatFromInt(Inheritance.fieldPointer((area orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "width").*)) * @as(f64, 0.5))) and (Inheritance.abs(((dy * cos) - (dx * sin))) <= (@as(f64, @floatFromInt(Inheritance.fieldPointer((area orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "height").*)) * @as(f64, 0.5))));
    }
    

    pub fn number(value: f64) ?*String {
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    // throws Exception
    pub fn create_Method(self: *Self, data: ?*GDInstruction, operation: ?*String, marker: ?*GDGameLayer, first: ?*GDGameLayer, second: ?*GDGameLayer, commonAnchor: bool) i32 {
        const JReturn_4 = i32;
        const a: ?*GDObject = Inheritance.upcast(?*GDObject, (if (commonAnchor) JavaRc.rd(Inheritance.fieldPointer((marker orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) else JavaRc.rd(Inheritance.fieldPointer((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*)));
        const b: ?*GDObject = Inheritance.upcast(?*GDObject, (if (commonAnchor) JavaRc.rd(Inheritance.fieldPointer((marker orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) else JavaRc.rd(Inheritance.fieldPointer((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*)));
        const x1: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf((Inheritance.jx((a orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).CenterX()) orelse return Inheritance.none(JReturn_4)))) orelse return Inheritance.none(JReturn_4)));
        const y1: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf((Inheritance.jx((a orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).CenterY()) orelse return Inheritance.none(JReturn_4)))) orelse return Inheritance.none(JReturn_4)));
        const x2: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf((Inheritance.jx((b orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).CenterX()) orelse return Inheritance.none(JReturn_4)))) orelse return Inheritance.none(JReturn_4)));
        const y2: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf((Inheritance.jx((b orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).CenterY()) orelse return Inheritance.none(JReturn_4)))) orelse return Inheritance.none(JReturn_4)));
        const angle: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf((@as(i32, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).Angle()) orelse return Inheritance.none(JReturn_4))) -% @as(i32, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).Angle()) orelse return Inheritance.none(JReturn_4)))))) orelse return Inheritance.none(JReturn_4)));
        var args: []?*String = &.{};
        var @"type": ?*String = null;
        {
            const jselector_5 = operation;
            const jcase_5: usize = if (Object.equals(Object.of(jselector_5), String.literal("CreateRevoluteJoints"))) 0 else if (Object.equals(Object.of(jselector_5), String.literal("CreateWeldJoints"))) 1 else if (Object.equals(Object.of(jselector_5), String.literal("CreateDistanceJoints"))) 2 else if (Object.equals(Object.of(jselector_5), String.literal("CreateRopeJoints"))) 3 else 4;
            if (jcase_5 == 0) {
                @"type" = String.literal("Physics2::AddRevoluteJointBetweenTwoBodies");
                args = Inheritance.upcast(@TypeOf(args), Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, x1), Inheritance.upcast(?*String, y1), Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, x2), Inheritance.upcast(?*String, y2), Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf(self.limits)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, angle), Inheritance.upcast(?*String, (Inheritance.jx(GDJointConnector.number(self.lower)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, (Inheritance.jx(GDJointConnector.number(self.upper)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf(self.motor)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, (Inheritance.jx(GDJointConnector.number(self.speed)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, (Inheritance.jx(GDJointConnector.number(self.torque)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, String.literal("no")), Inheritance.upcast(?*String, String.literal("")) }));
                
            }
            if (jcase_5 == 1) {
                @"type" = String.literal("Physics2::AddWeldJoint");
                args = Inheritance.upcast(@TypeOf(args), Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, x1), Inheritance.upcast(?*String, y1), Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, x2), Inheritance.upcast(?*String, y2), Inheritance.upcast(?*String, angle), Inheritance.upcast(?*String, (Inheritance.jx(GDJointConnector.number(GDJointConnector.WELD_FREQUENCY)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, (Inheritance.jx(GDJointConnector.number(GDJointConnector.WELD_DAMPING)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, String.literal("no")), Inheritance.upcast(?*String, String.literal("")) }));
                
            }
            if (jcase_5 == 2) {
                @"type" = String.literal("Physics2::AddDistanceJoint");
                args = Inheritance.upcast(@TypeOf(args), Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, x1), Inheritance.upcast(?*String, y1), Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, x2), Inheritance.upcast(?*String, y2), Inheritance.upcast(?*String, (Inheritance.jx(GDJointConnector.number(self.distance)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, (Inheritance.jx(GDJointConnector.number(self.frequency)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, (Inheritance.jx(GDJointConnector.number(self.damping)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, String.literal("no")), Inheritance.upcast(?*String, String.literal("")) }));
                
            }
            if (jcase_5 == 3) {
                @"type" = String.literal("Physics2::AddRopeJoint");
                args = Inheritance.upcast(@TypeOf(args), Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, x1), Inheritance.upcast(?*String, y1), Inheritance.upcast(?*String, String.literal("")), Inheritance.upcast(?*String, x2), Inheritance.upcast(?*String, y2), Inheritance.upcast(?*String, (Inheritance.jx(GDJointConnector.number(self.distance)) orelse return Inheritance.none(JReturn_4))), Inheritance.upcast(?*String, String.literal("no")), Inheritance.upcast(?*String, String.literal("")) }));
                
            }
            if (jcase_5 == 4) {
                return 0;
            }
        }
        const action: ?*GDInstruction = (Inheritance.jx(GDInstruction.create6(JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).base.scene), JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).base.game), array_N69604: { const array_N69604_array = Inheritance.allocateArray(?*BasicArrayList, @intCast(0)) catch unreachable; @memset(array_N69604_array, null); break :array_N69604 array_N69604_array; }, @"type", false, args)) orelse return Inheritance.none(JReturn_4));
        return ((Inheritance.jx((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).base.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).physics()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).connect(@"type", first, second, action);
    }
    

    // throws Exception
    pub fn connect(self: *Self, data: ?*GDInstruction, operation: ?*String, marker: ?*GDGameLayer, bodies: ?*ArrayList) void {
        if (((self.joint != @as(i32, 0)) or (Inheritance.jx((marker orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
            return;
        }
        const common: bool = ((Inheritance.jx(Inheritance.call((operation orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("CreateWeldJoints") })) orelse return) or (Inheritance.jx(Inheritance.call((operation orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("CreateRevoluteJoints") })) orelse return));
        var first: ?*GDGameLayer = marker;
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, bodies)) orelse return)) |candidate| {
            const jrcl_N70175 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70175);
            _ = JavaRc.rd(candidate);
            if (((Object.same(candidate, first) or Object.same(candidate, marker)) or (Inheritance.jx((candidate orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
                continue;
            }
            if (!((if (common) (Inheritance.jx(GDJointConnector.contains(JavaRc.rd(Inheritance.fieldPointer((candidate orelse { Inheritance.raiseNull(); return; }), "gdObject").*), JavaRc.rd(Inheritance.fieldPointer((marker orelse { Inheritance.raiseNull(); return; }), "gdObject").*))) orelse return) else (Inheritance.jx(GDJointConnector.contains(JavaRc.rd(Inheritance.fieldPointer((marker orelse { Inheritance.raiseNull(); return; }), "gdObject").*), JavaRc.rd(Inheritance.fieldPointer((candidate orelse { Inheritance.raiseNull(); return; }), "gdObject").*))) orelse return)))) {
                continue;
            }
            if (Object.same(first, marker)) {
                first = JavaRc.hold(jrcl_N70175 - 1, candidate);
                _ = (Inheritance.jx(GDInstruction.link(first, marker)) orelse return);
            } else {
                self.joint = (Inheritance.jx(Inheritance.call(self, "create_Method", .{ data, operation, marker, first, candidate, common })) orelse return);
                if ((self.joint != @as(i32, 0))) {
                    _ = (Inheritance.jx(GDInstruction.link(candidate, marker)) orelse return);
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return; }).base.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((marker orelse { Inheritance.raiseNull(); return; }), "gdObject").*), JavaRc.rd(GDJointConnector.ID), Inheritance.box(@as(i32, JavaRc.rd(self.joint))) })) orelse return);
                }
                break;
            }
        }
    }
    

    // throws Exception
    pub fn update(self: *Self, data: ?*GDInstruction, operation: ?*String) bool {
        const JReturn_8 = bool;
        {
            const jselector_9 = operation;
            const jcase_9: usize = if (Object.equals(Object.of(jselector_9), String.literal("SetBreakingForce"))) 0 else if (Object.equals(Object.of(jselector_9), String.literal("SetEnableMotor")) or Object.equals(Object.of(jselector_9), String.literal("SetMotorEnabled"))) 1 else if (Object.equals(Object.of(jselector_9), String.literal("SetMotorStrength"))) 2 else if (Object.equals(Object.of(jselector_9), String.literal("SetMotorSpeed"))) 3 else if (Object.equals(Object.of(jselector_9), String.literal("SetEnableAngleLimits"))) 4 else if (Object.equals(Object.of(jselector_9), String.literal("SetClockwiseAngleLimit"))) 5 else if (Object.equals(Object.of(jselector_9), String.literal("SetCounterClockwiseAngleLimit"))) 6 else if (Object.equals(Object.of(jselector_9), String.literal("SetFrequency"))) 7 else if (Object.equals(Object.of(jselector_9), String.literal("SetDampingRatio"))) 8 else if (Object.equals(Object.of(jselector_9), String.literal("SetMaxDistance"))) 9 else if (Object.equals(Object.of(jselector_9), String.literal("BreakJointIfNeeded"))) 10 else 11;
            if (jcase_9 == 0) {
                self.breakingForce = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n(2)) orelse return Inheritance.none(JReturn_8));
                
            }
            if (jcase_9 == 1) {
                self.motor = (Inheritance.jx(GDPhysicsJoints.enabled((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).p(2)) orelse return Inheritance.none(JReturn_8)))) orelse return Inheritance.none(JReturn_8));
                
            }
            if (jcase_9 == 2) {
                self.torque = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n(2)) orelse return Inheritance.none(JReturn_8));
                
            }
            if (jcase_9 == 3) {
                self.speed = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n(2)) orelse return Inheritance.none(JReturn_8));
                
            }
            if (jcase_9 == 4) {
                self.limits = (Inheritance.jx(GDPhysicsJoints.enabled((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).p(2)) orelse return Inheritance.none(JReturn_8)))) orelse return Inheritance.none(JReturn_8));
                
            }
            if (jcase_9 == 5) {
                self.upper = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n(2)) orelse return Inheritance.none(JReturn_8));
                
            }
            if (jcase_9 == 6) {
                self.lower = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n(2)) orelse return Inheritance.none(JReturn_8));
                
            }
            if (jcase_9 == 7) {
                self.frequency = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n(2)) orelse return Inheritance.none(JReturn_8));
                
            }
            if (jcase_9 == 8) {
                self.damping = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n(2)) orelse return Inheritance.none(JReturn_8));
                
            }
            if (jcase_9 == 9) {
                self.distance = (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).n(2)) orelse return Inheritance.none(JReturn_8));
                
            }
            if (jcase_9 == 10) {
                if (((self.joint > @as(i32, 0)) and ((Inheritance.jx(((Inheritance.jx((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).base.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).physics()) orelse return Inheritance.none(JReturn_8)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).reactionForce(self.joint)) orelse return Inheritance.none(JReturn_8)) >= self.breakingForce))) {
                    _ = (Inheritance.jx(((Inheritance.jx((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).base.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).physics()) orelse return Inheritance.none(JReturn_8)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).remove(self.joint)) orelse return Inheritance.none(JReturn_8));
                    self.joint = -1;
                }
                
            }
            if (jcase_9 == 11) {
                return false;
            }
        }
        return true;
    }
    

    // throws Exception
    pub fn execute(data: ?*GDInstruction, @"type": ?*String, picked: []?*GDGameLayer, index: i32) bool {
        const JReturn_10 = bool;
        const operation: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "substring", .{ ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "lastIndexOf", .{ String.literal("::") })) orelse return Inheritance.none(JReturn_10)) +% @as(i32, 2)) })) orelse return Inheritance.none(JReturn_10)));
        if ((Inheritance.jx(Inheritance.call((operation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "startsWith", .{ String.literal("Create") })) orelse return Inheritance.none(JReturn_10))) {
            const bodies: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_10));
            _ = (Inheritance.jx(jcall_N72631: { const jcall_N72631_jo = data; const jcall_N72631_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).p(1)) orelse return Inheritance.none(JReturn_10)), bodies }; break :jcall_N72631 (jcall_N72631_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.collect(jcall_N72631_ja[0], jcall_N72631_ja[1]); }) orelse return Inheritance.none(JReturn_10));
            _ = (Inheritance.jx(jcall_N72709: { const jcall_N72709_jo = data; const jcall_N72709_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).p(3)) orelse return Inheritance.none(JReturn_10)), JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.selection) }; break :jcall_N72709 (jcall_N72709_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.collect(jcall_N72709_ja[0], jcall_N72709_ja[1]); }) orelse return Inheritance.none(JReturn_10));
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.selection))) orelse return Inheritance.none(JReturn_10))) |marker| {
                const jrcl_N72796 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72796);
                _ = JavaRc.rd(marker);
                _ = (Inheritance.jx(((Inheritance.jx((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).jointConnector(marker)) orelse return Inheritance.none(JReturn_10)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).connect(data, operation, marker, bodies)) orelse return Inheritance.none(JReturn_10));
            }
            return true;
        }
        _ = (Inheritance.jx(jcall_N72993: { const jcall_N72993_jo = data; const jcall_N72993_ja = .{ (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).p(0)) orelse return Inheritance.none(JReturn_10)), JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.selection) }; break :jcall_N72993 (jcall_N72993_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.collect(jcall_N72993_ja[0], jcall_N72993_ja[1]); }) orelse return Inheritance.none(JReturn_10));
        if ((index >= @as(i32, 0))) {
            return ((index < (Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "size", .{  })) orelse return Inheritance.none(JReturn_10))) and (Inheritance.jx(((Inheritance.jx(jcall_N73186: { const jcall_N73186_jo = JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.state); const jcall_N73186_ja = .{ Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "get", .{ index })) orelse return Inheritance.none(JReturn_10))) }; break :jcall_N73186 (jcall_N73186_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).jointConnector(jcall_N73186_ja[0]); }) orelse return Inheritance.none(JReturn_10)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).update(data, operation)) orelse return Inheritance.none(JReturn_10)));
        }
        for ((Inheritance.notNull(picked) orelse return Inheritance.none(JReturn_10))) |marker| {
            const jrcl_N73304 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73304);
            _ = JavaRc.rd(marker);
            if ((!Object.isNull(marker) and (Inheritance.jx(Inheritance.call((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.selection) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "contains", .{ marker })) orelse return Inheritance.none(JReturn_10)))) {
                return ((Inheritance.jx((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).jointConnector(marker)) orelse return Inheritance.none(JReturn_10)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).update(data, operation);
            }
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.selection))) orelse return Inheritance.none(JReturn_10))) |marker| {
            const jrcl_N73541 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73541);
            _ = JavaRc.rd(marker);
            if (!(Inheritance.jx(((Inheritance.jx((JavaRc.rd((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).base.state) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).jointConnector(marker)) orelse return Inheritance.none(JReturn_10)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).update(data, operation)) orelse return Inheritance.none(JReturn_10))) {
                return false;
            }
        }
        return true;
    }
};

