// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const AABB = @import("org/jbox2d/collision/AABB.zig").AABB;
const Collision = @import("org/jbox2d/collision/Collision.zig").Collision;
const Distance = @import("org/jbox2d/collision/Distance.zig").Distance;
const TimeOfImpact = @import("org/jbox2d/collision/TimeOfImpact.zig").TimeOfImpact;
const Mat22 = @import("org/jbox2d/common/Mat22.zig").Mat22;
const Mat33 = @import("org/jbox2d/common/Mat33.zig").Mat33;
const Rot = @import("org/jbox2d/common/Rot.zig").Rot;
const Vec2 = @import("org/jbox2d/common/Vec2.zig").Vec2;
const Vec3 = @import("org/jbox2d/common/Vec3.zig").Vec3;
const World = @import("org/jbox2d/dynamics/World.zig").World;
const Contact = @import("org/jbox2d/dynamics/contacts/Contact.zig").Contact;
const IDynamicStack = @import("org/jbox2d/pooling/IDynamicStack.zig").IDynamicStack;
const IWorldPool = @import("org/jbox2d/pooling/IWorldPool.zig").IWorldPool;
const DefaultWorldPool = @import("org/jbox2d/pooling/normal/DefaultWorldPool.zig").DefaultWorldPool;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;

// Keep solver scratch objects scoped to one Box2D step. 
pub const GDPhysicsPool = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDPhysicsPool";
    pub const java_numeric_methods = .{ .{ "popVec2", "popVec2" }, .{ "pushVec2", "pushVec2" }, .{ "popVec3", "popVec3" }, .{ "pushVec3", "pushVec3" }, .{ "popMat22", "popMat22" }, .{ "pushMat22", "pushMat22" }, .{ "popMat33", "popMat33" }, .{ "pushMat33", "pushMat33" }, };
    pub const java_virtual = true;
    pub const java_interfaces = .{ IWorldPool };
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pool: ?*DefaultWorldPool = null,
    rotationStack: ?*ArrayList = null,
    vectorStack: ?*ArrayList = null,
    rotations: i32 = 0,
    vectors: i32 = 0,
    // Implements IWorldPool

    fn initFields(this: *Self) void {
        JavaRc.store(&this.pool, (Inheritance.jx(DefaultWorldPool.create2(Inheritance.Declaring(World, "WORLD_POOL_SIZE").WORLD_POOL_SIZE, Inheritance.Declaring(World, "WORLD_POOL_CONTAINER_SIZE").WORLD_POOL_CONTAINER_SIZE)) orelse return));
        JavaRc.store(&this.rotationStack, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.vectorStack, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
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
    

    pub fn step(self: *Self, world: ?*World, seconds: f32, velocityIterations: i32, positionIterations: i32) void {
        const startRotations: i32 = self.rotations;
        const startVectors: i32 = self.vectors;
        _ = (Inheritance.jx((world orelse { Inheritance.raiseNull(); return; }).step(seconds, velocityIterations, positionIterations)) orelse return);
        if ((self.rotations > startRotations)) {
            _ = (Inheritance.jx(self.pushRot((self.rotations -% startRotations))) orelse return);
        }
        if ((self.vectors > startVectors)) {
            _ = (Inheritance.jx(Inheritance.call(self, "pushVec2", .{ (self.vectors -% startVectors) })) orelse return);
        }
    }
    

    pub fn popRot(self: *Self) ?*Rot {
        const JReturn_2 = ?*Rot;
        if ((self.rotations == (Inheritance.jx(Inheritance.call((JavaRc.rd(self.rotationStack) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "size", .{  })) orelse return Inheritance.none(JReturn_2)))) {
            _ = (Inheritance.jx(jcall_N66813: { const jcall_N66813_jo = JavaRc.rd(self.rotationStack); const jcall_N66813_ja = .{ (Inheritance.jx(Rot.create()) orelse return Inheritance.none(JReturn_2)) }; break :jcall_N66813 Inheritance.call((jcall_N66813_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "add", jcall_N66813_ja); }) orelse return Inheritance.none(JReturn_2));
        }
        return Inheritance.upcast(?*Rot, Inheritance.cast(?*Rot, jcall_N66867: { const jcall_N66867_jo = JavaRc.rd(self.rotationStack); const jcall_N66867_ja = .{ value_N66897: { const value_N66897_value = self.rotations; self.rotations +%= 1; break :value_N66897 value_N66897_value; } }; break :jcall_N66867 Inheritance.call((jcall_N66867_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "get", jcall_N66867_ja); }));
    }
    

    pub fn pushRot(self: *Self, count: i32) void {
        if (((count < @as(i32, 0)) or (count > self.rotations))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Rotation pool underflow") })) orelse return)); return; }
        }
        self.rotations = (self.rotations -% count);
    }
    

    pub fn popVec2(self: *Self) ?*Vec2 {
        const JReturn_4 = ?*Vec2;
        if ((self.vectors == (Inheritance.jx(Inheritance.call((JavaRc.rd(self.vectorStack) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "size", .{  })) orelse return Inheritance.none(JReturn_4)))) {
            _ = (Inheritance.jx(jcall_N67205: { const jcall_N67205_jo = JavaRc.rd(self.vectorStack); const jcall_N67205_ja = .{ (Inheritance.jx(Vec2.create()) orelse return Inheritance.none(JReturn_4)) }; break :jcall_N67205 Inheritance.call((jcall_N67205_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "add", jcall_N67205_ja); }) orelse return Inheritance.none(JReturn_4));
        }
        return Inheritance.upcast(?*Vec2, Inheritance.cast(?*Vec2, jcall_N67259: { const jcall_N67259_jo = JavaRc.rd(self.vectorStack); const jcall_N67259_ja = .{ value_N67289: { const value_N67289_value = self.vectors; self.vectors +%= 1; break :value_N67289 value_N67289_value; } }; break :jcall_N67259 Inheritance.call((jcall_N67259_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "get", jcall_N67259_ja); }));
    }
    

    pub fn popVec2Array(self: *Self, count: i32) []?*Vec2 {
        const JReturn_5 = []?*Vec2;
        const values: []?*Vec2 = array_N67367: { const array_N67367_array = Inheritance.allocateArray(?*Vec2, (Inheritance.arraySize(count) orelse return Inheritance.none(JReturn_5))) catch unreachable; @memset(array_N67367_array, null); break :array_N67367 array_N67367_array; };
        {
            var index: i32 = 0;
            while ((index < count)) : (index +%= 1) {
            const jrcl_N67420 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67420);
            _ = value_N67432: { const value_N67432_ja = values; const value_N67432_ji = index; const value_N67432_jv = Inheritance.upcast(@TypeOf(value_N67432_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(values, index) orelse return Inheritance.none(JReturn_5)).*), (Inheritance.jx(Inheritance.call(self, "popVec2", .{  })) orelse return Inheritance.none(JReturn_5)))); JavaRc.store(&(Inheritance.at(value_N67432_ja, value_N67432_ji) orelse return Inheritance.none(JReturn_5)).*, value_N67432_jv); break :value_N67432 {}; };
            }
        }
        return values;
    }
    

    pub fn pushVec2(self: *Self, count: i32) void {
        if (((count < @as(i32, 0)) or (count > self.vectors))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Vector pool underflow") })) orelse return)); return; }
        }
        self.vectors = (self.vectors -% count);
    }
    

    pub fn getPolyContactStack(self: *Self) ?*IDynamicStack {
        const JReturn_8 = ?*IDynamicStack;
        return Inheritance.upcast(?*IDynamicStack, (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).getPolyContactStack());
    }
    

    pub fn getCircleContactStack(self: *Self) ?*IDynamicStack {
        const JReturn_9 = ?*IDynamicStack;
        return Inheritance.upcast(?*IDynamicStack, (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).getCircleContactStack());
    }
    

    pub fn getPolyCircleContactStack(self: *Self) ?*IDynamicStack {
        const JReturn_10 = ?*IDynamicStack;
        return Inheritance.upcast(?*IDynamicStack, (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).getPolyCircleContactStack());
    }
    

    pub fn getEdgeCircleContactStack(self: *Self) ?*IDynamicStack {
        const JReturn_11 = ?*IDynamicStack;
        return Inheritance.upcast(?*IDynamicStack, (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).getEdgeCircleContactStack());
    }
    

    pub fn getEdgePolyContactStack(self: *Self) ?*IDynamicStack {
        const JReturn_12 = ?*IDynamicStack;
        return Inheritance.upcast(?*IDynamicStack, (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }).getEdgePolyContactStack());
    }
    

    pub fn getChainCircleContactStack(self: *Self) ?*IDynamicStack {
        const JReturn_13 = ?*IDynamicStack;
        return Inheritance.upcast(?*IDynamicStack, (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).getChainCircleContactStack());
    }
    

    pub fn getChainPolyContactStack(self: *Self) ?*IDynamicStack {
        const JReturn_14 = ?*IDynamicStack;
        return Inheritance.upcast(?*IDynamicStack, (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).getChainPolyContactStack());
    }
    

    pub fn popVec3(self: *Self) ?*Vec3 {
        const JReturn_15 = ?*Vec3;
        return Inheritance.upcast(?*Vec3, Inheritance.call((JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "popVec3", .{  }));
    }
    

    pub fn popVec3Array(self: *Self, count: i32) []?*Vec3 {
        const JReturn_16 = []?*Vec3;
        return (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).popVec3Array(count);
    }
    

    pub fn pushVec3(self: *Self, count: i32) void {
        _ = Inheritance.call((JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return; }), "pushVec3", .{ count });
    }
    

    pub fn popMat22(self: *Self) ?*Mat22 {
        const JReturn_18 = ?*Mat22;
        return Inheritance.upcast(?*Mat22, Inheritance.call((JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "popMat22", .{  }));
    }
    

    pub fn popMat22Array(self: *Self, count: i32) []?*Mat22 {
        const JReturn_19 = []?*Mat22;
        return (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }).popMat22Array(count);
    }
    

    pub fn pushMat22(self: *Self, count: i32) void {
        _ = Inheritance.call((JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return; }), "pushMat22", .{ count });
    }
    

    pub fn popMat33(self: *Self) ?*Mat33 {
        const JReturn_21 = ?*Mat33;
        return Inheritance.upcast(?*Mat33, Inheritance.call((JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }), "popMat33", .{  }));
    }
    

    pub fn pushMat33(self: *Self, count: i32) void {
        _ = Inheritance.call((JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return; }), "pushMat33", .{ count });
    }
    

    pub fn popAABB(self: *Self) ?*AABB {
        const JReturn_23 = ?*AABB;
        return Inheritance.upcast(?*AABB, (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }).popAABB());
    }
    

    pub fn popAABBArray(self: *Self, count: i32) []?*AABB {
        const JReturn_24 = []?*AABB;
        return (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_24); }).popAABBArray(count);
    }
    

    pub fn pushAABB(self: *Self, count: i32) void {
        _ = (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return; }).pushAABB(count);
    }
    

    pub fn getCollision(self: *Self) ?*Collision {
        const JReturn_26 = ?*Collision;
        return Inheritance.upcast(?*Collision, (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).getCollision());
    }
    

    pub fn getTimeOfImpact(self: *Self) ?*TimeOfImpact {
        const JReturn_27 = ?*TimeOfImpact;
        return Inheritance.upcast(?*TimeOfImpact, (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }).getTimeOfImpact());
    }
    

    pub fn getDistance(self: *Self) ?*Distance {
        const JReturn_28 = ?*Distance;
        return Inheritance.upcast(?*Distance, (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).getDistance());
    }
    

    pub fn getFloatArray(self: *Self, count: i32) []f32 {
        const JReturn_29 = []f32;
        return (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).getFloatArray(count);
    }
    

    pub fn getIntArray(self: *Self, count: i32) []i32 {
        const JReturn_30 = []i32;
        return (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_30); }).getIntArray(count);
    }
    

    pub fn getVec2Array(self: *Self, count: i32) []?*Vec2 {
        const JReturn_31 = []?*Vec2;
        return (JavaRc.rd(self.pool) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_31); }).getVec2Array(count);
    }
};

