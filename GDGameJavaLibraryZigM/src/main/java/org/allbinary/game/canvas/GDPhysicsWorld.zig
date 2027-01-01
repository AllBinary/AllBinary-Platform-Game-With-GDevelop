// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const IdentityHashMap = @import("java/util/IdentityHashMap.zig").IdentityHashMap;
const Iterator = @import("java/util/Iterator.zig").Iterator;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const CircleShape = @import("org/jbox2d/collision/shapes/CircleShape.zig").CircleShape;
const PolygonShape = @import("org/jbox2d/collision/shapes/PolygonShape.zig").PolygonShape;
const Vec2 = @import("org/jbox2d/common/Vec2.zig").Vec2;
const Body = @import("org/jbox2d/dynamics/Body.zig").Body;
const BodyDef = @import("org/jbox2d/dynamics/BodyDef.zig").BodyDef;
const BodyType = @import("org/jbox2d/dynamics/BodyType.zig").BodyType;
const FixtureDef = @import("org/jbox2d/dynamics/FixtureDef.zig").FixtureDef;
const World = @import("org/jbox2d/dynamics/World.zig").World;
const FrictionJointDef = @import("org/jbox2d/dynamics/joints/FrictionJointDef.zig").FrictionJointDef;
const GearJointDef = @import("org/jbox2d/dynamics/joints/GearJointDef.zig").GearJointDef;
const Joint = @import("org/jbox2d/dynamics/joints/Joint.zig").Joint;
const PrismaticJoint = @import("org/jbox2d/dynamics/joints/PrismaticJoint.zig").PrismaticJoint;
const RevoluteJoint = @import("org/jbox2d/dynamics/joints/RevoluteJoint.zig").RevoluteJoint;
const WheelJoint = @import("org/jbox2d/dynamics/joints/WheelJoint.zig").WheelJoint;
const MouseJoint = @import("org/jbox2d/dynamics/joints/MouseJoint.zig").MouseJoint;
const MouseJointDef = @import("org/jbox2d/dynamics/joints/MouseJointDef.zig").MouseJointDef;
const RevoluteJointDef = @import("org/jbox2d/dynamics/joints/RevoluteJointDef.zig").RevoluteJointDef;
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDPhysicsContacts = @import("org/allbinary/game/canvas/GDPhysicsContacts.zig").GDPhysicsContacts;
const GDPhysicsJointSettings = @import("org/allbinary/game/canvas/GDPhysicsJointSettings.zig").GDPhysicsJointSettings;
const GDPhysicsJoints = @import("org/allbinary/game/canvas/GDPhysicsJoints.zig").GDPhysicsJoints;
const GDPhysicsPool = @import("org/allbinary/game/canvas/GDPhysicsPool.zig").GDPhysicsPool;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;
const IllegalStateException = @import("java/lang/IllegalStateException.zig").IllegalStateException;
const Math = @import("java/lang/Math.zig").Math;

// One Box2D world per active scene. Only layouts with Physics2 request this class. 
pub const GDPhysicsWorld = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDPhysicsWorld";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pool: ?*GDPhysicsPool = null,
    world: ?*World = null,
    fixed: ?*Body = null,
    bodies: ?*IdentityHashMap = null,
    contactQueries: ?*ArrayList = null,
    joints: ?*HashMap = null,
    cameraTargets: ?*HashMap = null,
    templates: ?*HashMap = null,
    sequence: i32 = 0,
    scale: f32 = 0.0,
    rate: f64 = 0.0,
    frame: i32 = 0,
    drives: ?*IdentityHashMap = null,
    inverseStep: f32 = 0.0,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.pool, (Inheritance.jx(GDPhysicsPool.create()) orelse return));
        JavaRc.store(&this.world, Inheritance.upcast(?*World, (Inheritance.jx(Inheritance.callStatic(World, "withPool", .{ (Inheritance.jx(Vec2.of(@as(f32, @floatFromInt(@as(i32, 0))), @as(f32, 9.8))) orelse return), this.pool })) orelse return)));
        JavaRc.store(&this.fixed, Inheritance.upcast(?*Body, (Inheritance.jx(jcall_N66444: { const jcall_N66444_jo = this.world; const jcall_N66444_ja = .{ (Inheritance.jx(BodyDef.create()) orelse return) }; break :jcall_N66444 (jcall_N66444_jo orelse { Inheritance.raiseNull(); return; }).createBody(jcall_N66444_ja[0]); }) orelse return)));
        JavaRc.store(&this.bodies, (Inheritance.jx(IdentityHashMap.create()) orelse return));
        JavaRc.store(&this.contactQueries, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.joints, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.cameraTargets, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.templates, (Inheritance.jx(HashMap.create()) orelse return));
        
        this.scale = @as(f32, @floatFromInt(@as(i32, 100)));
        this.rate = @as(f64, @floatFromInt(@as(i32, 1)));
        
        JavaRc.store(&this.drives, (Inheritance.jx(IdentityHashMap.create()) orelse return));
        this.inverseStep = @as(f32, @floatFromInt(@as(i32, 60)));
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
    

    pub fn followCamera(self: *Self, name: ?*String, layer: ?*GDGameLayer) void {
        _ = Inheritance.cast(?*GDGameLayer, Inheritance.call((JavaRc.rd(self.cameraTargets) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, layer }));
    }
    

    pub fn timeScale(self: *Self) f64 {
        return self.rate;
    }
    

    pub fn timeScale1(self: *Self, rate: f64) void {
        if ((rate >= @as(f64, @floatFromInt(@as(i32, 0))))) {
            self.rate = rate;
        }
    }
    

    pub fn gravity(self: *Self, x: f64, y: f64) void {
        _ = (Inheritance.jx(jcall_N67327: { const jcall_N67327_jo = JavaRc.rd(self.world); const jcall_N67327_ja = .{ (Inheritance.jx(Vec2.of(@as(f32, @floatCast(x)), @as(f32, @floatCast(y)))) orelse return) }; break :jcall_N67327 (jcall_N67327_jo orelse { Inheritance.raiseNull(); return; }).setGravity(jcall_N67327_ja[0]); }) orelse return);
        for ((Inheritance.jx(Inheritance.forEachItems(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "values", .{  })) orelse return))) orelse return)) |entry| {
            const jrcl_N67428 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67428);
            _ = JavaRc.rd(entry);
            _ = (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).setAwake(true)) orelse return);
        }
    }
    

    pub fn ready(self: *Self) bool {
        return (self.frame > @as(i32, 0));
    }
    

    pub fn restorePlacement(self: *Self, layer: ?*GDGameLayer) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            return;
        }
        const entry: ?*Entry = Inheritance.upcast(?*Entry, Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
        const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
        _ = value_N68936: { const value_N68936_jo = entry; const value_N68936_jv = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).X()) orelse return); Inheritance.fieldPointer((value_N68936_jo orelse { Inheritance.raiseNull(); return; }), "x").* = value_N68936_jv; break :value_N68936 {}; };
        _ = value_N68994: { const value_N68994_jo = entry; const value_N68994_jv = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Y()) orelse return); Inheritance.fieldPointer((value_N68994_jo orelse { Inheritance.raiseNull(); return; }), "y").* = value_N68994_jv; break :value_N68994 {}; };
        _ = value_N69052: { const value_N69052_jo = entry; const value_N69052_jv = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return); Inheritance.fieldPointer((value_N69052_jo orelse { Inheritance.raiseNull(); return; }), "angle").* = value_N69052_jv; break :value_N69052 {}; };
        _ = (Inheritance.jx(jcall_N69110: { const jcall_N69110_jo = JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field); const jcall_N69110_ja = .{ (Inheritance.jx(self.center(anyType)) orelse return), @as(f32, @floatCast(std.math.degreesToRadians(@as(f64, @floatFromInt((entry orelse { Inheritance.raiseNull(); return; }).angle))))) }; break :jcall_N69110 (jcall_N69110_jo orelse { Inheritance.raiseNull(); return; }).setTransform(jcall_N69110_ja[0], jcall_N69110_ja[1]); }) orelse return);
        _ = (Inheritance.jx(jcall_N69244: { const jcall_N69244_jo = JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field); const jcall_N69244_ja = .{ (Inheritance.jx(Vec2.create()) orelse return) }; break :jcall_N69244 (jcall_N69244_jo orelse { Inheritance.raiseNull(); return; }).setLinearVelocity(jcall_N69244_ja[0]); }) orelse return);
        _ = (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).setAngularVelocity(@as(f32, @floatFromInt(@as(i32, 0))))) orelse return);
        _ = (JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).setAwake(true);
    }
    

    pub fn begin(self: *Self, scale: f64, gravityX: f64, gravityY: f64) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraTargets) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        if ((self.frame == @as(i32, 0))) {
            self.scale = (if ((scale > @as(f64, @floatFromInt(@as(i32, 0))))) @as(f32, @floatCast(scale)) else @as(f32, @floatFromInt(@as(i32, 100))));
            _ = (Inheritance.jx(jcall_N69609: { const jcall_N69609_jo = JavaRc.rd(self.world); const jcall_N69609_ja = .{ (Inheritance.jx(Vec2.of(@as(f32, @floatCast(gravityX)), @as(f32, @floatCast(gravityY)))) orelse return) }; break :jcall_N69609 (jcall_N69609_jo orelse { Inheritance.raiseNull(); return; }).setGravity(jcall_N69609_ja[0]); }) orelse return);
            _ = (Inheritance.jx((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return; }).setAutoClearForces(false)) orelse return);
        }
        self.frame +%= 1;
    }
    

    // throws Exception
    pub fn bind(self: *Self, layers: ?*BasicArrayList, name: ?*String, bodyType: ?*String, shape: ?*String, width: f64, height: f64, offsetX: f64, offsetY: f64, density: f64, friction: f64, restitution: f64, gravityScale: f64, linearDamping: f64, angularDamping: f64, fixedRotation_: bool, bullet: bool, canSleep: bool, category: i32, mask: i32, draggable: bool, button: ?*String, force_: f64, frequency: f64, damping_: f64) void {
        @setEvalBranchQuota(5120);
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.templates) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ name })) orelse return)) {
            const config: ?*Config = (Inheritance.jx(Config.create()) orelse return);
            _ = value_N69983: { const value_N69983_jo = JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).body_Field); const value_N69983_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N69983_jo.?, "type").*), Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }), "type").*), (if ((Inheritance.jx(Inheritance.call(String.literal("Static").?, "equals", .{ bodyType })) orelse return)) JavaRc.rd((jclinit_N70132: { if (Inheritance.initialize(BodyType)) return; break :jclinit_N70132 Inheritance.Declaring(BodyType, "STATIC").STATIC; })) else (if ((Inheritance.jx(Inheritance.call(String.literal("Kinematic").?, "equals", .{ bodyType })) orelse return)) JavaRc.rd((jclinit_N70112: { if (Inheritance.initialize(BodyType)) return; break :jclinit_N70112 Inheritance.Declaring(BodyType, "KINEMATIC").KINEMATIC; })) else JavaRc.rd((jclinit_N70093: { if (Inheritance.initialize(BodyType)) return; break :jclinit_N70093 Inheritance.Declaring(BodyType, "DYNAMIC").DYNAMIC; })))))); JavaRc.store(&Inheritance.fieldPointer((value_N69983_jo orelse { Inheritance.raiseNull(); return; }), "type").*, value_N69983_jv); break :value_N69983 {}; };
            Inheritance.fieldPointer((JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }), "bullet").* = bullet;
            Inheritance.fieldPointer((JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }), "fixedRotation").* = fixedRotation_;
            Inheritance.fieldPointer((JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }), "allowSleep").* = canSleep;
            Inheritance.fieldPointer((JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }), "gravityScale").* = @as(f32, @floatCast(gravityScale));
            Inheritance.fieldPointer((JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }), "linearDamping").* = @as(f32, @floatCast(linearDamping));
            Inheritance.fieldPointer((JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }), "angularDamping").* = @as(f32, @floatCast(angularDamping));
            Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer(((config orelse { Inheritance.raiseNull(); return; }).fixture orelse { Inheritance.raiseNull(); return; }), "filter").*) orelse { Inheritance.raiseNull(); return; }), "categoryBits").* = category;
            Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer(((config orelse { Inheritance.raiseNull(); return; }).fixture orelse { Inheritance.raiseNull(); return; }), "filter").*) orelse { Inheritance.raiseNull(); return; }), "maskBits").* = mask;
            _ = value_N70633: { const value_N70633_jo = JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).fixture); const value_N70633_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), density))); Inheritance.fieldPointer((value_N70633_jo orelse { Inheritance.raiseNull(); return; }), "density").* = value_N70633_jv; break :value_N70633 {}; };
            _ = value_N70727: { const value_N70727_jo = JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).fixture); const value_N70727_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), friction))); Inheritance.fieldPointer((value_N70727_jo orelse { Inheritance.raiseNull(); return; }), "friction").* = value_N70727_jv; break :value_N70727 {}; };
            _ = value_N70821: { const value_N70821_jo = JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).fixture); const value_N70821_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), restitution))); Inheritance.fieldPointer((value_N70821_jo orelse { Inheritance.raiseNull(); return; }), "restitution").* = value_N70821_jv; break :value_N70821 {}; };
            _ = value_N70915: { const value_N70915_jo = config; const value_N70915_jv = (Inheritance.jx(Inheritance.call(String.literal("Circle").?, "equals", .{ shape })) orelse return); Inheritance.fieldPointer((value_N70915_jo orelse { Inheritance.raiseNull(); return; }), "circle").* = value_N70915_jv; break :value_N70915 {}; };
            (config orelse { Inheritance.raiseNull(); return; }).width = width;
            (config orelse { Inheritance.raiseNull(); return; }).height = height;
            (config orelse { Inheritance.raiseNull(); return; }).offsetX = offsetX;
            (config orelse { Inheritance.raiseNull(); return; }).offsetY = offsetY;
            (config orelse { Inheritance.raiseNull(); return; }).draggable = draggable;
            JavaRc.store(&(config orelse { Inheritance.raiseNull(); return; }).button, Inheritance.upcast(@TypeOf((config orelse { Inheritance.raiseNull(); return; }).button), button));
            (config orelse { Inheritance.raiseNull(); return; }).force_Field = force_;
            (config orelse { Inheritance.raiseNull(); return; }).frequency = frequency;
            (config orelse { Inheritance.raiseNull(); return; }).damping_Field = damping_;
            _ = Inheritance.cast(?*Config, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.templates) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, config })) orelse return));
        }
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N71411 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71411);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if ((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return)) {
                continue;
            }
            const entry: ?*Entry = Inheritance.upcast(?*Entry, (Inheritance.jx(self.attach(layer, name)) orelse return));
            const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
            (entry orelse { Inheritance.raiseNull(); return; }).seen = self.frame;
            if (((((entry orelse { Inheritance.raiseNull(); return; }).x != (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).X()) orelse return)) or ((entry orelse { Inheritance.raiseNull(); return; }).y != (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Y()) orelse return))) or (@as(i32, (entry orelse { Inheritance.raiseNull(); return; }).angle) != @as(i32, (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return))))) {
                _ = (Inheritance.jx(jcall_N71922: { const jcall_N71922_jo = JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field); const jcall_N71922_ja = .{ (Inheritance.jx(self.center(anyType)) orelse return), @as(f32, @floatCast(std.math.degreesToRadians(@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)))))) }; break :jcall_N71922 (jcall_N71922_jo orelse { Inheritance.raiseNull(); return; }).setTransform(jcall_N71922_ja[0], jcall_N71922_ja[1]); }) orelse return);
                _ = (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).setAwake(true)) orelse return);
            }
            }
        }
    }
    

    pub fn configureActivation(self: *Self, anyType: ?*String, behavior: ?*String) void {
        JavaRc.store(&(Inheritance.cast(?*Config, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.templates) orelse { Inheritance.raiseNull(); return; }), "get", .{ anyType })) orelse return)) orelse { Inheritance.raiseNull(); return; }).activationName, Inheritance.upcast(@TypeOf((Inheritance.cast(?*Config, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.templates) orelse { Inheritance.raiseNull(); return; }), "get", .{ anyType })) orelse return)) orelse { Inheritance.raiseNull(); return; }).activationName), behavior));
    }
    

    pub fn anchor(self: *Self, anyType: ?*String, point_: ?*String, x: f64, y: f64) void {
        if ((self.frame == @as(i32, 1))) {
            _ = Inheritance.cast(?*Vec2, (Inheritance.jx(jcall_N72940: { const jcall_N72940_jo = JavaRc.rd((Inheritance.cast(?*Config, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.templates) orelse { Inheritance.raiseNull(); return; }), "get", .{ anyType })) orelse return)) orelse { Inheritance.raiseNull(); return; }).anchors); const jcall_N72940_ja = .{ point_, (Inheritance.jx(Vec2.of(@as(f32, @floatCast(x)), @as(f32, @floatCast(y)))) orelse return) }; break :jcall_N72940 Inheritance.call((jcall_N72940_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N72940_ja); }) orelse return));
        }
    }
    

    pub fn hasAnchor(self: *Self, layer: ?*GDGameLayer, name: ?*String) bool {
        const JReturn_14 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_14)) and ((((Inheritance.jx(Inheritance.call((JavaRc.rd(((Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_14))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).anchors) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "containsKey", .{ name })) orelse return Inheritance.none(JReturn_14)) or (Inheritance.jx(Inheritance.call(String.literal("Centre").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_14))) or (Inheritance.jx(Inheritance.call(String.literal("Center").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_14)))));
    }
    

    pub fn anchorValue(self: *Self, layer: ?*GDGameLayer, name: ?*String, horizontal: bool) f64 {
        const JReturn_15 = f64;
        const entry: ?*Entry = Inheritance.upcast(?*Entry, Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_15))));
        const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "gdObject").*));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(((entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).anchors) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "containsKey", .{ name })) orelse return Inheritance.none(JReturn_15))) {
            return @as(f64, @floatFromInt((if (horizontal) (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).CenterX()) orelse return Inheritance.none(JReturn_15)) else (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).CenterY()) orelse return Inheritance.none(JReturn_15)))));
        }
        const point_: ?*Vec2 = Inheritance.upcast(?*Vec2, Inheritance.cast(?*Vec2, (Inheritance.jx(Inheritance.call((JavaRc.rd(((entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).anchors) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "get", .{ name })) orelse return Inheritance.none(JReturn_15))));
        const local: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx(self.point((@as(f64, @floatCast((Inheritance.fieldPointer((point_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "x").* * Inheritance.abs(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "scaleX").*)))) - (@as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "width").*)) * @as(f64, 0.5))), (@as(f64, @floatCast((Inheritance.fieldPointer((point_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "y").* * Inheritance.abs(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "scaleY").*)))) - (@as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "height").*)) * @as(f64, 0.5))))) orelse return Inheritance.none(JReturn_15)));
        const worldPoint: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).body_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }).getWorldPoint(local)) orelse return Inheritance.none(JReturn_15)));
        return @as(f64, @floatCast((self.scale * ((if (horizontal) Inheritance.fieldPointer((worldPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "x").* else Inheritance.fieldPointer((worldPoint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "y").*)))));
    }
    

    pub fn point(self: *Self, x: f64, y: f64) ?*Vec2 {
        return Inheritance.upcast(?*Vec2, Vec2.of(@as(f32, @floatCast(((x / @as(f64, @floatCast(self.scale)))))), @as(f32, @floatCast(((y / @as(f64, @floatCast(self.scale))))))));
    }
    

    pub fn center(self: *Self, anyType: ?*GDObject) ?*Vec2 {
        const JReturn_17 = ?*Vec2;
        return Inheritance.upcast(?*Vec2, self.point((@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).X()) orelse return Inheritance.none(JReturn_17)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "width").*)) * @as(f64, 0.5))), (@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).Y()) orelse return Inheritance.none(JReturn_17)))) + (@as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "height").*)) * @as(f64, 0.5)))));
    }
    

    pub fn attach(self: *Self, layer: ?*GDGameLayer, name: ?*String) ?*Entry {
        const JReturn_18 = ?*Entry;
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_18))) {
            return Inheritance.upcast(?*Entry, Inheritance.cast(?*Entry, Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "get", .{ layer })));
        }
        const config: ?*Config = Inheritance.upcast(?*Config, Inheritance.cast(?*Config, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.templates) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "get", .{ name })) orelse return Inheritance.none(JReturn_18))));
        if (Object.isNull(config)) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalStateException, "create1", .{ String.plus(String.literal("Missing Physics2 definition "), name) })) orelse return Inheritance.none(JReturn_18))); return Inheritance.none(JReturn_18); }
        }
        const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "gdObject").*));
        _ = (Inheritance.jx(jcall_N75184: { const jcall_N75184_jo = JavaRc.rd(Inheritance.fieldPointer(((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).body_Field orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "position").*); const jcall_N75184_ja = .{ (Inheritance.jx(self.center(anyType)) orelse return Inheritance.none(JReturn_18)) }; break :jcall_N75184 (jcall_N75184_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).set(jcall_N75184_ja[0]); }) orelse return Inheritance.none(JReturn_18));
        _ = value_N75273: { const value_N75273_jo = JavaRc.rd((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).body_Field); const value_N75273_jv = @as(f32, @floatCast(std.math.degreesToRadians(@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).Angle()) orelse return Inheritance.none(JReturn_18))))))); Inheritance.fieldPointer((value_N75273_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "angle").* = value_N75273_jv; break :value_N75273 {}; };
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).createBody(JavaRc.rd((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).body_Field))) orelse return Inheritance.none(JReturn_18)));
        if ((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).circle) {
            const circle: ?*CircleShape = (Inheritance.jx(CircleShape.create()) orelse return Inheritance.none(JReturn_18));
            _ = (Inheritance.jx(jcall_N76185: { const jcall_N76185_jo = JavaRc.rd(Inheritance.fieldPointer((circle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "m_p").*); const jcall_N76185_ja = .{ (Inheritance.jx(self.point((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).offsetX, (config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).offsetY)) orelse return Inheritance.none(JReturn_18)) }; break :jcall_N76185 (jcall_N76185_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).set(jcall_N76185_ja[0]); }) orelse return Inheritance.none(JReturn_18));
            const radius: f64 = (if (((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).width > @as(f64, @floatFromInt(@as(i32, 0))))) (config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).width else (@as(f64, @floatFromInt(((Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "width").* +% Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "height").*)))) * @as(f64, 0.25)));
            _ = value_N76458: { const value_N76458_jo = circle; const value_N76458_jv = @as(f32, @floatCast(((Inheritance.larger(f64, @as(f64, 0.1), radius) / @as(f64, @floatCast(self.scale)))))); Inheritance.fieldPointer((value_N76458_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "m_radius").* = value_N76458_jv; break :value_N76458 {}; };
            JavaRc.store(&Inheritance.fieldPointer((JavaRc.rd((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).fixture) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "shape").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((JavaRc.rd((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).fixture) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "shape").*), circle));
        } else {
            const rectangle: ?*PolygonShape = (Inheritance.jx(PolygonShape.create()) orelse return Inheritance.none(JReturn_18));
            const w: f64 = (if (((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).width > @as(f64, @floatFromInt(@as(i32, 0))))) (config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).width else @as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "width").*)));
            const h: f64 = (if (((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).height > @as(f64, @floatFromInt(@as(i32, 0))))) (config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).height else @as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "height").*)));
            _ = (Inheritance.jx(jcall_N75782: { const jcall_N75782_jo = rectangle; const jcall_N75782_ja = .{ @as(f32, @floatCast((((Inheritance.larger(f64, @as(f64, 0.1), w) * @as(f64, 0.5)) / @as(f64, @floatCast(self.scale)))))), @as(f32, @floatCast((((Inheritance.larger(f64, @as(f64, 0.1), h) * @as(f64, 0.5)) / @as(f64, @floatCast(self.scale)))))), (Inheritance.jx(self.point((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).offsetX, (config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).offsetY)) orelse return Inheritance.none(JReturn_18)), @as(f32, @floatFromInt(@as(i32, 0))) }; break :jcall_N75782 (jcall_N75782_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).setAsOrientedBox(jcall_N75782_ja[0], jcall_N75782_ja[1], jcall_N75782_ja[2], jcall_N75782_ja[3]); }) orelse return Inheritance.none(JReturn_18));
            JavaRc.store(&Inheritance.fieldPointer((JavaRc.rd((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).fixture) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "shape").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((JavaRc.rd((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).fixture) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "shape").*), rectangle));
        }
        _ = (Inheritance.jx((body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).createFixture(JavaRc.rd((config orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).fixture))) orelse return Inheritance.none(JReturn_18));
        const entry: ?*Entry = (Inheritance.jx(Entry.create3(body_, config, anyType)) orelse return Inheritance.none(JReturn_18));
        (entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).seen = self.frame;
        _ = Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "put", .{ layer, entry })) orelse return Inheritance.none(JReturn_18)));
        return Inheritance.upcast(?*Entry, entry);
    }
    

    // throws Exception
    pub fn connect(self: *Self, @"type": ?*String, first: ?*GDGameLayer, second: ?*GDGameLayer, data: ?*GDInstruction) i32 {
        const JReturn_21 = i32;
        if (Object.same(first, second)) {
            return 0;
        }
        const a: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(Inheritance.call(self, "body", .{ first })) orelse return Inheritance.none(JReturn_21)));
        const b: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(Inheritance.call(self, "body", .{ second })) orelse return Inheritance.none(JReturn_21)));
        if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }), "equals", .{ String.literal("Physics2::AddMotorJoint") })) orelse return Inheritance.none(JReturn_21))) {
            const link: ?*FrictionJointDef = (Inheritance.jx(FrictionJointDef.create()) orelse return Inheritance.none(JReturn_21));
            JavaRc.store(&(link orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).base.bodyA, Inheritance.upcast(@TypeOf((link orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).base.bodyA), a));
            JavaRc.store(&(link orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).base.bodyB, Inheritance.upcast(@TypeOf((link orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).base.bodyB), b));
            _ = value_N80201: { const value_N80201_jo = link; const value_N80201_jv = (Inheritance.jx(GDPhysicsJoints.enabled((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).p(9)) orelse return Inheritance.none(JReturn_21)))) orelse return Inheritance.none(JReturn_21)); Inheritance.fieldPointer((value_N80201_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }), "collideConnected").* = value_N80201_jv; break :value_N80201 {}; };
            const drive: ?*Drive = (Inheritance.jx(Drive.create2(data, self.scale)) orelse return Inheritance.none(JReturn_21));
            const handle: ?*Joint = Inheritance.upcast(?*Joint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }), "createJoint", .{ link })) orelse return Inheritance.none(JReturn_21)));
            _ = Inheritance.cast(?*Drive, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drives) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }), "put", .{ handle, drive })) orelse return Inheritance.none(JReturn_21)));
            return self.add(handle);
        }
        return self.add((Inheritance.jx(jcall_N80574: { const jcall_N80574_jo = JavaRc.rd(self.world); const jcall_N80574_ja = .{ (Inheritance.jx(Inheritance.callStatic(GDPhysicsJoints, "create_Method", .{ @"type", a, b, data, self.scale })) orelse return Inheritance.none(JReturn_21)) }; break :jcall_N80574 (jcall_N80574_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).createJoint(jcall_N80574_ja[0]); }) orelse return Inheritance.none(JReturn_21)));
    }
    

    // throws Exception
    pub fn gear(self: *Self, data: ?*GDInstruction) i32 {
        const JReturn_22 = i32;
        const first: ?*Joint = Inheritance.upcast(?*Joint, Inheritance.cast(?*Joint, (Inheritance.jx(jcall_N80842: { const jcall_N80842_jo = JavaRc.rd(self.joints); const jcall_N80842_ja = .{ Inheritance.box(@as(i32, Inheritance.toInteger(i32, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).n(2)) orelse return Inheritance.none(JReturn_22))))) }; break :jcall_N80842 Inheritance.call((jcall_N80842_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "get", jcall_N80842_ja); }) orelse return Inheritance.none(JReturn_22))));
        const second: ?*Joint = Inheritance.upcast(?*Joint, Inheritance.cast(?*Joint, (Inheritance.jx(jcall_N80956: { const jcall_N80956_jo = JavaRc.rd(self.joints); const jcall_N80956_ja = .{ Inheritance.box(@as(i32, Inheritance.toInteger(i32, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).n(3)) orelse return Inheritance.none(JReturn_22))))) }; break :jcall_N80956 Inheritance.call((jcall_N80956_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "get", jcall_N80956_ja); }) orelse return Inheritance.none(JReturn_22))));
        if (((Object.same(first, second) or !((Object.instanceOf(Object.of(first), RevoluteJoint) or Object.instanceOf(Object.of(first), PrismaticJoint)))) or !((Object.instanceOf(Object.of(second), RevoluteJoint) or Object.instanceOf(Object.of(second), PrismaticJoint))))) {
            return 0;
        }
        const gear_: ?*GearJointDef = (Inheritance.jx(GearJointDef.create()) orelse return Inheritance.none(JReturn_22));
        JavaRc.store(&Inheritance.fieldPointer((gear_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "joint1").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((gear_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "joint1").*), first));
        JavaRc.store(&Inheritance.fieldPointer((gear_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "joint2").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((gear_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "joint2").*), second));
        _ = value_N81388: { const value_N81388_jo = gear_; const value_N81388_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N81388_jo.?, "bodyA").*), Inheritance.upcast(@TypeOf((gear_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).base.bodyA), (Inheritance.jx((first orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).getBodyB()) orelse return Inheritance.none(JReturn_22)))); JavaRc.store(&Inheritance.fieldPointer((value_N81388_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "bodyA").*, value_N81388_jv); break :value_N81388 {}; };
        _ = value_N81447: { const value_N81447_jo = gear_; const value_N81447_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N81447_jo.?, "bodyB").*), Inheritance.upcast(@TypeOf((gear_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).base.bodyB), (Inheritance.jx((second orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).getBodyB()) orelse return Inheritance.none(JReturn_22)))); JavaRc.store(&Inheritance.fieldPointer((value_N81447_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "bodyB").*, value_N81447_jv); break :value_N81447 {}; };
        _ = value_N81506: { const value_N81506_jo = gear_; const value_N81506_jv = (if (((Inheritance.jx(Inheritance.call(((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).p(4)) orelse return Inheritance.none(JReturn_22)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "length", .{  })) orelse return Inheritance.none(JReturn_22)) == @as(i32, 0))) @as(f32, @floatFromInt(@as(i32, 1))) else @as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).n(4)) orelse return Inheritance.none(JReturn_22))))); Inheritance.fieldPointer((value_N81506_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "ratio").* = value_N81506_jv; break :value_N81506 {}; };
        _ = value_N81656: { const value_N81656_jo = gear_; const value_N81656_jv = (Inheritance.jx(GDPhysicsJoints.enabled((Inheritance.jx((data orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).p(5)) orelse return Inheritance.none(JReturn_22)))) orelse return Inheritance.none(JReturn_22)); Inheritance.fieldPointer((value_N81656_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "collideConnected").* = value_N81656_jv; break :value_N81656 {}; };
        return self.add((Inheritance.jx(Inheritance.call((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "createJoint", .{ gear_ })) orelse return Inheritance.none(JReturn_22)));
    }
    

    pub fn sleeping(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_23 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_23)) and !(Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return Inheritance.none(JReturn_23)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }).isAwake()) orelse return Inheritance.none(JReturn_23)));
    }
    

    pub fn firstJointBody(self: *Self, layer: ?*GDGameLayer, id: i32) bool {
        const JReturn_24 = bool;
        return (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return Inheritance.none(JReturn_24)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_24))) and Object.same((Inheritance.jx(Inheritance.call((Inheritance.cast(?*Joint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return Inheritance.none(JReturn_24))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }), "getBodyA", .{  })) orelse return Inheritance.none(JReturn_24)), (Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return Inheritance.none(JReturn_24))));
    }
    

    // throws Exception
    pub fn changeGravityY(self: *Self, data: ?*GDInstruction) void {
        _ = self.gravity(@as(f64, @floatCast(((Inheritance.jx((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return; }).getGravity()) orelse return) orelse { Inheritance.raiseNull(); return; }).x)), (Inheritance.jx(jcall_N82396: { const jcall_N82396_jo = data; const jcall_N82396_ja = .{ @as(f64, @floatCast(((Inheritance.jx((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return; }).getGravity()) orelse return) orelse { Inheritance.raiseNull(); return; }).y)), 2 }; break :jcall_N82396 (jcall_N82396_jo orelse { Inheritance.raiseNull(); return; }).speedValue(jcall_N82396_ja[0], jcall_N82396_ja[1]); }) orelse return));
    }
    

    pub fn jointValue(self: *Self, property: ?*String, id: i32) f64 {
        const JReturn_26 = f64;
        const joint: ?*Joint = Inheritance.upcast(?*Joint, Inheritance.cast(?*Joint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return Inheritance.none(JReturn_26))));
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.drives) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "containsKey", .{ joint })) orelse return Inheritance.none(JReturn_26))) {
            const drive: ?*Drive = Inheritance.upcast(?*Drive, Inheritance.cast(?*Drive, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drives) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ joint })) orelse return Inheritance.none(JReturn_26))));
            if ((Inheritance.jx(Inheritance.call(String.literal("MotorJointOffsetX").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_26))) {
                return @as(f64, @floatCast((((drive orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).offset orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).x * self.scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("MotorJointOffsetY").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_26))) {
                return @as(f64, @floatCast((((drive orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).offset orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).y * self.scale)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("MotorJointAngularOffset").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_26))) {
                return std.math.radiansToDegrees(@as(f64, @floatCast((drive orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).angle)));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("MotorJointMaxForce").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_26))) {
                return @as(f64, @floatCast((drive orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).force_Field));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("MotorJointMaxTorque").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_26))) {
                return @as(f64, @floatCast((drive orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).torque_Field));
            }
            if ((Inheritance.jx(Inheritance.call(String.literal("MotorJointCorrectionFactor").?, "equals", .{ property })) orelse return Inheritance.none(JReturn_26))) {
                return @as(f64, @floatCast((drive orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).correction));
            }
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        return GDPhysicsJointSettings.read(JavaRc.rd(self.joints), joint, property, self.scale, self.inverseStep);
    }
    

    // throws Exception
    pub fn adjustJoint(self: *Self, @"type": ?*String, data: ?*GDInstruction) void {
        const id: i32 = Inheritance.toInteger(i32, (Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(2)) orelse return));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return)) {
            return;
        }
        const joint: ?*Joint = Inheritance.upcast(?*Joint, Inheritance.cast(?*Joint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return)));
        const property: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "substring", .{ (Inheritance.jx(Inheritance.call(String.literal("Physics2::").?, "length", .{  })) orelse return) })) orelse return));
        _ = (Inheritance.jx(((Inheritance.jx((joint orelse { Inheritance.raiseNull(); return; }).getBodyA()) orelse return) orelse { Inheritance.raiseNull(); return; }).setAwake(true)) orelse return);
        _ = (Inheritance.jx(((Inheritance.jx((joint orelse { Inheritance.raiseNull(); return; }).getBodyB()) orelse return) orelse { Inheritance.raiseNull(); return; }).setAwake(true)) orelse return);
        if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "startsWith", .{ String.literal("Enable") })) orelse return)) {
            const enabled: bool = (Inheritance.jx(GDPhysicsJoints.enabled((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).p(3)) orelse return))) orelse return);
            if (Object.instanceOf(Object.of(joint), RevoluteJoint)) {
                if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("EnableRevoluteJointLimits") })) orelse return)) {
                    _ = (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*RevoluteJoint, joint)) orelse return)) orelse { Inheritance.raiseNull(); return; }).enableLimit(enabled)) orelse return);
                } else if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("EnableRevoluteJointMotor") })) orelse return)) {
                    _ = (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*RevoluteJoint, joint)) orelse return)) orelse { Inheritance.raiseNull(); return; }).enableMotor(enabled)) orelse return);
                }
            } else if (Object.instanceOf(Object.of(joint), PrismaticJoint)) {
                if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("EnablePrismaticJointLimits") })) orelse return)) {
                    _ = (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*PrismaticJoint, joint)) orelse return)) orelse { Inheritance.raiseNull(); return; }).enableLimit(enabled)) orelse return);
                } else if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("EnablePrismaticJointMotor") })) orelse return)) {
                    _ = (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*PrismaticJoint, joint)) orelse return)) orelse { Inheritance.raiseNull(); return; }).enableMotor(enabled)) orelse return);
                }
            } else if ((Object.instanceOf(Object.of(joint), WheelJoint) and (Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("EnableWheelJointMotor") })) orelse return))) {
                _ = (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*WheelJoint, joint)) orelse return)) orelse { Inheritance.raiseNull(); return; }).enableMotor(enabled)) orelse return);
            }
        } else if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("RevoluteJointLimits") })) orelse return) and Object.instanceOf(Object.of(joint), RevoluteJoint))) {
            const lower: f32 = @as(f32, @floatCast(std.math.degreesToRadians((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(3)) orelse return))));
            const upper: f32 = @as(f32, @floatCast(std.math.degreesToRadians((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(4)) orelse return))));
            if ((lower <= upper)) {
                _ = (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*RevoluteJoint, joint)) orelse return)) orelse { Inheritance.raiseNull(); return; }).setLimits(lower, upper)) orelse return);
            }
        } else if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("PrismaticJointLimits") })) orelse return) and Object.instanceOf(Object.of(joint), PrismaticJoint))) {
            const lower: f32 = (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(3)) orelse return))) / self.scale);
            const upper: f32 = (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(4)) orelse return))) / self.scale);
            if ((lower <= upper)) {
                _ = (Inheritance.jx((((Inheritance.jx(Inheritance.cast(?*PrismaticJoint, joint)) orelse return)) orelse { Inheritance.raiseNull(); return; }).setLimits(lower, upper)) orelse return);
            }
        } else if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.drives) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ joint })) orelse return)) {
            const drive: ?*Drive = Inheritance.upcast(?*Drive, Inheritance.cast(?*Drive, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drives) orelse { Inheritance.raiseNull(); return; }), "get", .{ joint })) orelse return)));
            if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("MotorJointOffset") })) orelse return)) {
                _ = (Inheritance.jx(jcall_N84930: { const jcall_N84930_jo = JavaRc.rd((drive orelse { Inheritance.raiseNull(); return; }).offset); const jcall_N84930_ja = .{ (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(3)) orelse return))) / self.scale), (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(4)) orelse return))) / self.scale) }; break :jcall_N84930 (jcall_N84930_jo orelse { Inheritance.raiseNull(); return; }).setXY(jcall_N84930_ja[0], jcall_N84930_ja[1]); }) orelse return);
            } else {
                const value: f32 = @as(f32, @floatCast((Inheritance.jx(jcall_N84329: { const jcall_N84329_jo = data; const jcall_N84329_ja = .{ (Inheritance.jx(self.jointValue(property, id)) orelse return), 3 }; break :jcall_N84329 (jcall_N84329_jo orelse { Inheritance.raiseNull(); return; }).speedValue(jcall_N84329_ja[0], jcall_N84329_ja[1]); }) orelse return)));
                if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("MotorJointMaxForce") })) orelse return) and (value >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                    (drive orelse { Inheritance.raiseNull(); return; }).force_Field = value;
                } else if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("MotorJointMaxTorque") })) orelse return) and (value >= @as(f32, @floatFromInt(@as(i32, 0)))))) {
                    (drive orelse { Inheritance.raiseNull(); return; }).torque_Field = value;
                } else if ((((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("MotorJointCorrectionFactor") })) orelse return) and (value >= @as(f32, @floatFromInt(@as(i32, 0))))) and (value <= @as(f32, @floatFromInt(@as(i32, 1)))))) {
                    (drive orelse { Inheritance.raiseNull(); return; }).correction = value;
                } else if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return; }), "equals", .{ String.literal("MotorJointAngularOffset") })) orelse return)) {
                    _ = value_N84693: { const value_N84693_jo = drive; const value_N84693_jv = @as(f32, @floatCast(std.math.degreesToRadians(@as(f64, @floatCast(value))))); Inheritance.fieldPointer((value_N84693_jo orelse { Inheritance.raiseNull(); return; }), "angle").* = value_N84693_jv; break :value_N84693 {}; };
                }
            }
        } else {
            _ = (Inheritance.jx(GDPhysicsJointSettings.update(joint, property, (Inheritance.jx(jcall_N84084: { const jcall_N84084_jo = data; const jcall_N84084_ja = .{ (Inheritance.jx(self.jointValue(property, id)) orelse return), 3 }; break :jcall_N84084 (jcall_N84084_jo orelse { Inheritance.raiseNull(); return; }).speedValue(jcall_N84084_ja[0], jcall_N84084_ja[1]); }) orelse return), self.scale)) orelse return);
        }
    }
    

    pub fn add(self: *Self, joint: ?*Joint) i32 {
        const JReturn_28 = i32;
        const id: i32 = value_N86586: { self.sequence +%= 1; break :value_N86586 self.sequence; };
        _ = Inheritance.cast(?*Joint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }), "put", .{ Inheritance.box(@as(i32, id)), joint })) orelse return Inheritance.none(JReturn_28)));
        _ = (Inheritance.jx(((Inheritance.jx((joint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).getBodyB()) orelse return Inheritance.none(JReturn_28)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).setAwake(true)) orelse return Inheritance.none(JReturn_28));
        return id;
    }
    

    pub fn mouse(self: *Self, layer: ?*GDGameLayer, x: f64, y: f64, force_: f64, frequency: f64, damping_: f64) i32 {
        const JReturn_29 = i32;
        const joint: ?*MouseJointDef = (Inheritance.jx(MouseJointDef.create()) orelse return Inheritance.none(JReturn_29));
        JavaRc.store(&(joint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).base.bodyA, Inheritance.upcast(@TypeOf((joint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).base.bodyA), self.fixed));
        _ = value_N86906: { const value_N86906_jo = joint; const value_N86906_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N86906_jo.?, "bodyB").*), Inheritance.upcast(@TypeOf((joint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).base.bodyB), ((Inheritance.jx(self.attach(layer, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "name").*))) orelse return Inheritance.none(JReturn_29)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).body_Field)); JavaRc.store(&Inheritance.fieldPointer((value_N86906_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "bodyB").*, value_N86906_jv); break :value_N86906 {}; };
        _ = (Inheritance.jx(jcall_N87016: { const jcall_N87016_jo = JavaRc.rd(Inheritance.fieldPointer((joint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "target").*); const jcall_N87016_ja = .{ (Inheritance.jx(self.point(x, y)) orelse return Inheritance.none(JReturn_29)) }; break :jcall_N87016 (jcall_N87016_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).set(jcall_N87016_ja[0]); }) orelse return Inheritance.none(JReturn_29));
        _ = value_N87104: { const value_N87104_jo = joint; const value_N87104_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), force_))); Inheritance.fieldPointer((value_N87104_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "maxForce").* = value_N87104_jv; break :value_N87104 {}; };
        Inheritance.fieldPointer((joint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "frequencyHz").* = (if ((frequency > @as(f64, @floatFromInt(@as(i32, 0))))) @as(f32, @floatCast(frequency)) else @as(f32, @floatFromInt(@as(i32, 1))));
        _ = value_N87276: { const value_N87276_jo = joint; const value_N87276_jv = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), damping_))); Inheritance.fieldPointer((value_N87276_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "dampingRatio").* = value_N87276_jv; break :value_N87276 {}; };
        return self.add((Inheritance.jx(Inheritance.call((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "createJoint", .{ joint })) orelse return Inheritance.none(JReturn_29)));
    }
    

    pub fn target(self: *Self, id: i32, x: f64, y: f64) void {
        if (Object.instanceOf(Object.of(Inheritance.cast(?*Joint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return))), MouseJoint)) {
            _ = (Inheritance.jx(jcall_N87643: { const jcall_N87643_jo = ((Inheritance.jx(Inheritance.cast(?*MouseJoint, Inheritance.cast(?*Joint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return)))) orelse return)); const jcall_N87643_ja = .{ (Inheritance.jx(self.point(x, y)) orelse return) }; break :jcall_N87643 (jcall_N87643_jo orelse { Inheritance.raiseNull(); return; }).setTarget(jcall_N87643_ja[0]); }) orelse return);
        }
    }
    

    pub fn remove(self: *Self, id: i32) void {
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return)) {
            const joint: ?*Joint = Inheritance.upcast(?*Joint, Inheritance.cast(?*Joint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, id)) })) orelse return)));
            _ = Inheritance.cast(?*Drive, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drives) orelse { Inheritance.raiseNull(); return; }), "remove", .{ joint })) orelse return));
            _ = (Inheritance.jx((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return; }).destroyJoint(joint)) orelse return);
        }
    }
    

    pub fn pivot(self: *Self, layer: ?*GDGameLayer, x: f64, y: f64, limit: bool, reference: f64, lower: f64, upper: f64, motor: bool, speed: f64, torque_: f64) i32 {
        const JReturn_32 = i32;
        const joint: ?*RevoluteJointDef = (Inheritance.jx(RevoluteJointDef.create()) orelse return Inheritance.none(JReturn_32));
        _ = (Inheritance.jx(jcall_N88183: { const jcall_N88183_jo = joint; const jcall_N88183_ja = .{ JavaRc.rd(self.fixed), JavaRc.rd(((Inheritance.jx(self.attach(layer, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "name").*))) orelse return Inheritance.none(JReturn_32)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).body_Field), (Inheritance.jx(self.point(x, y)) orelse return Inheritance.none(JReturn_32)) }; break :jcall_N88183 (jcall_N88183_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }).initialize(jcall_N88183_ja[0], jcall_N88183_ja[1], jcall_N88183_ja[2]); }) orelse return Inheritance.none(JReturn_32));
        _ = value_N88352: { const value_N88352_jo = joint; const value_N88352_jv = @as(f32, @floatCast(std.math.degreesToRadians(reference))); Inheritance.fieldPointer((value_N88352_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "referenceAngle").* = value_N88352_jv; break :value_N88352 {}; };
        Inheritance.fieldPointer((joint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "enableLimit").* = limit;
        _ = value_N88470: { const value_N88470_jo = joint; const value_N88470_jv = @as(f32, @floatCast(std.math.degreesToRadians(lower))); Inheritance.fieldPointer((value_N88470_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "lowerAngle").* = value_N88470_jv; break :value_N88470 {}; };
        _ = value_N88546: { const value_N88546_jo = joint; const value_N88546_jv = @as(f32, @floatCast(std.math.degreesToRadians(upper))); Inheritance.fieldPointer((value_N88546_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "upperAngle").* = value_N88546_jv; break :value_N88546 {}; };
        Inheritance.fieldPointer((joint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "enableMotor").* = motor;
        _ = value_N88664: { const value_N88664_jo = joint; const value_N88664_jv = @as(f32, @floatCast(std.math.degreesToRadians(speed))); Inheritance.fieldPointer((value_N88664_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "motorSpeed").* = value_N88664_jv; break :value_N88664 {}; };
        Inheritance.fieldPointer((joint orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "maxMotorTorque").* = @as(f32, @floatCast(torque_));
        return self.add((Inheritance.jx(Inheritance.call((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_32); }), "createJoint", .{ joint })) orelse return Inheritance.none(JReturn_32)));
    }
    

    pub fn reactionForce(self: *Self, id: i32) f64 {
        const JReturn_33 = f64;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return Inheritance.none(JReturn_33))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const force_: ?*Vec2 = (Inheritance.jx(Vec2.create()) orelse return Inheritance.none(JReturn_33));
        _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*Joint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return Inheritance.none(JReturn_33))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }), "getReactionForce", .{ @as(f32, @floatFromInt(@as(i32, 60))), force_ })) orelse return Inheritance.none(JReturn_33));
        return @as(f64, @floatCast((force_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).length()));
    }
    

    pub fn body(self: *Self, layer: ?*GDGameLayer) ?*Body {
        const JReturn_34 = ?*Body;
        return Inheritance.upcast(?*Body, Inheritance.upcast(?*Body, JavaRc.rd(((Inheritance.jx(self.attach(layer, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_34); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_34); }), "name").*))) orelse return Inheritance.none(JReturn_34)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_34); }).body_Field)));
    }
    

    pub fn stationary(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_35 = bool;
        return Object.same((Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return Inheritance.none(JReturn_35)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).getType()) orelse return Inheritance.none(JReturn_35)), JavaRc.rd((jclinit_N89566: { if (Inheritance.initialize(BodyType)) return Inheritance.none(JReturn_35); break :jclinit_N89566 Inheritance.Declaring(BodyType, "STATIC").STATIC; })));
    }
    

    pub fn stationaryMode(self: *Self, layer: ?*GDGameLayer) void {
        _ = ((Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return) orelse { Inheritance.raiseNull(); return; }).setType(JavaRc.rd((jclinit_N89688: { if (Inheritance.initialize(BodyType)) return; break :jclinit_N89688 Inheritance.Declaring(BodyType, "STATIC").STATIC; })));
    }
    

    pub fn fixedRotation(self: *Self, layer: ?*GDGameLayer, fixed: bool) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return));
        if (((Inheritance.jx((body_ orelse { Inheritance.raiseNull(); return; }).isFixedRotation()) orelse return) != fixed)) {
            if (fixed) {
                _ = (Inheritance.jx((body_ orelse { Inheritance.raiseNull(); return; }).setAngularVelocity(@as(f32, @floatFromInt(@as(i32, 0))))) orelse return);
            }
            _ = (Inheritance.jx((body_ orelse { Inheritance.raiseNull(); return; }).setFixedRotation(fixed)) orelse return);
            _ = (Inheritance.jx((body_ orelse { Inheritance.raiseNull(); return; }).setAwake(true)) orelse return);
        }
    }
    

    pub fn resizeCircle(self: *Self, layer: ?*GDGameLayer, diameter: i32) void {
        const entry: ?*Entry = Inheritance.upcast(?*Entry, Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
        if ((Object.isNull(entry) or !((entry orelse { Inheritance.raiseNull(); return; }).config orelse { Inheritance.raiseNull(); return; }).circle)) {
            return;
        }
        const circle: ?*CircleShape = (Inheritance.jx(CircleShape.create()) orelse return);
        _ = (Inheritance.jx(jcall_N90305: { const jcall_N90305_jo = JavaRc.rd(Inheritance.fieldPointer((circle orelse { Inheritance.raiseNull(); return; }), "m_p").*); const jcall_N90305_ja = .{ (Inheritance.jx(self.point(((entry orelse { Inheritance.raiseNull(); return; }).config orelse { Inheritance.raiseNull(); return; }).offsetX, ((entry orelse { Inheritance.raiseNull(); return; }).config orelse { Inheritance.raiseNull(); return; }).offsetY)) orelse return) }; break :jcall_N90305 (jcall_N90305_jo orelse { Inheritance.raiseNull(); return; }).set(jcall_N90305_ja[0]); }) orelse return);
        _ = value_N90437: { const value_N90437_jo = circle; const value_N90437_jv = @as(f32, @floatCast(((Inheritance.larger(f64, @as(f64, 0.1), (@as(f64, @floatFromInt(diameter)) * @as(f64, 0.5))) / @as(f64, @floatCast(self.scale)))))); Inheritance.fieldPointer((value_N90437_jo orelse { Inheritance.raiseNull(); return; }), "m_radius").* = value_N90437_jv; break :value_N90437 {}; };
        JavaRc.store(&Inheritance.fieldPointer((JavaRc.rd(((entry orelse { Inheritance.raiseNull(); return; }).config orelse { Inheritance.raiseNull(); return; }).fixture) orelse { Inheritance.raiseNull(); return; }), "shape").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((JavaRc.rd(((entry orelse { Inheritance.raiseNull(); return; }).config orelse { Inheritance.raiseNull(); return; }).fixture) orelse { Inheritance.raiseNull(); return; }), "shape").*), circle));
        _ = (Inheritance.jx(jcall_N90627: { const jcall_N90627_jo = JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field); const jcall_N90627_ja = .{ (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).getFixtureList()) orelse return) }; break :jcall_N90627 (jcall_N90627_jo orelse { Inheritance.raiseNull(); return; }).destroyFixture(jcall_N90627_ja[0]); }) orelse return);
        _ = (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).createFixture(JavaRc.rd(((entry orelse { Inheritance.raiseNull(); return; }).config orelse { Inheritance.raiseNull(); return; }).fixture))) orelse return);
        _ = jcall_N90784: { const jcall_N90784_jo = JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field); const jcall_N90784_ja = .{ (Inheritance.jx(self.center(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*))) orelse return), (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).getAngle()) orelse return) }; break :jcall_N90784 (jcall_N90784_jo orelse { Inheritance.raiseNull(); return; }).setTransform(jcall_N90784_ja[0], jcall_N90784_ja[1]); };
    }
    

    pub fn velocity(self: *Self, layer: ?*GDGameLayer, velocityX: bool) f64 {
        const JReturn_39 = f64;
        const v: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return Inheritance.none(JReturn_39)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }).getLinearVelocity()) orelse return Inheritance.none(JReturn_39)));
        return @as(f64, @floatCast((((if (velocityX) Inheritance.fieldPointer((v orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "x").* else Inheritance.fieldPointer((v orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "y").*)) * self.scale)));
    }
    

    pub fn velocity3(self: *Self, layer: ?*GDGameLayer, x: f64, y: f64) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return));
        _ = (Inheritance.jx(jcall_N91289: { const jcall_N91289_jo = body_; const jcall_N91289_ja = .{ (Inheritance.jx(self.point(x, y)) orelse return) }; break :jcall_N91289 (jcall_N91289_jo orelse { Inheritance.raiseNull(); return; }).setLinearVelocity(jcall_N91289_ja[0]); }) orelse return);
        _ = (body_ orelse { Inheritance.raiseNull(); return; }).setAwake(true);
    }
    

    pub fn damping(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_41 = f64;
        return @as(f64, @floatCast(((Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return Inheritance.none(JReturn_41)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_41); }).getLinearDamping()));
    }
    

    pub fn damping2(self: *Self, layer: ?*GDGameLayer, value: f64) void {
        _ = jcall_N91596: { const jcall_N91596_jo = (Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return); const jcall_N91596_ja = .{ @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value))) }; break :jcall_N91596 (jcall_N91596_jo orelse { Inheritance.raiseNull(); return; }).setLinearDamping(jcall_N91596_ja[0]); };
    }
    

    pub fn torque(self: *Self, layer: ?*GDGameLayer, value: f64) void {
        _ = ((Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return) orelse { Inheritance.raiseNull(); return; }).applyTorque(@as(f32, @floatCast(value)));
    }
    

    pub fn dragging(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_44 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_44)) and ((Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_44))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).dragId > @as(i32, 0)));
    }
    

    pub fn release(self: *Self, layer: ?*GDGameLayer) void {
        if ((Inheritance.jx(self.dragging(layer)) orelse return)) {
            const entry: ?*Entry = Inheritance.upcast(?*Entry, Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
            _ = (Inheritance.jx(self.remove((entry orelse { Inheritance.raiseNull(); return; }).dragId)) orelse return);
            (entry orelse { Inheritance.raiseNull(); return; }).dragId = 0;
        }
    }
    

    pub fn dragButton(self: *Self, layer: ?*GDGameLayer, name: ?*String) void {
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            JavaRc.store(&(JavaRc.rd((Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)) orelse { Inheritance.raiseNull(); return; }).config) orelse { Inheritance.raiseNull(); return; }).button, Inheritance.upcast(@TypeOf((JavaRc.rd((Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)) orelse { Inheritance.raiseNull(); return; }).config) orelse { Inheritance.raiseNull(); return; }).button), name));
        }
    }
    

    pub fn dragSetting(self: *Self, layer: ?*GDGameLayer, property: ?*String, value: f64) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            return;
        }
        const config: ?*Config = Inheritance.upcast(?*Config, JavaRc.rd((Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)) orelse { Inheritance.raiseNull(); return; }).config));
        if ((Inheritance.jx(Inheritance.call(String.literal("SetMaxForce").?, "equals", .{ property })) orelse return)) {
            (config orelse { Inheritance.raiseNull(); return; }).force_Field = value;
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("SetFrequency").?, "equals", .{ property })) orelse return)) {
            (config orelse { Inheritance.raiseNull(); return; }).frequency = value;
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("SetDamping").?, "equals", .{ property })) orelse return)) {
            (config orelse { Inheritance.raiseNull(); return; }).damping_Field = value;
        }
    }
    

    pub fn mass(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_48 = f64;
        if ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_48)) and !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.templates) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }), "name").*) })) orelse return Inheritance.none(JReturn_48)))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return Inheritance.none(JReturn_48)));
        _ = (Inheritance.jx((body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }).setAwake(true)) orelse return Inheritance.none(JReturn_48));
        return @as(f64, @floatCast((body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_48); }).getMass()));
    }
    

    pub fn massCenter(self: *Self, layer: ?*GDGameLayer, horizontal: bool) f64 {
        const JReturn_49 = f64;
        if ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_49)) and !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.templates) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "name").*) })) orelse return Inheritance.none(JReturn_49)))) {
            return @as(f64, @floatFromInt((if (horizontal) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }).CenterX()) orelse return Inheritance.none(JReturn_49)) else (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }).CenterY()) orelse return Inheritance.none(JReturn_49)))));
        }
        const center_: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return Inheritance.none(JReturn_49)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }).getWorldCenter()) orelse return Inheritance.none(JReturn_49)));
        return @as(f64, @floatCast((((if (horizontal) Inheritance.fieldPointer((center_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "x").* else Inheritance.fieldPointer((center_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_49); }), "y").*)) * self.scale)));
    }
    

    pub fn impulseToward(self: *Self, layer: ?*GDGameLayer, magnitude: f64, x: f64, y: f64, px: f64, py: f64) void {
        const position: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx(((Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return) orelse { Inheritance.raiseNull(); return; }).getPosition()) orelse return));
        const angle: f64 = std.math.atan2(((y / @as(f64, @floatCast(self.scale))) - @as(f64, @floatCast(Inheritance.fieldPointer((position orelse { Inheritance.raiseNull(); return; }), "y").*))), ((x / @as(f64, @floatCast(self.scale))) - @as(f64, @floatCast(Inheritance.fieldPointer((position orelse { Inheritance.raiseNull(); return; }), "x").*))));
        _ = self.impulseAt(layer, (magnitude * @cos(angle)), (magnitude * @sin(angle)), px, py);
    }
    

    pub fn impulseAt(self: *Self, layer: ?*GDGameLayer, x: f64, y: f64, px: f64, py: f64) void {
        _ = jcall_N94411: { const jcall_N94411_jo = (Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return); const jcall_N94411_ja = .{ (Inheritance.jx(Vec2.of(@as(f32, @floatCast(x)), @as(f32, @floatCast(y)))) orelse return), (Inheritance.jx(self.point(px, py)) orelse return) }; break :jcall_N94411 (jcall_N94411_jo orelse { Inheritance.raiseNull(); return; }).applyLinearImpulse(jcall_N94411_ja[0], jcall_N94411_ja[1]); };
    }
    

    pub fn forceAt(self: *Self, layer: ?*GDGameLayer, x: f64, y: f64, px: f64, py: f64) void {
        _ = jcall_N94704: { const jcall_N94704_jo = (Inheritance.jx(Inheritance.call(self, "body", .{ layer })) orelse return); const jcall_N94704_ja = .{ (Inheritance.jx(Vec2.of(@as(f32, @floatCast(x)), @as(f32, @floatCast(y)))) orelse return), (Inheritance.jx(self.point(px, py)) orelse return) }; break :jcall_N94704 (jcall_N94704_jo orelse { Inheritance.raiseNull(); return; }).applyForce(jcall_N94704_ja[0], jcall_N94704_ja[1]); };
    }
    

    pub fn dynamic(self: *Self, layer: ?*GDGameLayer) void {
        _ = (JavaRc.rd(((Inheritance.jx(self.attach(layer, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "name").*))) orelse return) orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).setType(JavaRc.rd((jclinit_N95092: { if (Inheritance.initialize(BodyType)) return; break :jclinit_N95092 Inheritance.Declaring(BodyType, "DYNAMIC").DYNAMIC; })));
    }
    

    pub fn force(self: *Self, layer: ?*GDGameLayer, strength: f64, x: f64, y: f64, px: f64, py: f64) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, JavaRc.rd(((Inheritance.jx(self.attach(layer, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "name").*))) orelse return) orelse { Inheritance.raiseNull(); return; }).body_Field));
        const direction: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx(jcall_N95295: { const jcall_N95295_jo = (Inheritance.jx(self.point(x, y)) orelse return); const jcall_N95295_ja = .{ (Inheritance.jx((body_ orelse { Inheritance.raiseNull(); return; }).getPosition()) orelse return) }; break :jcall_N95295 (jcall_N95295_jo orelse { Inheritance.raiseNull(); return; }).sub(jcall_N95295_ja[0]); }) orelse return));
        if (((Inheritance.jx((direction orelse { Inheritance.raiseNull(); return; }).normalize()) orelse return) > @as(f32, @floatFromInt(@as(i32, 0))))) {
            _ = (Inheritance.jx(jcall_N95451: { const jcall_N95451_jo = body_; const jcall_N95451_ja = .{ (Inheritance.jx((direction orelse { Inheritance.raiseNull(); return; }).mulLocal(@as(f32, @floatCast(strength)))) orelse return), (Inheritance.jx(self.point(px, py)) orelse return) }; break :jcall_N95451 (jcall_N95451_jo orelse { Inheritance.raiseNull(); return; }).applyForce(jcall_N95451_ja[0], jcall_N95451_ja[1]); }) orelse return);
        }
    }
    

    pub fn touching__GDGameLayer_ArrayList_boolean(self: *Self, layer: ?*GDGameLayer, others: ?*ArrayList, started: bool) bool {
        const JReturn_55 = bool;
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, others)) orelse return Inheritance.none(JReturn_55))) |other| {
            const jrcl_N95725 = JavaRc.enter(); defer JavaRc.leave(jrcl_N95725);
            _ = JavaRc.rd(other);
            if ((Inheritance.jx(Inheritance.call(self, "touching", .{ layer, other, started })) orelse return Inheritance.none(JReturn_55))) {
                return true;
            }
        }
        return false;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn touching__GDGameLayer_GDGameLayer_boolean(self: *Self, layer: ?*GDGameLayer, other: ?*GDGameLayer, started: bool) bool {
        const JReturn_57 = bool;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_57))) {
            return false;
        }
        const entry: ?*Entry = Inheritance.upcast(?*Entry, Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_57))));
        if (!(entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).trackingContacts) {
            (entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).trackingContacts = true;
            _ = (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).contacts) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).sample(JavaRc.rd((entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).body_Field))) orelse return Inheritance.none(JReturn_57));
        }
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "containsKey", .{ other })) orelse return Inheritance.none(JReturn_57)) and (Inheritance.jx(jcall_N96302: { const jcall_N96302_jo = JavaRc.rd((entry orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).contacts); const jcall_N96302_ja = .{ JavaRc.rd((Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }), "get", .{ other })) orelse return Inheritance.none(JReturn_57))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).body_Field), started }; break :jcall_N96302 (jcall_N96302_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_57); }).touching(jcall_N96302_ja[0], jcall_N96302_ja[1]); }) orelse return Inheritance.none(JReturn_57)));
    }
    

    // throws Exception
    pub fn step(self: *Self, state: ?*GDInstructionState, elapsed: i64) void {
        @setEvalBranchQuota(6256);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.contactQueries) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        const it: ?*Iterator = Inheritance.upcast(?*Iterator, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "keySet", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "iterator", .{  })) orelse return));
        while ((Inheritance.jx(Inheritance.call((it orelse { Inheritance.raiseNull(); return; }), "hasNext", .{  })) orelse return)) {
            const jrcl_N96616 = JavaRc.enter(); defer JavaRc.leave(jrcl_N96616);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((it orelse { Inheritance.raiseNull(); return; }), "next", .{  })) orelse return)));
            const entry: ?*Entry = Inheritance.upcast(?*Entry, Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
            if ((((entry orelse { Inheritance.raiseNull(); return; }).seen == self.frame) and !(Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
                const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
                const moved: bool = (((((entry orelse { Inheritance.raiseNull(); return; }).x != (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).X()) orelse return)) or ((entry orelse { Inheritance.raiseNull(); return; }).y != (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Y()) orelse return)))) and ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "eventForces").*) orelse { Inheritance.raiseNull(); return; }).speed(layer)) orelse return) > @as(f64, @floatFromInt(@as(i32, 0)))));
                if ((moved or (@as(i32, (entry orelse { Inheritance.raiseNull(); return; }).angle) != @as(i32, (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return))))) {
                    const position: ?*Vec2 = Inheritance.upcast(?*Vec2, (if (moved) Inheritance.upcast(?*Vec2, (Inheritance.jx(self.center(anyType)) orelse return)) else Inheritance.upcast(?*Vec2, (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).getPosition()) orelse return))));
                    _ = (Inheritance.jx(jcall_N97338: { const jcall_N97338_jo = JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field); const jcall_N97338_ja = .{ position, @as(f32, @floatCast(std.math.degreesToRadians(@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)))))) }; break :jcall_N97338 (jcall_N97338_jo orelse { Inheritance.raiseNull(); return; }).setTransform(jcall_N97338_ja[0], jcall_N97338_ja[1]); }) orelse return);
                    _ = (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).setAwake(true)) orelse return);
                }
            }
            if ((((entry orelse { Inheritance.raiseNull(); return; }).seen != self.frame) or (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
                const joints: ?*Iterator = Inheritance.upcast(?*Iterator, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.joints) orelse { Inheritance.raiseNull(); return; }), "values", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "iterator", .{  })) orelse return));
                while ((Inheritance.jx(Inheritance.call((joints orelse { Inheritance.raiseNull(); return; }), "hasNext", .{  })) orelse return)) {
                    const jrcl_N97680 = JavaRc.enter(); defer JavaRc.leave(jrcl_N97680);
                    const joint: ?*Joint = Inheritance.upcast(?*Joint, Inheritance.cast(?*Joint, (Inheritance.jx(Inheritance.call((joints orelse { Inheritance.raiseNull(); return; }), "next", .{  })) orelse return)));
                    if ((Object.same((Inheritance.jx((joint orelse { Inheritance.raiseNull(); return; }).getBodyB()) orelse return), JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field)) or Object.same((Inheritance.jx((joint orelse { Inheritance.raiseNull(); return; }).getBodyA()) orelse return), JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field)))) {
                        _ = Inheritance.cast(?*Drive, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drives) orelse { Inheritance.raiseNull(); return; }), "remove", .{ joint })) orelse return));
                        _ = (Inheritance.jx(Inheritance.call((joints orelse { Inheritance.raiseNull(); return; }), "remove", .{  })) orelse return);
                    }
                }
                _ = (Inheritance.jx((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return; }).destroyBody(JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field))) orelse return);
                _ = (Inheritance.jx(Inheritance.call((it orelse { Inheritance.raiseNull(); return; }), "remove", .{  })) orelse return);
                continue;
            }
            const config: ?*Config = Inheritance.upcast(?*Config, JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).config));
            if (((Inheritance.jx(Inheritance.call((JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).activationName) orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) > @as(i32, 0))) {
                const active: bool = (Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "enabled", .{ layer, JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).activationName) })) orelse return);
                if (((Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).isActive()) orelse return) != active)) {
                    if (active) {
                        _ = (Inheritance.jx(jcall_N98345: { const jcall_N98345_jo = JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field); const jcall_N98345_ja = .{ (Inheritance.jx(self.center(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*))) orelse return), @as(f32, @floatCast(std.math.degreesToRadians(@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)))))) }; break :jcall_N98345 (jcall_N98345_jo orelse { Inheritance.raiseNull(); return; }).setTransform(jcall_N98345_ja[0], jcall_N98345_ja[1]); }) orelse return);
                        _ = (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).setAwake(true)) orelse return);
                    }
                    _ = (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).setActive(active)) orelse return);
                }
                if (!active) {
                    if (((entry orelse { Inheritance.raiseNull(); return; }).dragId > @as(i32, 0))) {
                        _ = (Inheritance.jx(self.remove((entry orelse { Inheritance.raiseNull(); return; }).dragId)) orelse return);
                        (entry orelse { Inheritance.raiseNull(); return; }).dragId = 0;
                    }
                    _ = (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).contacts) orelse { Inheritance.raiseNull(); return; }).begin(JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field))) orelse return);
                    continue;
                }
            }
            if ((entry orelse { Inheritance.raiseNull(); return; }).trackingContacts) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.contactQueries) orelse { Inheritance.raiseNull(); return; }), "add", .{ entry })) orelse return);
            }
            if (!(config orelse { Inheritance.raiseNull(); return; }).draggable) {
                continue;
            }
            if (((((entry orelse { Inheritance.raiseNull(); return; }).dragId == @as(i32, 0)) and Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "touchStarted").*) and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).pointerDown1(JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).button))) orelse return))) {
                _ = value_N99094: { const value_N99094_jo = entry; const value_N99094_jv = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).physicsPress(layer)) orelse return); Inheritance.fieldPointer((value_N99094_jo orelse { Inheritance.raiseNull(); return; }), "dragPointer").* = value_N99094_jv; break :value_N99094 {}; };
                if (((entry orelse { Inheritance.raiseNull(); return; }).dragPointer != (jclinit_N99192: { if (Inheritance.initialize(GDInstructionState)) return; break :jclinit_N99192 Inheritance.Declaring(GDInstructionState, "NO_PHYSICS_POINTER").NO_PHYSICS_POINTER; }))) {
                    _ = value_N99220: { const value_N99220_jo = entry; const value_N99220_jv = (Inheritance.jx(self.mouse(layer, (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).physicsPointer(layer, (entry orelse { Inheritance.raiseNull(); return; }).dragPointer, true, true)) orelse return), (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).physicsPointer(layer, (entry orelse { Inheritance.raiseNull(); return; }).dragPointer, true, false)) orelse return), (config orelse { Inheritance.raiseNull(); return; }).force_Field, (config orelse { Inheritance.raiseNull(); return; }).frequency, (config orelse { Inheritance.raiseNull(); return; }).damping_Field)) orelse return); Inheritance.fieldPointer((value_N99220_jo orelse { Inheritance.raiseNull(); return; }), "dragId").* = value_N99220_jv; break :value_N99220 {}; };
                }
            }
            if (((entry orelse { Inheritance.raiseNull(); return; }).dragId > @as(i32, 0))) {
                if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).pointerDown1(JavaRc.rd((config orelse { Inheritance.raiseNull(); return; }).button))) orelse return) and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).physicsHeld((entry orelse { Inheritance.raiseNull(); return; }).dragPointer)) orelse return))) {
                    _ = (Inheritance.jx(self.target((entry orelse { Inheritance.raiseNull(); return; }).dragId, (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).physicsPointer(layer, (entry orelse { Inheritance.raiseNull(); return; }).dragPointer, false, true)) orelse return), (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).physicsPointer(layer, (entry orelse { Inheritance.raiseNull(); return; }).dragPointer, false, false)) orelse return))) orelse return);
                } else {
                    _ = (Inheritance.jx(self.remove((entry orelse { Inheritance.raiseNull(); return; }).dragId)) orelse return);
                    (entry orelse { Inheritance.raiseNull(); return; }).dragId = 0;
                }
            }
        }
        if ((elapsed <= @as(i64, 0))) {
            return;
        }
        if ((self.rate == @as(f64, @floatFromInt(@as(i32, 0))))) {
            _ = (Inheritance.jx((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return; }).clearForces()) orelse return);
            return;
        }
        const seconds: f32 = @as(f32, @floatCast((((@as(f64, @floatFromInt(Inheritance.smaller(i64, @as(i64, 100), elapsed))) * self.rate) / @as(f64, @floatFromInt(@as(i32, 1000)))))));
        for ((Inheritance.jx(Inheritance.forEachItems(?*Entry, JavaRc.rd(self.contactQueries))) orelse return)) |entry| {
            const jrcl_N100211 = JavaRc.enter(); defer JavaRc.leave(jrcl_N100211);
            _ = JavaRc.rd(entry);
            _ = (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).contacts) orelse { Inheritance.raiseNull(); return; }).begin(JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field))) orelse return);
        }
        const steps: i32 = Inheritance.smaller(i32, @as(i32, 60), Inheritance.larger(i32, @as(i32, 1), Inheritance.toInteger(i32, @ceil(@as(f64, @floatCast((seconds * @as(f32, @floatFromInt(@as(i32, 60))))))))));
        {
            var frameIndex: i32 = 0;
            while ((frameIndex < steps)) : (frameIndex +%= 1) {
            const jrcl_N100487 = JavaRc.enter(); defer JavaRc.leave(jrcl_N100487);
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.drives) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                for ((Inheritance.jx(Inheritance.forEachItems(?*Joint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drives) orelse { Inheritance.raiseNull(); return; }), "keySet", .{  })) orelse return))) orelse return)) |joint| {
                    const jrcl_N100538 = JavaRc.enter(); defer JavaRc.leave(jrcl_N100538);
                    _ = JavaRc.rd(joint);
                    _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*Drive, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drives) orelse { Inheritance.raiseNull(); return; }), "get", .{ joint })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "step", .{ joint, (seconds / @as(f32, @floatFromInt(steps))) })) orelse return);
                }
            }
            if ((seconds > @as(f32, @floatFromInt(@as(i32, 0))))) {
                self.inverseStep = (@as(f32, @floatFromInt(steps)) / seconds);
            }
            _ = (Inheritance.jx((JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return; }).step(JavaRc.rd(self.world), (seconds / @as(f32, @floatFromInt(steps))), 8, 4)) orelse return);
            for ((Inheritance.jx(Inheritance.forEachItems(?*Entry, JavaRc.rd(self.contactQueries))) orelse return)) |entry| {
                const jrcl_N100894 = JavaRc.enter(); defer JavaRc.leave(jrcl_N100894);
                _ = JavaRc.rd(entry);
                _ = (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).contacts) orelse { Inheritance.raiseNull(); return; }).sample(JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field))) orelse return);
            }
            }
        }
        _ = (Inheritance.jx((JavaRc.rd(self.world) orelse { Inheritance.raiseNull(); return; }).clearForces()) orelse return);
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "keySet", .{  })) orelse return))) orelse return)) |layer| {
            const jrcl_N101134 = JavaRc.enter(); defer JavaRc.leave(jrcl_N101134);
            _ = JavaRc.rd(layer);
            const entry: ?*Entry = Inheritance.upcast(?*Entry, Inheritance.cast(?*Entry, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
            if ((!(Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).isActive()) orelse return) or Object.same((Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).getType()) orelse return), JavaRc.rd((jclinit_N101317: { if (Inheritance.initialize(BodyType)) return; break :jclinit_N101317 Inheritance.Declaring(BodyType, "STATIC").STATIC; }))))) {
                continue;
            }
            const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
            const position: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).getPosition()) orelse return));
            _ = value_N101483: { const value_N101483_jo = entry; const value_N101483_jv = Inheritance.rounded(i32, ((Inheritance.fieldPointer((position orelse { Inheritance.raiseNull(); return; }), "x").* * self.scale) - (@as(f32, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "width").*)) * @as(f32, 0.5)))); Inheritance.fieldPointer((value_N101483_jo orelse { Inheritance.raiseNull(); return; }), "x").* = value_N101483_jv; break :value_N101483 {}; };
            _ = value_N101624: { const value_N101624_jo = entry; const value_N101624_jv = Inheritance.rounded(i32, ((Inheritance.fieldPointer((position orelse { Inheritance.raiseNull(); return; }), "y").* * self.scale) - (@as(f32, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "height").*)) * @as(f32, 0.5)))); Inheritance.fieldPointer((value_N101624_jo orelse { Inheritance.raiseNull(); return; }), "y").* = value_N101624_jv; break :value_N101624 {}; };
            _ = value_N101765: { const value_N101765_jo = entry; const value_N101765_jv = Inheritance.number(i16, Inheritance.rounded(i64, Inheritance.floatRemainder(f64, std.math.radiansToDegrees(@as(f64, @floatCast((Inheritance.jx((JavaRc.rd((entry orelse { Inheritance.raiseNull(); return; }).body_Field) orelse { Inheritance.raiseNull(); return; }).getAngle()) orelse return)))), @as(f64, @floatFromInt(@as(i32, 360)))))); Inheritance.fieldPointer((value_N101765_jo orelse { Inheritance.raiseNull(); return; }), "angle").* = value_N101765_jv; break :value_N101765 {}; };
            _ = (Inheritance.jx(jcall_N101907: { const jcall_N101907_jo = layer; const jcall_N101907_ja = .{ (entry orelse { Inheritance.raiseNull(); return; }).x, (entry orelse { Inheritance.raiseNull(); return; }).y, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N101907 (jcall_N101907_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N101907_ja[0], jcall_N101907_ja[1], jcall_N101907_ja[2]); }) orelse return);
            if ((@as(i32, (entry orelse { Inheritance.raiseNull(); return; }).angle) != @as(i32, (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)))) {
                _ = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).setAngle2((entry orelse { Inheritance.raiseNull(); return; }).angle, layer)) orelse return);
            }
            _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).updateGDObject(elapsed)) orelse return);
            _ = value_N102177: { const value_N102177_jo = entry; const value_N102177_jv = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return); Inheritance.fieldPointer((value_N102177_jo orelse { Inheritance.raiseNull(); return; }), "angle").* = value_N102177_jv; break :value_N102177 {}; };
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraTargets) orelse { Inheritance.raiseNull(); return; }), "keySet", .{  })) orelse return))) orelse return)) |camera| {
            const jrcl_N102294 = JavaRc.enter(); defer JavaRc.leave(jrcl_N102294);
            _ = JavaRc.rd(camera);
            const target_: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraTargets) orelse { Inheritance.raiseNull(); return; }), "get", .{ camera })) orelse return)));
            if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ target_ })) orelse return) and !(Inheritance.jx((target_ orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
                const focus: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((target_ orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
                const util: ?*GDUtil = Inheritance.upcast(?*GDUtil, (Inheritance.jx(GDUtil.getInstance()) orelse return));
                _ = (Inheritance.jx(jcall_N102588: { const jcall_N102588_jo = state; const jcall_N102588_ja = .{ camera, (((Inheritance.jx((focus orelse { Inheritance.raiseNull(); return; }).X()) orelse return) +% @divTrunc(Inheritance.fieldPointer((focus orelse { Inheritance.raiseNull(); return; }), "width").*, @as(i32, 2))) -% @divTrunc((Inheritance.jx((util orelse { Inheritance.raiseNull(); return; }).SceneWindowWidth()) orelse return), @as(i32, 2))), (((Inheritance.jx((focus orelse { Inheritance.raiseNull(); return; }).Y()) orelse return) +% @divTrunc(Inheritance.fieldPointer((focus orelse { Inheritance.raiseNull(); return; }), "height").*, @as(i32, 2))) -% @divTrunc((Inheritance.jx((util orelse { Inheritance.raiseNull(); return; }).SceneWindowHeight()) orelse return), @as(i32, 2))) }; break :jcall_N102588 (jcall_N102588_jo orelse { Inheritance.raiseNull(); return; }).centerWorldView(jcall_N102588_ja[0], jcall_N102588_ja[1], jcall_N102588_ja[2]); }) orelse return);
            }
        }
        _ = Inheritance.call((JavaRc.rd(self.cameraTargets) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    pub const Config = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Config";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        activationName: ?*String = null,
        body_Field: ?*BodyDef = null,
        fixture: ?*FixtureDef = null,
        anchors: ?*HashMap = null,
        circle: bool = false,
        width: f64 = 0.0,
        height: f64 = 0.0,
        offsetX: f64 = 0.0,
        offsetY: f64 = 0.0,
        draggable: bool = false,
        button: ?*String = null,
        force_Field: f64 = 0.0,
        frequency: f64 = 0.0,
        damping_Field: f64 = 0.0,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.activationName, String.literal(""));
            JavaRc.store(&this.body_Field, (Inheritance.jx(BodyDef.create()) orelse return));
            JavaRc.store(&this.fixture, (Inheritance.jx(FixtureDef.create()) orelse return));
            JavaRc.store(&this.anchors, (Inheritance.jx(HashMap.create()) orelse return));
            
            
            
            
            
            
            JavaRc.store(&this.button, String.literal("Left"));
            
            
            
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
    pub const Entry = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Entry";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        body_Field: ?*Body = null,
        config: ?*Config = null,
        x: i32 = 0,
        y: i32 = 0,
        angle: i16 = 0,
        seen: i32 = 0,
        dragId: i32 = 0,
        dragPointer: i32 = 0,
        trackingContacts: bool = false,
        contacts: ?*GDPhysicsContacts = null,

    fn initFields(this: *Self1) void {
            
            
            
            
            
            
            
            this.dragPointer = (jclinit_N68242: { if (Inheritance.initialize(GDInstructionState)) return; break :jclinit_N68242 Inheritance.Declaring(GDInstructionState, "NO_PHYSICS_POINTER").NO_PHYSICS_POINTER; });
            
            JavaRc.store(&this.contacts, (Inheritance.jx(GDPhysicsContacts.create()) orelse return));
    }
        

        pub fn create3(body_: ?*Body, config: ?*Config, anyType: ?*GDObject) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(body_, config, anyType);
            return this;
        }

        pub fn jinit3(this: *Self1, body_: ?*Body, config: ?*Config, anyType: ?*GDObject) void {
            _ = &this;
            this.initFields(); if (Inheritance.thrown()) return;
            JavaRc.store(&this.body_Field, Inheritance.upcast(@TypeOf(this.body_Field), body_));
            JavaRc.store(&this.config, config);
            this.x = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).X()) orelse return);
            this.y = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Y()) orelse return);
            this.angle = (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return);
        }
    };
    // collision filtering, while a bounded impulse follows the requested relative pose.
    pub const Drive = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Drive";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        offset: ?*Vec2 = null,
        angle: f32 = 0.0,
        force_Field: f32 = 0.0,
        torque_Field: f32 = 0.0,
        correction: f32 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
    }
        

        pub fn create2(data: ?*GDInstruction, scale: f32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit2(data, scale);
            return this;
        }

        pub fn jinit2(this: *Self1, data: ?*GDInstruction, scale: f32) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.offset, Inheritance.upcast(@TypeOf(this.offset), (Inheritance.jx(Vec2.of((@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(3)) orelse return))) / scale), (@as(f32, @floatCast((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(4)) orelse return))) / scale))) orelse return)));
            this.angle = @as(f32, @floatCast(std.math.degreesToRadians((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(5)) orelse return))));
            this.force_Field = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(6)) orelse return))));
            this.torque_Field = @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(7)) orelse return))));
            this.correction = (if (((Inheritance.jx(Inheritance.call(((Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).p(8)) orelse return) orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) == @as(i32, 0))) @as(f32, 0.3) else @as(f32, @floatCast(Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), (Inheritance.jx((data orelse { Inheritance.raiseNull(); return; }).n(8)) orelse return))))));
        }
        

        pub fn step(self: *Self1, joint: ?*Joint, dt: f32) void {
            const a: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx((joint orelse { Inheritance.raiseNull(); return; }).getBodyA()) orelse return));
            const b: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx((joint orelse { Inheritance.raiseNull(); return; }).getBodyB()) orelse return));
            const target_: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx((a orelse { Inheritance.raiseNull(); return; }).getWorldPoint(JavaRc.rd(self.offset))) orelse return));
            const @"error": ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx(jcall_N78064: { const jcall_N78064_jo = target_; const jcall_N78064_ja = .{ (Inheritance.jx((b orelse { Inheritance.raiseNull(); return; }).getPosition()) orelse return) }; break :jcall_N78064 (jcall_N78064_jo orelse { Inheritance.raiseNull(); return; }).sub(jcall_N78064_ja[0]); }) orelse return));
            const desired: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx(jcall_N78155: { const jcall_N78155_jo = (Inheritance.jx(jcall_N78170: { const jcall_N78170_jo = (Inheritance.jx((@"error" orelse { Inheritance.raiseNull(); return; }).mulLocal((self.correction / dt))) orelse return); const jcall_N78170_ja = .{ (Inheritance.jx((a orelse { Inheritance.raiseNull(); return; }).getLinearVelocityFromWorldPoint(target_)) orelse return) }; break :jcall_N78170 (jcall_N78170_jo orelse { Inheritance.raiseNull(); return; }).addLocal(jcall_N78170_ja[0]); }) orelse return); const jcall_N78155_ja = .{ (Inheritance.jx((b orelse { Inheritance.raiseNull(); return; }).getLinearVelocity()) orelse return) }; break :jcall_N78155 (jcall_N78155_jo orelse { Inheritance.raiseNull(); return; }).subLocal(jcall_N78155_ja[0]); }) orelse return));
            const speed: f32 = (Inheritance.jx((desired orelse { Inheritance.raiseNull(); return; }).normalize()) orelse return);
            const arm: f32 = (Inheritance.jx(Vec2.cross((Inheritance.jx(jcall_N78437: { const jcall_N78437_jo = target_; const jcall_N78437_ja = .{ (Inheritance.jx((a orelse { Inheritance.raiseNull(); return; }).getWorldCenter()) orelse return) }; break :jcall_N78437 (jcall_N78437_jo orelse { Inheritance.raiseNull(); return; }).sub(jcall_N78437_ja[0]); }) orelse return), desired)) orelse return);
            const inverse: f32 = ((Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return; }), "m_invMass").* + Inheritance.fieldPointer((b orelse { Inheritance.raiseNull(); return; }), "m_invMass").*) + ((arm * arm) * Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return; }), "m_invI").*));
            if (((inverse > @as(f32, @floatFromInt(@as(i32, 0)))) and (speed > @as(f32, @floatFromInt(@as(i32, 0)))))) {
                const impulse: ?*Vec2 = Inheritance.upcast(?*Vec2, (Inheritance.jx(jcall_N78742: { const jcall_N78742_jo = desired; const jcall_N78742_ja = .{ Inheritance.smaller(f32, (self.force_Field * dt), (speed / inverse)) }; break :jcall_N78742 (jcall_N78742_jo orelse { Inheritance.raiseNull(); return; }).mulLocal(jcall_N78742_ja[0]); }) orelse return));
                _ = (Inheritance.jx(jcall_N78873: { const jcall_N78873_jo = b; const jcall_N78873_ja = .{ impulse, (Inheritance.jx((b orelse { Inheritance.raiseNull(); return; }).getWorldCenter()) orelse return) }; break :jcall_N78873 (jcall_N78873_jo orelse { Inheritance.raiseNull(); return; }).applyLinearImpulse(jcall_N78873_ja[0], jcall_N78873_ja[1]); }) orelse return);
                _ = (Inheritance.jx(jcall_N78942: { const jcall_N78942_jo = a; const jcall_N78942_ja = .{ (Inheritance.jx((impulse orelse { Inheritance.raiseNull(); return; }).negate()) orelse return), target_ }; break :jcall_N78942 (jcall_N78942_jo orelse { Inheritance.raiseNull(); return; }).applyLinearImpulse(jcall_N78942_ja[0], jcall_N78942_ja[1]); }) orelse return);
            }
            const angularInverse: f32 = (Inheritance.fieldPointer((a orelse { Inheritance.raiseNull(); return; }), "m_invI").* + Inheritance.fieldPointer((b orelse { Inheritance.raiseNull(); return; }), "m_invI").*);
            if ((angularInverse > @as(f32, @floatFromInt(@as(i32, 0))))) {
                const delta: f32 = (((Inheritance.jx((a orelse { Inheritance.raiseNull(); return; }).getAngle()) orelse return) + self.angle) - (Inheritance.jx((b orelse { Inheritance.raiseNull(); return; }).getAngle()) orelse return));
                const required: f32 = ((((((delta * self.correction) / dt) + (Inheritance.jx((a orelse { Inheritance.raiseNull(); return; }).getAngularVelocity()) orelse return)) - (Inheritance.jx((b orelse { Inheritance.raiseNull(); return; }).getAngularVelocity()) orelse return))) / angularInverse);
                const impulse: f32 = Inheritance.larger(f32, ((-self.torque_Field) * dt), Inheritance.smaller(f32, (self.torque_Field * dt), required));
                _ = (Inheritance.jx((b orelse { Inheritance.raiseNull(); return; }).applyAngularImpulse(impulse)) orelse return);
                _ = (Inheritance.jx((a orelse { Inheritance.raiseNull(); return; }).applyAngularImpulse((-impulse))) orelse return);
            }
        }
    };
};

