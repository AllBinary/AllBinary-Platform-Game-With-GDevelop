// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const IdentityHashMap = @import("java/util/IdentityHashMap.zig").IdentityHashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Integer = @import("java/lang/Integer.zig").Integer;
const Double = @import("java/lang/Double.zig").Double;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Fixed-step ground and air motion on a Tiled polygon profile. 
pub const GDHedgehogMotion = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDHedgehogMotion";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    bodies: ?*IdentityHashMap = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.bodies, (Inheritance.jx(IdentityHashMap.create()) orelse return));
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
    

    pub fn body(self: *Self, layer: ?*GDGameLayer) ?*Body {
        const JReturn_7 = ?*Body;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_7))) {
            _ = Inheritance.cast(?*Body, (Inheritance.jx(jcall_N67712: { const jcall_N67712_jo = JavaRc.rd(self.bodies); const jcall_N67712_ja = .{ layer, (Inheritance.jx(Body.create1(layer)) orelse return Inheritance.none(JReturn_7)) }; break :jcall_N67712 Inheritance.call((jcall_N67712_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "put", jcall_N67712_ja); }) orelse return Inheritance.none(JReturn_7)));
        }
        return Inheritance.upcast(?*Body, Inheritance.cast(?*Body, Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "get", .{ layer })));
    }
    

    pub fn reset(self: *Self) void {
        _ = Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    

    pub fn control(self: *Self, layer: ?*GDGameLayer, control_: ?*String) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        if ((Inheritance.jx(Inheritance.call(String.literal("Left").?, "equals", .{ control_ })) orelse return)) {
            (body_ orelse { Inheritance.raiseNull(); return; }).left = true;
        } else if ((Inheritance.jx(Inheritance.call(String.literal("Right").?, "equals", .{ control_ })) orelse return)) {
            (body_ orelse { Inheritance.raiseNull(); return; }).right = true;
        } else if ((Inheritance.jx(Inheritance.call(String.literal("Jump").?, "equals", .{ control_ })) orelse return)) {
            (body_ orelse { Inheritance.raiseNull(); return; }).jump = true;
        }
    }
    

    pub fn approach(value: f64, target: f64, change: f64) f64 {
        return (if ((value < target)) Inheritance.smaller(f64, target, (value + change)) else Inheritance.larger(f64, target, (value - change)));
    }
    

    // throws Exception
    pub fn step(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState, profile: ?*Profile, milliseconds: i64, name: ?*String, controls: bool, gravity: f64, jump: f64, maxSpeed: f64, fallLimit: f64, acceleration: f64, airAcceleration: f64, friction: f64, braking: f64, jumpReducer: f64, originToFoot: f64, sensor: f64) void {
        @setEvalBranchQuota(5488);
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        const anyType: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
        const foot: f64 = Inheritance.number(f64, @as(f64, @floatFromInt(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "height").*)));
        if (controls) {
            (body_ orelse { Inheritance.raiseNull(); return; }).left = Inheritance.logical(.either, (body_ orelse { Inheritance.raiseNull(); return; }).left, (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Left"))) orelse return));
            (body_ orelse { Inheritance.raiseNull(); return; }).right = Inheritance.logical(.either, (body_ orelse { Inheritance.raiseNull(); return; }).right, (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Right"))) orelse return));
            (body_ orelse { Inheritance.raiseNull(); return; }).jump = Inheritance.logical(.either, (body_ orelse { Inheritance.raiseNull(); return; }).jump, (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Space"))) orelse return));
        }
        if (((Inheritance.rounded(i64, (body_ orelse { Inheritance.raiseNull(); return; }).x) != @as(i64, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return))) or (Inheritance.rounded(i64, (body_ orelse { Inheritance.raiseNull(); return; }).y) != @as(i64, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return))))) {
            _ = value_N69154: { const value_N69154_jo = body_; const value_N69154_jv = @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return))); Inheritance.fieldPointer((value_N69154_jo orelse { Inheritance.raiseNull(); return; }), "x").* = value_N69154_jv; break :value_N69154 {}; };
            _ = value_N69210: { const value_N69210_jo = body_; const value_N69210_jv = @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return))); Inheritance.fieldPointer((value_N69210_jo orelse { Inheritance.raiseNull(); return; }), "y").* = value_N69210_jv; break :value_N69210 {}; };
            (body_ orelse { Inheritance.raiseNull(); return; }).grounded = false;
        }
        if (!(body_ orelse { Inheritance.raiseNull(); return; }).placed) {
            (body_ orelse { Inheritance.raiseNull(); return; }).y = ((body_ orelse { Inheritance.raiseNull(); return; }).y - (foot - originToFoot));
            (body_ orelse { Inheritance.raiseNull(); return; }).placed = true;
        }
        const direction: i32 = (((if ((body_ orelse { Inheritance.raiseNull(); return; }).right) @as(i32, 1) else @as(i32, 0))) -% ((if ((body_ orelse { Inheritance.raiseNull(); return; }).left) @as(i32, 1) else @as(i32, 0))));
        if (((!(body_ orelse { Inheritance.raiseNull(); return; }).jump and (body_ orelse { Inheritance.raiseNull(); return; }).previousJump) and ((body_ orelse { Inheritance.raiseNull(); return; }).vy < ((-jump) * jumpReducer)))) {
            (body_ orelse { Inheritance.raiseNull(); return; }).vy = ((-jump) * jumpReducer);
        }
        const steps: i32 = Inheritance.larger(i32, @as(i32, 1), Inheritance.toInteger(i32, @ceil((@as(f64, @floatFromInt(Inheritance.smaller(i64, @as(i64, 100), milliseconds))) / @as(f64, 8.0)))));
        const dt: f64 = ((@as(f64, @floatFromInt(Inheritance.smaller(i64, @as(i64, 100), milliseconds))) * @as(f64, 0.001)) / @as(f64, @floatFromInt(steps)));
        {
            var i: i32 = 0;
            while ((i < steps)) : (i +%= 1) {
            const jrcl_N70029 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70029);
            const bottom: f64 = ((body_ orelse { Inheritance.raiseNull(); return; }).y + foot);
            const rate: f64 = (if ((body_ orelse { Inheritance.raiseNull(); return; }).grounded) ((if ((direction == @as(i32, 0))) friction else ((if ((((body_ orelse { Inheritance.raiseNull(); return; }).vx * @as(f64, @floatFromInt(direction))) < @as(f64, @floatFromInt(@as(i32, 0))))) braking else acceleration)))) else airAcceleration);
            if (((direction != @as(i32, 0)) or (body_ orelse { Inheritance.raiseNull(); return; }).grounded)) {
                _ = value_N70369: { const value_N70369_jo = body_; const value_N70369_jv = (Inheritance.jx(GDHedgehogMotion.approach((body_ orelse { Inheritance.raiseNull(); return; }).vx, (@as(f64, @floatFromInt(direction)) * maxSpeed), (rate * dt))) orelse return); Inheritance.fieldPointer((value_N70369_jo orelse { Inheritance.raiseNull(); return; }), "vx").* = value_N70369_jv; break :value_N70369 {}; };
            }
            if ((((body_ orelse { Inheritance.raiseNull(); return; }).grounded and (body_ orelse { Inheritance.raiseNull(); return; }).jump) and !(body_ orelse { Inheritance.raiseNull(); return; }).previousJump)) {
                (body_ orelse { Inheritance.raiseNull(); return; }).vy = (-jump);
                (body_ orelse { Inheritance.raiseNull(); return; }).grounded = false;
            }
            const dx: f64 = ((body_ orelse { Inheritance.raiseNull(); return; }).vx * dt);
            (body_ orelse { Inheritance.raiseNull(); return; }).x = ((body_ orelse { Inheritance.raiseNull(); return; }).x + dx);
            _ = value_N70800: { const value_N70800_jo = body_; const value_N70800_jv = Inheritance.smaller(f64, fallLimit, ((body_ orelse { Inheritance.raiseNull(); return; }).vy + (gravity * dt))); Inheritance.fieldPointer((value_N70800_jo orelse { Inheritance.raiseNull(); return; }), "vy").* = value_N70800_jv; break :value_N70800 {}; };
            const dy: f64 = ((body_ orelse { Inheritance.raiseNull(); return; }).vy * dt);
            const snap: f64 = (if ((body_ orelse { Inheritance.raiseNull(); return; }).grounded) Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 3))), (Inheritance.abs(dx) + @as(f64, @floatFromInt(@as(i32, 1))))) else @as(f64, @floatFromInt(@as(i32, 1))));
            const surface: f64 = (Inheritance.jx(jcall_N71153: { const jcall_N71153_jo = profile; const jcall_N71153_ja = .{ ((body_ orelse { Inheritance.raiseNull(); return; }).x + sensor), bottom, snap, Inheritance.larger(f64, snap, dy) }; break :jcall_N71153 (jcall_N71153_jo orelse { Inheritance.raiseNull(); return; }).support(jcall_N71153_ja[0], jcall_N71153_ja[1], jcall_N71153_ja[2], jcall_N71153_ja[3]); }) orelse return);
            if ((((body_ orelse { Inheritance.raiseNull(); return; }).vy >= @as(f64, @floatFromInt(@as(i32, 0)))) and (Inheritance.jx(Inheritance.callStatic(Double, "isFinite", .{ surface })) orelse return))) {
                (body_ orelse { Inheritance.raiseNull(); return; }).y = (surface - foot);
                (body_ orelse { Inheritance.raiseNull(); return; }).vy = @as(f64, @floatFromInt(@as(i32, 0)));
                (body_ orelse { Inheritance.raiseNull(); return; }).grounded = true;
            } else {
                (body_ orelse { Inheritance.raiseNull(); return; }).grounded = false;
                (body_ orelse { Inheritance.raiseNull(); return; }).y = ((body_ orelse { Inheritance.raiseNull(); return; }).y + dy);
            }
            }
        }
        _ = (Inheritance.jx(jcall_N71688: { const jcall_N71688_jo = anyType; const jcall_N71688_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, (body_ orelse { Inheritance.raiseNull(); return; }).x)) }; break :jcall_N71688 Inheritance.call((jcall_N71688_jo orelse { Inheritance.raiseNull(); return; }), "setX", jcall_N71688_ja); }) orelse return);
        _ = (Inheritance.jx(jcall_N71773: { const jcall_N71773_jo = anyType; const jcall_N71773_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, (body_ orelse { Inheritance.raiseNull(); return; }).y)) }; break :jcall_N71773 Inheritance.call((jcall_N71773_jo orelse { Inheritance.raiseNull(); return; }), "setY", jcall_N71773_ja); }) orelse return);
        _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).updatePosition()) orelse return);
        const prefix: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.literal("__behavior."), name), String.literal(".")));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ anyType, String.plus(prefix, String.literal("GroundSpeed")), Inheritance.box(@as(f64, JavaRc.rd((body_ orelse { Inheritance.raiseNull(); return; }).vx))) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ anyType, String.plus(prefix, String.literal("SpeedX")), Inheritance.box(@as(f64, JavaRc.rd((body_ orelse { Inheritance.raiseNull(); return; }).vx))) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ anyType, String.plus(prefix, String.literal("SpeedY")), Inheritance.box(@as(f64, JavaRc.rd((body_ orelse { Inheritance.raiseNull(); return; }).vy))) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ anyType, String.plus(prefix, String.literal("IsOnFloor")), Inheritance.box(@as(bool, JavaRc.rd((body_ orelse { Inheritance.raiseNull(); return; }).grounded))) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ anyType, String.plus(prefix, String.literal("IsJumping")), Inheritance.box(@as(bool, (!(body_ orelse { Inheritance.raiseNull(); return; }).grounded and ((body_ orelse { Inheritance.raiseNull(); return; }).vy < @as(f64, @floatFromInt(@as(i32, 0))))))) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ anyType, String.plus(prefix, String.literal("IsLeftKeyPressed")), Inheritance.box(@as(bool, JavaRc.rd((body_ orelse { Inheritance.raiseNull(); return; }).left))) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "variables").*) orelse { Inheritance.raiseNull(); return; }), "set", .{ anyType, String.plus(prefix, String.literal("IsRightKeyPressed")), Inheritance.box(@as(bool, JavaRc.rd((body_ orelse { Inheritance.raiseNull(); return; }).right))) })) orelse return);
        (body_ orelse { Inheritance.raiseNull(); return; }).previousJump = (body_ orelse { Inheritance.raiseNull(); return; }).jump;
        (body_ orelse { Inheritance.raiseNull(); return; }).left = false;
        (body_ orelse { Inheritance.raiseNull(); return; }).right = false;
        (body_ orelse { Inheritance.raiseNull(); return; }).jump = false;
    }
    pub const Body = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Body";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        x: f64 = 0.0,
        y: f64 = 0.0,
        vx: f64 = 0.0,
        vy: f64 = 0.0,
        grounded: bool = false,
        placed: bool = false,
        left: bool = false,
        right: bool = false,
        jump: bool = false,
        previousJump: bool = false,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
            
            
            
    }
        

        pub fn create1(layer: ?*GDGameLayer) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1(layer);
            return this;
        }

        pub fn jinit1(this: *Self1, layer: ?*GDGameLayer) void {
            _ = &this;
            this.initFields();
            this.x = @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)));
            this.y = @as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)));
        }
    };
    pub const Profile = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Profile";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        edges: ?*ArrayList = null,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.edges, (Inheritance.jx(ArrayList.create()) orelse return));
    }
        

        pub fn create1(encoded: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1(encoded);
            return this;
        }

        pub fn jinit1(this: *Self1, encoded: ?*String) void {
            _ = &this;
            this.initFields(); if (Inheritance.thrown()) return;
            var index: i32 = 0;
            while ((index < (Inheritance.jx(Inheritance.call((encoded orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return))) {
                const jrcl_N66163 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66163);
                const edge: []i32 = array_N66192: { const array_N66192_array = Inheritance.allocateArray(i32, @intCast(4)) catch unreachable; @memset(array_N66192_array, 0); break :array_N66192 array_N66192_array; };
                {
                    var i: i32 = 0;
                    while ((i < (Inheritance.arrayLength(edge) orelse return))) : (i +%= 1) {
                    const jrcl_N66232 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66232);
                    const end: i32 = (Inheritance.jx(encoded.?.indexOf2(@as(u16, ','), index)) orelse return);
                    _ = value_N66317: { const value_N66317_ja = edge; const value_N66317_ji = i; const value_N66317_jv = (Inheritance.jx(@import("java/lang/Integer.zig").Integer.parseJava((Inheritance.jx(encoded.?.substring2(index, end)) orelse return), 10)) orelse return); (Inheritance.at(value_N66317_ja, value_N66317_ji) orelse return).* = value_N66317_jv; break :value_N66317 {}; };
                    index = (end +% @as(i32, 1));
                    }
                }
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(this.edges) orelse { Inheritance.raiseNull(); return; }), "add", .{ edge })) orelse return);
            }
        }
        

        pub fn support(self: *Self1, x: f64, bottom: f64, above: f64, below: f64) f64 {
            const JReturn_5 = f64;
            var nearest: f64 = Inheritance.number(f64, std.math.inf(f64));
            {
                var i: i32 = 0;
                while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.edges) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "size", .{  })) orelse return Inheritance.none(JReturn_5)))) : (i +%= 1) {
                const jrcl_N66736 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66736);
                const edge: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.edges) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "get", .{ i })) orelse return Inheritance.none(JReturn_5)));
                if (((x < @as(f64, @floatFromInt((Inheritance.at(edge, 0) orelse return Inheritance.none(JReturn_5)).*))) or (x >= @as(f64, @floatFromInt((Inheritance.at(edge, 2) orelse return Inheritance.none(JReturn_5)).*))))) {
                    continue;
                }
                const y: f64 = (@as(f64, @floatFromInt((Inheritance.at(edge, 1) orelse return Inheritance.none(JReturn_5)).*)) + ((((x - @as(f64, @floatFromInt((Inheritance.at(edge, 0) orelse return Inheritance.none(JReturn_5)).*)))) * @as(f64, @floatFromInt((((Inheritance.at(edge, 3) orelse return Inheritance.none(JReturn_5)).* -% (Inheritance.at(edge, 1) orelse return Inheritance.none(JReturn_5)).*))))) / @as(f64, @floatFromInt((((Inheritance.at(edge, 2) orelse return Inheritance.none(JReturn_5)).* -% (Inheritance.at(edge, 0) orelse return Inheritance.none(JReturn_5)).*))))));
                if ((((bottom - above) <= y) and (y <= (bottom + below)))) {
                    nearest = Inheritance.smaller(f64, nearest, y);
                }
                }
            }
            return nearest;
        }
    };
};

