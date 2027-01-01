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
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDMutableGrid = @import("org/allbinary/game/layer/GDMutableGrid.zig").GDMutableGrid;
const GDPrimitiveDrawing = @import("org/allbinary/game/layer/GDPrimitiveDrawing.zig").GDPrimitiveDrawing;
const GDMarchingField = @import("org/allbinary/game/layer/GDMarchingField.zig").GDMarchingField;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const GDPlatformerTrajectory = @import("org/allbinary/game/canvas/GDPlatformerTrajectory.zig").GDPlatformerTrajectory;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
pub const GDPlatformMotion = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDPlatformMotion";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    bodies: ?*WeakHashMap = null,
    bounds: ?*IdentityHashMap = null,
    surfaces: ?*ArrayList = null,
    ladders: ?*ArrayList = null,
    pub var WHOLE_OBJECT: []i32 = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&WHOLE_OBJECT, array_N67008: { const array_N67008_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N67008_array, 0); break :array_N67008 array_N67008_array; });
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDPlatformMotion");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDPlatformMotion");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.bodies, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.bounds, (Inheritance.jx(IdentityHashMap.create()) orelse return));
        JavaRc.store(&this.surfaces, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.ladders, (Inheritance.jx(ArrayList.create()) orelse return));
    }

    pub fn create() *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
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
        const JReturn_1 = ?*Body;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_1))) {
            _ = Inheritance.cast(?*Body, (Inheritance.jx(jcall_N67317: { const jcall_N67317_jo = JavaRc.rd(self.bodies); const jcall_N67317_ja = .{ layer, (Inheritance.jx(Body.create()) orelse return Inheritance.none(JReturn_1)) }; break :jcall_N67317 Inheritance.call((jcall_N67317_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "put", jcall_N67317_ja); }) orelse return Inheritance.none(JReturn_1)));
        }
        return Inheritance.upcast(?*Body, Inheritance.cast(?*Body, Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "get", .{ layer })));
    }
    

    pub fn reset(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.surfaces) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.ladders) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    

    pub fn beginFrame(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.surfaces) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = Inheritance.call((JavaRc.rd(self.ladders) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    

    pub fn addLadders(self: *Self, platforms: ?*BasicArrayList) void {
        _ = Inheritance.call((JavaRc.rd(self.ladders) orelse { Inheritance.raiseNull(); return; }), "add", .{ platforms });
    }
    

    pub fn addLadders2(self: *Self, platforms: ?*BasicArrayList, rectangles: []i32) void {
        _ = (Inheritance.jx(self.addLadders(platforms)) orelse return);
        _ = Inheritance.cast([]i32, Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return; }), "put", .{ platforms, rectangles }));
    }
    

    // throws Exception
    pub fn addJumpThroughTiles(self: *Self, platforms: ?*BasicArrayList, rectangles: []i32) void {
        _ = (Inheritance.jx(self.addSurfaces2(platforms, rectangles)) orelse return);
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((platforms orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N68042 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68042);
            _ = (Inheritance.jx(Inheritance.call(self, "jumpThrough", .{ (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((platforms orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return), true })) orelse return);
            }
        }
    }
    

    pub fn onLadder(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_8 = bool;
        return ((Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_8)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).climbing;
    }
    

    // throws Exception
    pub fn nearLadder(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_9 = bool;
        const mid: i32 = ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_9)) +% @divTrunc(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "width").*, @as(i32, 2)));
        for ((Inheritance.jx(Inheritance.forEachItems(?*BasicArrayList, JavaRc.rd(self.ladders))) orelse return Inheritance.none(JReturn_9))) |list| {
            const jrcl_N68528 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68528);
            _ = JavaRc.rd(list);
            {
                var i: i32 = 0;
                while ((i < (Inheritance.jx((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).size()) orelse return Inheritance.none(JReturn_9)))) : (i +%= 1) {
                const jrcl_N68538 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68538);
                const ladder: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).get(i)) orelse return Inheritance.none(JReturn_9)))) orelse return Inheritance.none(JReturn_9)));
                if ((Inheritance.jx((ladder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).isDestroyed()) orelse return Inheritance.none(JReturn_9))) {
                    continue;
                }
                if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "containsKey", .{ list })) orelse return Inheritance.none(JReturn_9))) {
                    const rectangles: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "get", .{ list })) orelse return Inheritance.none(JReturn_9)));
                    {
                        var r: i32 = 0;
                        while ((r < (Inheritance.arrayLength(rectangles) orelse return Inheritance.none(JReturn_9)))) : (r = (r +% @as(i32, 4))) {
                        const jrcl_N68804 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68804);
                        const left: i32 = ((Inheritance.jx(Inheritance.call((ladder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_9)) +% (Inheritance.at(rectangles, r) orelse return Inheritance.none(JReturn_9)).*);
                        const top: i32 = ((Inheritance.jx(Inheritance.call((ladder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_9)) +% (Inheritance.at(rectangles, (r +% @as(i32, 1))) orelse return Inheritance.none(JReturn_9)).*);
                        if (((((mid >= left) and (mid < (left +% (Inheritance.at(rectangles, (r +% @as(i32, 2))) orelse return Inheritance.none(JReturn_9)).*))) and ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "getY2", .{  })) orelse return Inheritance.none(JReturn_9)) > top)) and ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_9)) < (top +% (Inheritance.at(rectangles, (r +% @as(i32, 3))) orelse return Inheritance.none(JReturn_9)).*)))) {
                            return true;
                        }
                        }
                    }
                    continue;
                }
                if (((((mid >= (Inheritance.jx(Inheritance.call((ladder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_9))) and (mid < (Inheritance.jx(Inheritance.call((ladder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "getX2", .{  })) orelse return Inheritance.none(JReturn_9)))) and ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "getY2", .{  })) orelse return Inheritance.none(JReturn_9)) > (Inheritance.jx(Inheritance.call((ladder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_9)))) and ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_9)) < (Inheritance.jx(Inheritance.call((ladder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "getY2", .{  })) orelse return Inheritance.none(JReturn_9))))) {
                    return true;
                }
                }
            }
        }
        return false;
    }
    

    pub fn addSurfaces(self: *Self, platforms: ?*BasicArrayList) void {
        _ = Inheritance.call((JavaRc.rd(self.surfaces) orelse { Inheritance.raiseNull(); return; }), "add", .{ platforms });
    }
    

    pub fn contains(self: *Self, target: ?*GDGameLayer, x: i32, y: i32) bool {
        const JReturn_14 = bool;
        for ((Inheritance.jx(Inheritance.forEachItems(?*BasicArrayList, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "keySet", .{  })) orelse return Inheritance.none(JReturn_14)))) orelse return Inheritance.none(JReturn_14))) |list| {
            const jrcl_N69929 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69929);
            _ = JavaRc.rd(list);
            if (!(Inheritance.jx(Inheritance.call((list orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "contains", .{ target })) orelse return Inheritance.none(JReturn_14))) {
                continue;
            }
            const rectangles: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "get", .{ list })) orelse return Inheritance.none(JReturn_14)));
            {
                var r: i32 = 0;
                while ((r < (Inheritance.arrayLength(rectangles) orelse return Inheritance.none(JReturn_14)))) : (r = (r +% @as(i32, 4))) {
                const jrcl_N70075 = JavaRc.enter(); defer JavaRc.leave(jrcl_N70075);
                const left: i32 = ((Inheritance.jx(Inheritance.call((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_14)) +% (Inheritance.at(rectangles, r) orelse return Inheritance.none(JReturn_14)).*);
                const top: i32 = ((Inheritance.jx(Inheritance.call((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_14)) +% (Inheritance.at(rectangles, (r +% @as(i32, 1))) orelse return Inheritance.none(JReturn_14)).*);
                if (((((x >= left) and (x < (left +% (Inheritance.at(rectangles, (r +% @as(i32, 2))) orelse return Inheritance.none(JReturn_14)).*))) and (y >= top)) and (y < (top +% (Inheritance.at(rectangles, (r +% @as(i32, 3))) orelse return Inheritance.none(JReturn_14)).*)))) {
                    return true;
                }
                }
            }
            return false;
        }
        return ((((x >= (Inheritance.jx(Inheritance.call((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_14))) and (x < (Inheritance.jx(Inheritance.call((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "getX2", .{  })) orelse return Inheritance.none(JReturn_14)))) and (y >= (Inheritance.jx(Inheritance.call((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_14)))) and (y < (Inheritance.jx(Inheritance.call((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }), "getY2", .{  })) orelse return Inheritance.none(JReturn_14))));
    }
    

    pub fn addSurfaces2(self: *Self, platforms: ?*BasicArrayList, rectangles: []i32) void {
        _ = (Inheritance.jx(self.addSurfaces(platforms)) orelse return);
        _ = Inheritance.cast([]i32, Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return; }), "put", .{ platforms, rectangles }));
    }
    

    pub fn falling(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_18 = bool;
        return (((Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_18)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }).vy > @as(f64, @floatFromInt(@as(i32, 0))));
    }
    

    pub fn grounded(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_19 = bool;
        return ((Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_19)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_19); }).grounded_Field;
    }
    

    pub fn markFootOrigin(self: *Self, layer: ?*GDGameLayer) void {
        ((Inheritance.jx(self.body(layer)) orelse return) orelse { Inheritance.raiseNull(); return; }).footOrigin = true;
    }
    

    pub fn canJump(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_21 = bool;
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_21)));
        return (!(body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).paused and (((body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).canJump_Field or ((body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }).remainingMillis > @as(i64, 0)))));
    }
    

    pub fn allowJump(self: *Self, layer: ?*GDGameLayer) void {
        ((Inheritance.jx(self.body(layer)) orelse return) orelse { Inheritance.raiseNull(); return; }).canJump_Field = true;
    }
    

    pub fn jumpSpeed(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_23 = f64;
        return ((Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_23)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_23); }).jumpSpeed_Field;
    }
    

    // throws Exception
    pub fn configureEvaluator(self: *Self, characters: ?*BasicArrayList, gravity_: f64, maxFall_: f64, maxSpeed: f64, sustain_: f64, height: f64) void {
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx((characters orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (index +%= 1) {
            const jrcl_N71897 = JavaRc.enter(); defer JavaRc.leave(jrcl_N71897);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((characters orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return));
            const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
            if ((body_ orelse { Inheritance.raiseNull(); return; }).evaluator) {
                continue;
            }
            (body_ orelse { Inheritance.raiseNull(); return; }).evaluator = true;
            (body_ orelse { Inheritance.raiseNull(); return; }).gravity_Field = gravity_;
            (body_ orelse { Inheritance.raiseNull(); return; }).maxFall_Field = maxFall_;
            (body_ orelse { Inheritance.raiseNull(); return; }).maxSpeed = maxSpeed;
            _ = (Inheritance.jx(self.setJumpSustain(layer, sustain_)) orelse return);
            _ = (Inheritance.jx(self.jumpHeight(layer, height)) orelse return);
            }
        }
    }
    

    pub fn gravity(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_26 = f64;
        return ((Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_26)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }).gravity_Field;
    }
    

    pub fn maxFall(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_27 = f64;
        return ((Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_27)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_27); }).maxFall_Field;
    }
    

    pub fn sustain(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_28 = f64;
        return ((Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_28)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_28); }).sustainDuration;
    }
    

    pub fn gravity2(self: *Self, layer: ?*GDGameLayer, value: f64) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        _ = value_N72991: { const value_N72991_jo = body_; const value_N72991_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N72991_jo orelse { Inheritance.raiseNull(); return; }), "gravity").* = value_N72991_jv; break :value_N72991 {}; };
        (body_ orelse { Inheritance.raiseNull(); return; }).customGravity = true;
    }
    

    pub fn maxFall2(self: *Self, layer: ?*GDGameLayer, value: f64) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        _ = value_N73240: { const value_N73240_jo = body_; const value_N73240_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N73240_jo orelse { Inheritance.raiseNull(); return; }), "maxFall").* = value_N73240_jv; break :value_N73240 {}; };
        (body_ orelse { Inheritance.raiseNull(); return; }).customMaxFall = true;
    }
    

    pub fn sustain2(self: *Self, layer: ?*GDGameLayer, value: f64) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        _ = value_N73489: { const value_N73489_jo = body_; const value_N73489_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N73489_jo orelse { Inheritance.raiseNull(); return; }), "sustainDuration").* = value_N73489_jv; break :value_N73489 {}; };
        (body_ orelse { Inheritance.raiseNull(); return; }).customSustain = true;
    }
    

    pub fn jumpHeight(self: *Self, layer: ?*GDGameLayer, height: f64) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        _ = Inheritance.call(self, "jumpSpeed", .{ layer, (Inheritance.jx(GDPlatformerTrajectory.speedForHeight(height, (body_ orelse { Inheritance.raiseNull(); return; }).sustainDuration, (body_ orelse { Inheritance.raiseNull(); return; }).gravity_Field, (body_ orelse { Inheritance.raiseNull(); return; }).maxFall_Field)) orelse return) });
    }
    

    pub fn drawJump(self: *Self, layer: ?*GDGameLayer, painter: ?*GDPrimitiveDrawing) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        const frequency: i32 = 30;
        const samples: i32 = (@as(i32, 3) *% frequency);
        const x: []i32 = array_N74125: { const array_N74125_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(samples) orelse return)) catch unreachable; @memset(array_N74125_array, 0); break :array_N74125 array_N74125_array; };
        const held: []i32 = array_N74190: { const array_N74190_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(samples) orelse return)) catch unreachable; @memset(array_N74190_array, 0); break :array_N74190 array_N74190_array; };
        const released: []i32 = array_N74255: { const array_N74255_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(samples) orelse return)) catch unreachable; @memset(array_N74255_array, 0); break :array_N74255 array_N74255_array; };
        const speed: f64 = (Inheritance.jx(self.maximumSpeed(layer)) orelse return);
        {
            var index: i32 = 0;
            while ((index < samples)) : (index +%= 1) {
            const jrcl_N74366 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74366);
            const time: f64 = (@as(f64, @floatFromInt(index)) / @as(f64, @floatFromInt(frequency)));
            _ = value_N74448: { const value_N74448_ja = x; const value_N74448_ji = index; const value_N74448_jv = Inheritance.number(i32, Inheritance.rounded(i64, (speed * time))); (Inheritance.at(value_N74448_ja, value_N74448_ji) orelse return).* = value_N74448_jv; break :value_N74448 {}; };
            _ = value_N74547: { const value_N74547_ja = held; const value_N74547_ji = index; const value_N74547_jv = Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.jx(GDPlatformerTrajectory.jumpY(time, (body_ orelse { Inheritance.raiseNull(); return; }).sustainDuration, (body_ orelse { Inheritance.raiseNull(); return; }).jumpSpeed_Field, (body_ orelse { Inheritance.raiseNull(); return; }).gravity_Field, (body_ orelse { Inheritance.raiseNull(); return; }).maxFall_Field)) orelse return))); (Inheritance.at(value_N74547_ja, value_N74547_ji) orelse return).* = value_N74547_jv; break :value_N74547 {}; };
            _ = value_N74739: { const value_N74739_ja = released; const value_N74739_ji = index; const value_N74739_jv = Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.jx(GDPlatformerTrajectory.jumpY(time, @as(f64, @floatFromInt(@as(i32, 0))), (body_ orelse { Inheritance.raiseNull(); return; }).jumpSpeed_Field, (body_ orelse { Inheritance.raiseNull(); return; }).gravity_Field, (body_ orelse { Inheritance.raiseNull(); return; }).maxFall_Field)) orelse return))); (Inheritance.at(value_N74739_ja, value_N74739_ji) orelse return).* = value_N74739_jv; break :value_N74739 {}; };
            }
        }
        _ = (painter orelse { Inheritance.raiseNull(); return; }).drawBand(x, held, released);
    }
    

    pub fn evaluateJump(self: *Self, layer: ?*GDGameLayer, property: ?*String, value: f64, sustain_: f64) f64 {
        const JReturn_35 = f64;
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_35)));
        const speed: f64 = Inheritance.number(f64, (body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).jumpSpeed_Field);
        if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "equals", .{ String.literal("JumpY") })) orelse return Inheritance.none(JReturn_35))) {
            return GDPlatformerTrajectory.jumpY(value, sustain_, speed, (body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).gravity_Field, (body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).maxFall_Field);
        }
        if (((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "equals", .{ String.literal("JumpPeakTime") })) orelse return Inheritance.none(JReturn_35)) or (Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "equals", .{ String.literal("JumpPeakY") })) orelse return Inheritance.none(JReturn_35)))) {
            const peak: f64 = (Inheritance.jx(GDPlatformerTrajectory.peakTime(sustain_, speed, (body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).gravity_Field, (body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).maxFall_Field)) orelse return Inheritance.none(JReturn_35));
            return (if ((Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "equals", .{ String.literal("JumpPeakTime") })) orelse return Inheritance.none(JReturn_35))) peak else (Inheritance.jx(GDPlatformerTrajectory.jumpY(peak, sustain_, speed, (body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).gravity_Field, (body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).maxFall_Field)) orelse return Inheritance.none(JReturn_35)));
        }
        return GDPlatformerTrajectory.crossingTime(value, (Inheritance.jx(Inheritance.call((property orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "equals", .{ String.literal("JumpDownTime") })) orelse return Inheritance.none(JReturn_35)), sustain_, speed, (body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).gravity_Field, (body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).maxFall_Field);
    }
    

    pub fn jumpSpeed2(self: *Self, layer: ?*GDGameLayer, value: f64) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        _ = value_N76067: { const value_N76067_jo = body_; const value_N76067_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N76067_jo orelse { Inheritance.raiseNull(); return; }), "jumpSpeed").* = value_N76067_jv; break :value_N76067 {}; };
        (body_ orelse { Inheritance.raiseNull(); return; }).customJumpSpeed = true;
    }
    

    pub fn coyoteTime(self: *Self, layer: ?*GDGameLayer, seconds: f64) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        if ((body_ orelse { Inheritance.raiseNull(); return; }).initialStep) {
            (body_ orelse { Inheritance.raiseNull(); return; }).canJump_Field = false;
        }
        _ = value_N76386: { const value_N76386_jo = body_; const value_N76386_jv = Inheritance.larger(i64, @as(i64, @as(i64, 0)), Inheritance.rounded(i64, (seconds * @as(f64, @floatFromInt(@as(i32, 1000)))))); Inheritance.fieldPointer((value_N76386_jo orelse { Inheritance.raiseNull(); return; }), "graceMillis").* = value_N76386_jv; break :value_N76386 {}; };
    }
    

    pub fn canCoyoteJump(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_38 = bool;
        return (((Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_38)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_38); }).remainingMillis > @as(i64, 0));
    }
    

    pub fn jumping(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_39 = bool;
        return (!(Inheritance.jx(self.onLadder(layer)) orelse return Inheritance.none(JReturn_39)) and (((Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_39)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }).vy < @as(f64, @floatFromInt(@as(i32, 0)))));
    }
    

    pub fn hasBodies(self: *Self) bool {
        const JReturn_40 = bool;
        return !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_40); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_40));
    }
    

    pub fn usesLayerBounds(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_41 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.bodies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_41); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_41)) and (((Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_41)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_41); }).maxSpeed > @as(f64, @floatFromInt(@as(i32, 0)))));
    }
    

    pub fn horizontalSpeed(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_42 = f64;
        return ((Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_42)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_42); }).vx;
    }
    

    pub fn moving(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_43 = bool;
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_43)));
        return ((((body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_43); }).vx != @as(f64, @floatFromInt(@as(i32, 0)))) or ((body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_43); }).vy != @as(f64, @floatFromInt(@as(i32, 0))))) or ((body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_43); }).move != @as(i32, 0)));
    }
    

    pub fn movingEvenALittle(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_44 = bool;
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_44)));
        return (((body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).vx != @as(f64, @floatFromInt(@as(i32, 0)))) or ((body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).vy != @as(f64, @floatFromInt(@as(i32, 0)))));
    }
    

    pub fn setMaximumSpeed(self: *Self, layer: ?*GDGameLayer, value: f64) void {
        _ = value_N77604: { const value_N77604_jo = (Inheritance.jx(self.body(layer)) orelse return); const value_N77604_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N77604_jo orelse { Inheritance.raiseNull(); return; }), "speedLimit").* = value_N77604_jv; break :value_N77604 {}; };
    }
    

    pub fn maximumSpeed(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_46 = f64;
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return Inheritance.none(JReturn_46)));
        return (if (((body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_46); }).speedLimit >= @as(f64, @floatFromInt(@as(i32, 0))))) (body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_46); }).speedLimit else (body_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_46); }).maxSpeed);
    }
    

    pub fn ignoreControls(self: *Self, layer: ?*GDGameLayer, ignore: bool) void {
        ((Inheritance.jx(self.body(layer)) orelse return) orelse { Inheritance.raiseNull(); return; }).ignoreControls_Field = ignore;
    }
    

    pub fn jumpThrough(self: *Self, layer: ?*GDGameLayer, jumpThrough_: bool) void {
        ((Inheritance.jx(self.body(layer)) orelse return) orelse { Inheritance.raiseNull(); return; }).jumpThrough_Field = jumpThrough_;
    }
    

    pub fn active(self: *Self, layer: ?*GDGameLayer, active_: bool) void {
        ((Inheritance.jx(self.body(layer)) orelse return) orelse { Inheritance.raiseNull(); return; }).paused = !active_;
    }
    

    pub fn configureDive(self: *Self, layer: ?*GDGameLayer, speed: f64, gravity_: f64, limit: f64) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        (body_ orelse { Inheritance.raiseNull(); return; }).diveSpeed = speed;
        (body_ orelse { Inheritance.raiseNull(); return; }).diveGravity = gravity_;
        (body_ orelse { Inheritance.raiseNull(); return; }).diveLimit = limit;
    }
    

    pub fn configureDash(self: *Self, layer: ?*GDGameLayer, initial: f64, acceleration: f64, maximum: f64, gravity_: f64, minimumTime: f64, maximumTime: f64) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        (body_ orelse { Inheritance.raiseNull(); return; }).dashInitial = initial;
        (body_ orelse { Inheritance.raiseNull(); return; }).dashAcceleration = acceleration;
        (body_ orelse { Inheritance.raiseNull(); return; }).dashMax = maximum;
        (body_ orelse { Inheritance.raiseNull(); return; }).dashGravity = gravity_;
        (body_ orelse { Inheritance.raiseNull(); return; }).minDuration = minimumTime;
        (body_ orelse { Inheritance.raiseNull(); return; }).maxDuration = maximumTime;
    }
    

    pub fn dash(self: *Self, layer: ?*GDGameLayer) void {
        ((Inheritance.jx(self.body(layer)) orelse return) orelse { Inheritance.raiseNull(); return; }).dashHeld = true;
    }
    

    pub fn dive(self: *Self, layer: ?*GDGameLayer) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        if ((((!(body_ orelse { Inheritance.raiseNull(); return; }).paused and !(body_ orelse { Inheritance.raiseNull(); return; }).grounded_Field) and !(body_ orelse { Inheritance.raiseNull(); return; }).diving) and ((body_ orelse { Inheritance.raiseNull(); return; }).vy != @as(f64, @floatFromInt(@as(i32, 0)))))) {
            (body_ orelse { Inheritance.raiseNull(); return; }).requestDive = true;
        }
    }
    

    pub fn setJumpSustain(self: *Self, layer: ?*GDGameLayer, seconds: f64) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        if (!(body_ orelse { Inheritance.raiseNull(); return; }).customSustain) {
            _ = value_N79715: { const value_N79715_jo = body_; const value_N79715_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), seconds); Inheritance.fieldPointer((value_N79715_jo orelse { Inheritance.raiseNull(); return; }), "sustainDuration").* = value_N79715_jv; break :value_N79715 {}; };
        }
    }
    

    pub fn mapControls(self: *Self, layer: ?*GDGameLayer, up: ?*String, left: ?*String, down: ?*String, right: ?*String, jump: ?*String) void {
        JavaRc.store(&((Inheritance.jx(self.body(layer)) orelse return) orelse { Inheritance.raiseNull(); return; }).controls, Inheritance.upcast(@TypeOf(((Inheritance.jx(self.body(layer)) orelse return) orelse { Inheritance.raiseNull(); return; }).controls), Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, up), Inheritance.upcast(?*String, left), Inheritance.upcast(?*String, down), Inheritance.upcast(?*String, right), Inheritance.upcast(?*String, jump) })));
    }
    

    pub fn remappedControls(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState, defaults: bool) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        if (((Inheritance.arrayLength((body_ orelse { Inheritance.raiseNull(); return; }).controls) orelse return) == @as(i32, 0))) {
            if (defaults) {
                _ = (Inheritance.jx(self.defaultControls(layer, state)) orelse return);
            }
            return;
        }
        if (((body_ orelse { Inheritance.raiseNull(); return; }).ignoreControls_Field or (body_ orelse { Inheritance.raiseNull(); return; }).paused)) {
            return;
        }
        if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(JavaRc.rd((Inheritance.at((body_ orelse { Inheritance.raiseNull(); return; }).controls, 0) orelse return).*))) orelse return)) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Up"))) orelse return);
        }
        if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(JavaRc.rd((Inheritance.at((body_ orelse { Inheritance.raiseNull(); return; }).controls, 1) orelse return).*))) orelse return)) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Left"))) orelse return);
        }
        if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(JavaRc.rd((Inheritance.at((body_ orelse { Inheritance.raiseNull(); return; }).controls, 2) orelse return).*))) orelse return)) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Down"))) orelse return);
        }
        if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(JavaRc.rd((Inheritance.at((body_ orelse { Inheritance.raiseNull(); return; }).controls, 3) orelse return).*))) orelse return)) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Right"))) orelse return);
        }
        _ = value_N80902: { const value_N80902_jo = body_; const value_N80902_jv = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(JavaRc.rd((Inheritance.at((body_ orelse { Inheritance.raiseNull(); return; }).controls, 4) orelse return).*))) orelse return); Inheritance.fieldPointer((value_N80902_jo orelse { Inheritance.raiseNull(); return; }), "jumpHeld").* = value_N80902_jv; break :value_N80902 {}; };
        if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(JavaRc.rd((Inheritance.at((body_ orelse { Inheritance.raiseNull(); return; }).controls, 4) orelse return).*))) orelse return)) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Jump"))) orelse return);
        }
    }
    

    pub fn defaultControls(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        if (((body_ orelse { Inheritance.raiseNull(); return; }).ignoreControls_Field or (body_ orelse { Inheritance.raiseNull(); return; }).paused)) {
            return;
        }
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.ladders) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Up"))) orelse return)) {
                _ = (Inheritance.jx(self.control(layer, String.literal("Up"))) orelse return);
            }
            if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Down"))) orelse return)) {
                _ = (Inheritance.jx(self.control(layer, String.literal("Down"))) orelse return);
            }
        }
        if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Left"))) orelse return)) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Left"))) orelse return);
        }
        if ((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Right"))) orelse return)) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Right"))) orelse return);
        }
        _ = value_N81752: { const value_N81752_jo = body_; const value_N81752_jv = (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Space"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Up"))) orelse return)) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("LShift"))) orelse return)); Inheritance.fieldPointer((value_N81752_jo orelse { Inheritance.raiseNull(); return; }), "jumpHeld").* = value_N81752_jv; break :value_N81752 {}; };
        if ((((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Space"))) orelse return) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("Up"))) orelse return)) or (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).justPressed(String.literal("LShift"))) orelse return))) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Jump"))) orelse return);
        }
    }
    

    pub fn touchControls(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState, mapper: ?*String, sticks: ?*BasicArrayList, buttons: ?*BasicArrayList) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        if (((body_ orelse { Inheritance.raiseNull(); return; }).paused or !(Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "enabled", .{ layer, mapper })) orelse return))) {
            (body_ orelse { Inheritance.raiseNull(); return; }).touchJumpHeld = false;
            return;
        }
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((sticks orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N82356 = JavaRc.enter(); defer JavaRc.leave(jrcl_N82356);
            const stick: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((sticks orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if (((Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).joystick(stick, false)) orelse return) <= @as(f64, 0.2))) {
                continue;
            }
            const direction: f64 = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).joystick(stick, true)) orelse return);
            const angle: f64 = Inheritance.abs(direction);
            if ((angle < @as(f64, 67.5))) {
                _ = (Inheritance.jx(self.control(layer, String.literal("Right"))) orelse return);
            }
            if ((angle > @as(f64, 112.5))) {
                _ = (Inheritance.jx(self.control(layer, String.literal("Left"))) orelse return);
            }
            if (((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.ladders) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) and (angle > @as(f64, 22.5))) and (angle < @as(f64, 157.5)))) {
                _ = (Inheritance.jx(Inheritance.call(self, "control", .{ layer, (if ((direction < @as(f64, @floatFromInt(@as(i32, 0))))) String.literal("Up") else String.literal("Down")) })) orelse return);
            }
            break;
            }
        }
        const pressed: bool = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).pressingAny(buttons)) orelse return);
        if ((pressed and !(body_ orelse { Inheritance.raiseNull(); return; }).touchJumpHeld)) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Jump"))) orelse return);
        }
        (body_ orelse { Inheritance.raiseNull(); return; }).touchJumpHeld = pressed;
        (body_ orelse { Inheritance.raiseNull(); return; }).jumpHeld = Inheritance.logical(.either, (body_ orelse { Inheritance.raiseNull(); return; }).jumpHeld, pressed);
    }
    

    pub fn control(self: *Self, layer: ?*GDGameLayer, command: ?*String) void {
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        if ((Inheritance.jx(Inheritance.call(String.literal("Jump").?, "equalsIgnoreCase", .{ command })) orelse return)) {
            (body_ orelse { Inheritance.raiseNull(); return; }).jump = true;
            (body_ orelse { Inheritance.raiseNull(); return; }).jumpHeld = true;
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Ladder").?, "equalsIgnoreCase", .{ command })) orelse return)) {
            (body_ orelse { Inheritance.raiseNull(); return; }).grabLadder = true;
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Up").?, "equalsIgnoreCase", .{ command })) orelse return)) {
            (body_ orelse { Inheritance.raiseNull(); return; }).climb = -1;
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Down").?, "equalsIgnoreCase", .{ command })) orelse return)) {
            (body_ orelse { Inheritance.raiseNull(); return; }).climb = 1;
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Right").?, "equalsIgnoreCase", .{ command })) orelse return)) {
            (body_ orelse { Inheritance.raiseNull(); return; }).move +%= 1;
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Left").?, "equalsIgnoreCase", .{ command })) orelse return)) {
            (body_ orelse { Inheritance.raiseNull(); return; }).move -%= 1;
        }
    }
    

    // throws Exception
    pub fn step(self: *Self, layer: ?*GDGameLayer, elapsed: i64, gravity_: f64, maxFall_: f64, jump: f64, maxSpeed: f64, acceleration: f64, deceleration: f64) void {
        @setEvalBranchQuota(7896);
        if (((elapsed <= @as(i64, 0)) or (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
            return;
        }
        const body_: ?*Body = Inheritance.upcast(?*Body, (Inheritance.jx(self.body(layer)) orelse return));
        if (!(body_ orelse { Inheritance.raiseNull(); return; }).customJumpSpeed) {
            (body_ orelse { Inheritance.raiseNull(); return; }).jumpSpeed_Field = jump;
        }
        if (!(body_ orelse { Inheritance.raiseNull(); return; }).customGravity) {
            (body_ orelse { Inheritance.raiseNull(); return; }).gravity_Field = gravity_;
        }
        if (!(body_ orelse { Inheritance.raiseNull(); return; }).customMaxFall) {
            (body_ orelse { Inheritance.raiseNull(); return; }).maxFall_Field = maxFall_;
        }
        if ((body_ orelse { Inheritance.raiseNull(); return; }).paused) {
            return;
        }
        (body_ orelse { Inheritance.raiseNull(); return; }).maxSpeed = maxSpeed;
        const limit: f64 = (Inheritance.jx(self.maximumSpeed(layer)) orelse return);
        const seconds: f64 = (@as(f64, @floatFromInt(Inheritance.smaller(i64, elapsed, @as(i64, @as(i64, 100))))) / @as(f64, 1000.0));
        if (((body_ orelse { Inheritance.raiseNull(); return; }).remainingMillis > @as(i64, 0))) {
            _ = value_N84831: { const value_N84831_jo = body_; const value_N84831_jv = Inheritance.larger(i64, @as(i64, @as(i64, 0)), ((body_ orelse { Inheritance.raiseNull(); return; }).remainingMillis -% elapsed)); Inheritance.fieldPointer((value_N84831_jo orelse { Inheritance.raiseNull(); return; }), "remainingMillis").* = value_N84831_jv; break :value_N84831 {}; };
        }
        const ladder: bool = (((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.ladders) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) and ((((body_ orelse { Inheritance.raiseNull(); return; }).climbing or (body_ orelse { Inheritance.raiseNull(); return; }).grabLadder) or ((body_ orelse { Inheritance.raiseNull(); return; }).climb != @as(i32, 0)))))) and (Inheritance.jx(self.nearLadder(layer)) orelse return));
        (body_ orelse { Inheritance.raiseNull(); return; }).climbing = (ladder and ((!(body_ orelse { Inheritance.raiseNull(); return; }).jump or ((body_ orelse { Inheritance.raiseNull(); return; }).climb != @as(i32, 0)))));
        (body_ orelse { Inheritance.raiseNull(); return; }).grabLadder = false;
        if ((body_ orelse { Inheritance.raiseNull(); return; }).climbing) {
            (body_ orelse { Inheritance.raiseNull(); return; }).jump = false;
            (body_ orelse { Inheritance.raiseNull(); return; }).canJump_Field = true;
            (body_ orelse { Inheritance.raiseNull(); return; }).sustainLeft = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const takingOff: bool = ((((body_ orelse { Inheritance.raiseNull(); return; }).canJump_Field or ((body_ orelse { Inheritance.raiseNull(); return; }).remainingMillis > @as(i64, 0)))) and (body_ orelse { Inheritance.raiseNull(); return; }).jump);
        if (takingOff) {
            (body_ orelse { Inheritance.raiseNull(); return; }).remainingMillis = 0;
            (body_ orelse { Inheritance.raiseNull(); return; }).vy = (-(body_ orelse { Inheritance.raiseNull(); return; }).jumpSpeed_Field);
            if ((body_ orelse { Inheritance.raiseNull(); return; }).evaluator) {
                (body_ orelse { Inheritance.raiseNull(); return; }).flightTime = @as(f64, @floatFromInt(@as(i32, 0)));
                (body_ orelse { Inheritance.raiseNull(); return; }).flightSpeed = (body_ orelse { Inheritance.raiseNull(); return; }).jumpSpeed_Field;
                (body_ orelse { Inheritance.raiseNull(); return; }).flightSustain = (body_ orelse { Inheritance.raiseNull(); return; }).sustainDuration;
            }
            (body_ orelse { Inheritance.raiseNull(); return; }).sustainLeft = (body_ orelse { Inheritance.raiseNull(); return; }).sustainDuration;
            (body_ orelse { Inheritance.raiseNull(); return; }).canJump_Field = false;
        }
        (body_ orelse { Inheritance.raiseNull(); return; }).jump = false;
        if ((!(body_ orelse { Inheritance.raiseNull(); return; }).dashing and ((body_ orelse { Inheritance.raiseNull(); return; }).move != @as(i32, 0)))) {
            (body_ orelse { Inheritance.raiseNull(); return; }).facing = (if (((body_ orelse { Inheritance.raiseNull(); return; }).move < @as(i32, 0))) -1 else @as(i32, 1));
        }
        if ((((body_ orelse { Inheritance.raiseNull(); return; }).dashHeld and (body_ orelse { Inheritance.raiseNull(); return; }).dashReady) and ((body_ orelse { Inheritance.raiseNull(); return; }).maxDuration > @as(f64, @floatFromInt(@as(i32, 0)))))) {
            (body_ orelse { Inheritance.raiseNull(); return; }).dashReady = false;
            (body_ orelse { Inheritance.raiseNull(); return; }).dashing = true;
            (body_ orelse { Inheritance.raiseNull(); return; }).dashTime = @as(f64, @floatFromInt(@as(i32, 0)));
            (body_ orelse { Inheritance.raiseNull(); return; }).vx = (@as(f64, @floatFromInt((body_ orelse { Inheritance.raiseNull(); return; }).facing)) * (body_ orelse { Inheritance.raiseNull(); return; }).dashInitial);
            (body_ orelse { Inheritance.raiseNull(); return; }).vy = @as(f64, @floatFromInt(@as(i32, 0)));
            (body_ orelse { Inheritance.raiseNull(); return; }).remainderY = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if (((body_ orelse { Inheritance.raiseNull(); return; }).dashing and ((((body_ orelse { Inheritance.raiseNull(); return; }).requestDive or ((body_ orelse { Inheritance.raiseNull(); return; }).dashTime >= (body_ orelse { Inheritance.raiseNull(); return; }).maxDuration)) or ((!(body_ orelse { Inheritance.raiseNull(); return; }).dashHeld and ((body_ orelse { Inheritance.raiseNull(); return; }).dashTime >= (body_ orelse { Inheritance.raiseNull(); return; }).minDuration))))))) {
            (body_ orelse { Inheritance.raiseNull(); return; }).dashing = false;
        }
        if (((!(body_ orelse { Inheritance.raiseNull(); return; }).dashHeld and (body_ orelse { Inheritance.raiseNull(); return; }).grounded_Field) and !(body_ orelse { Inheritance.raiseNull(); return; }).dashing)) {
            (body_ orelse { Inheritance.raiseNull(); return; }).dashReady = true;
        }
        (body_ orelse { Inheritance.raiseNull(); return; }).dashHeld = false;
        if ((body_ orelse { Inheritance.raiseNull(); return; }).dashing) {
            (body_ orelse { Inheritance.raiseNull(); return; }).dashTime = ((body_ orelse { Inheritance.raiseNull(); return; }).dashTime + seconds);
            _ = value_N87528: { const value_N87528_jo = body_; const value_N87528_jv = (@as(f64, @floatFromInt((body_ orelse { Inheritance.raiseNull(); return; }).facing)) * Inheritance.smaller(f64, (body_ orelse { Inheritance.raiseNull(); return; }).dashMax, (Inheritance.abs((body_ orelse { Inheritance.raiseNull(); return; }).vx) + ((body_ orelse { Inheritance.raiseNull(); return; }).dashAcceleration * seconds)))); Inheritance.fieldPointer((value_N87528_jo orelse { Inheritance.raiseNull(); return; }), "vx").* = value_N87528_jv; break :value_N87528 {}; };
        } else if (((body_ orelse { Inheritance.raiseNull(); return; }).move != @as(i32, 0))) {
            _ = value_N87262: { const value_N87262_jo = body_; const value_N87262_jv = Inheritance.larger(f64, (-limit), Inheritance.smaller(f64, limit, ((body_ orelse { Inheritance.raiseNull(); return; }).vx + ((@as(f64, @floatCast(Inheritance.callStatic(Math, "signum", .{ @as(f32, @floatFromInt((body_ orelse { Inheritance.raiseNull(); return; }).move)) }))) * acceleration) * seconds)))); Inheritance.fieldPointer((value_N87262_jo orelse { Inheritance.raiseNull(); return; }), "vx").* = value_N87262_jv; break :value_N87262 {}; };
        } else {
            _ = value_N87061: { const value_N87061_jo = body_; const value_N87061_jv = (Inheritance.callStatic(Math, "signum", .{ (body_ orelse { Inheritance.raiseNull(); return; }).vx }) * Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), (Inheritance.abs((body_ orelse { Inheritance.raiseNull(); return; }).vx) - (deceleration * seconds)))); Inheritance.fieldPointer((value_N87061_jo orelse { Inheritance.raiseNull(); return; }), "vx").* = value_N87061_jv; break :value_N87061 {}; };
        }
        (body_ orelse { Inheritance.raiseNull(); return; }).move = 0;
        if (((body_ orelse { Inheritance.raiseNull(); return; }).requestDive and ((body_ orelse { Inheritance.raiseNull(); return; }).diveLimit > @as(f64, @floatFromInt(@as(i32, 0)))))) {
            (body_ orelse { Inheritance.raiseNull(); return; }).diving = true;
            (body_ orelse { Inheritance.raiseNull(); return; }).remainingMillis = 0;
            (body_ orelse { Inheritance.raiseNull(); return; }).canJump_Field = false;
            (body_ orelse { Inheritance.raiseNull(); return; }).vy = (body_ orelse { Inheritance.raiseNull(); return; }).diveSpeed;
            (body_ orelse { Inheritance.raiseNull(); return; }).remainderY = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        (body_ orelse { Inheritance.raiseNull(); return; }).requestDive = false;
        if ((!(body_ orelse { Inheritance.raiseNull(); return; }).jumpHeld and (body_ orelse { Inheritance.raiseNull(); return; }).evaluator)) {
            _ = value_N88147: { const value_N88147_jo = body_; const value_N88147_jv = Inheritance.smaller(f64, (body_ orelse { Inheritance.raiseNull(); return; }).flightTime, (body_ orelse { Inheritance.raiseNull(); return; }).flightSustain); Inheritance.fieldPointer((value_N88147_jo orelse { Inheritance.raiseNull(); return; }), "flightSustain").* = value_N88147_jv; break :value_N88147 {}; };
        }
        if ((((!(body_ orelse { Inheritance.raiseNull(); return; }).jumpHeld or ((body_ orelse { Inheritance.raiseNull(); return; }).vy >= @as(f64, @floatFromInt(@as(i32, 0))))) or (body_ orelse { Inheritance.raiseNull(); return; }).dashing) or (body_ orelse { Inheritance.raiseNull(); return; }).diving)) {
            (body_ orelse { Inheritance.raiseNull(); return; }).sustainLeft = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        (body_ orelse { Inheritance.raiseNull(); return; }).jumpHeld = false;
        const sustained: f64 = Inheritance.smaller(f64, seconds, (body_ orelse { Inheritance.raiseNull(); return; }).sustainLeft);
        (body_ orelse { Inheritance.raiseNull(); return; }).sustainLeft = ((body_ orelse { Inheritance.raiseNull(); return; }).sustainLeft - sustained);
        (body_ orelse { Inheritance.raiseNull(); return; }).remainderX = ((body_ orelse { Inheritance.raiseNull(); return; }).remainderX + ((body_ orelse { Inheritance.raiseNull(); return; }).vx * seconds));
        if ((((((body_ orelse { Inheritance.raiseNull(); return; }).evaluator and ((body_ orelse { Inheritance.raiseNull(); return; }).flightSpeed > @as(f64, @floatFromInt(@as(i32, 0))))) and !(body_ orelse { Inheritance.raiseNull(); return; }).diving) and !(body_ orelse { Inheritance.raiseNull(); return; }).dashing) and !(body_ orelse { Inheritance.raiseNull(); return; }).climbing)) {
            const before: f64 = (Inheritance.jx(GDPlatformerTrajectory.jumpY((body_ orelse { Inheritance.raiseNull(); return; }).flightTime, (body_ orelse { Inheritance.raiseNull(); return; }).flightSustain, (body_ orelse { Inheritance.raiseNull(); return; }).flightSpeed, (body_ orelse { Inheritance.raiseNull(); return; }).gravity_Field, (body_ orelse { Inheritance.raiseNull(); return; }).maxFall_Field)) orelse return);
            (body_ orelse { Inheritance.raiseNull(); return; }).flightTime = ((body_ orelse { Inheritance.raiseNull(); return; }).flightTime + seconds);
            const after: f64 = (Inheritance.jx(GDPlatformerTrajectory.jumpY((body_ orelse { Inheritance.raiseNull(); return; }).flightTime, (body_ orelse { Inheritance.raiseNull(); return; }).flightSustain, (body_ orelse { Inheritance.raiseNull(); return; }).flightSpeed, (body_ orelse { Inheritance.raiseNull(); return; }).gravity_Field, (body_ orelse { Inheritance.raiseNull(); return; }).maxFall_Field)) orelse return);
            (body_ orelse { Inheritance.raiseNull(); return; }).vy = (((after - before)) / seconds);
            (body_ orelse { Inheritance.raiseNull(); return; }).remainderY = ((body_ orelse { Inheritance.raiseNull(); return; }).remainderY + (after - before));
        } else {
            (body_ orelse { Inheritance.raiseNull(); return; }).flightSpeed = @as(f64, @floatFromInt(@as(i32, 0)));
            _ = value_N88876: { const value_N88876_jo = body_; const value_N88876_jv = (if ((body_ orelse { Inheritance.raiseNull(); return; }).diving) Inheritance.smaller(f64, (body_ orelse { Inheritance.raiseNull(); return; }).diveLimit, ((body_ orelse { Inheritance.raiseNull(); return; }).vy + ((body_ orelse { Inheritance.raiseNull(); return; }).diveGravity * seconds))) else Inheritance.smaller(f64, (body_ orelse { Inheritance.raiseNull(); return; }).maxFall_Field, ((body_ orelse { Inheritance.raiseNull(); return; }).vy + (((if ((body_ orelse { Inheritance.raiseNull(); return; }).dashing) (body_ orelse { Inheritance.raiseNull(); return; }).dashGravity else (body_ orelse { Inheritance.raiseNull(); return; }).gravity_Field)) * ((seconds - sustained)))))); Inheritance.fieldPointer((value_N88876_jo orelse { Inheritance.raiseNull(); return; }), "vy").* = value_N88876_jv; break :value_N88876 {}; };
            if ((body_ orelse { Inheritance.raiseNull(); return; }).climbing) {
                (body_ orelse { Inheritance.raiseNull(); return; }).vy = (@as(f64, @floatFromInt((body_ orelse { Inheritance.raiseNull(); return; }).climb)) * limit);
            }
            (body_ orelse { Inheritance.raiseNull(); return; }).remainderY = ((body_ orelse { Inheritance.raiseNull(); return; }).remainderY + ((body_ orelse { Inheritance.raiseNull(); return; }).vy * seconds));
        }
        (body_ orelse { Inheritance.raiseNull(); return; }).climb = 0;
        const dx: i32 = Inheritance.toInteger(i32, (body_ orelse { Inheritance.raiseNull(); return; }).remainderX);
        const dy: i32 = Inheritance.toInteger(i32, (body_ orelse { Inheritance.raiseNull(); return; }).remainderY);
        (body_ orelse { Inheritance.raiseNull(); return; }).remainderX = ((body_ orelse { Inheritance.raiseNull(); return; }).remainderX - @as(f64, @floatFromInt(dx)));
        (body_ orelse { Inheritance.raiseNull(); return; }).remainderY = ((body_ orelse { Inheritance.raiseNull(); return; }).remainderY - @as(f64, @floatFromInt(dy)));
        const x: i32 = ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% dx);
        var y: i32 = ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% dy);
        const height: i32 = ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getY2", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return));
        const wasGrounded: bool = (body_ orelse { Inheritance.raiseNull(); return; }).grounded_Field;
        (body_ orelse { Inheritance.raiseNull(); return; }).grounded_Field = false;
        for ((Inheritance.jx(Inheritance.forEachItems(?*BasicArrayList, JavaRc.rd(self.surfaces))) orelse return)) |platforms| {
            const jrcl_N90484 = JavaRc.enter(); defer JavaRc.leave(jrcl_N90484);
            _ = JavaRc.rd(platforms);
            const fixed: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ platforms, JavaRc.rd(GDPlatformMotion.WHOLE_OBJECT) })) orelse return));
            {
                var i: i32 = 0;
                while ((i < (Inheritance.jx((platforms orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
                const jrcl_N90590 = JavaRc.enter(); defer JavaRc.leave(jrcl_N90590);
                const platform: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((platforms orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
                if ((Object.same(platform, layer) or (Inheritance.jx((platform orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
                    continue;
                }
                const field: bool = !Object.same(JavaRc.rd(Inheritance.fieldPointer((platform orelse { Inheritance.raiseNull(); return; }), "field").*), JavaRc.rd((jclinit_N90811: { if (Inheritance.initialize(GDMarchingField)) return; break :jclinit_N90811 Inheritance.Declaring(GDMarchingField, "EMPTY").EMPTY; })));
                const grid: bool = !Object.same(JavaRc.rd(Inheritance.fieldPointer((platform orelse { Inheritance.raiseNull(); return; }), "grid").*), JavaRc.rd((jclinit_N90890: { if (Inheritance.initialize(GDMutableGrid)) return; break :jclinit_N90890 Inheritance.Declaring(GDMutableGrid, "EMPTY").EMPTY; })));
                const rectangles: []i32 = (if (field) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((platform orelse { Inheritance.raiseNull(); return; }), "field").*) orelse { Inheritance.raiseNull(); return; }).hitboxes()) orelse return) else (if (grid) JavaRc.rd((JavaRc.rd(Inheritance.fieldPointer((platform orelse { Inheritance.raiseNull(); return; }), "grid").*) orelse { Inheritance.raiseNull(); return; }).bounds) else fixed));
                const whole: bool = ((Inheritance.arrayLength(rectangles) orelse return) == @as(i32, 0));
                if ((((field or grid)) and whole)) {
                    continue;
                }
                {
                    var r: i32 = 0;
                    while ((r < Inheritance.larger(i32, @as(i32, 4), (Inheritance.arrayLength(rectangles) orelse return)))) : (r = (r +% @as(i32, 4))) {
                    const jrcl_N91201 = JavaRc.enter(); defer JavaRc.leave(jrcl_N91201);
                    const left: i32 = (((if (field) @as(i32, 0) else (Inheritance.jx(Inheritance.call((platform orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return))) +% ((if (whole) @as(i32, 0) else (Inheritance.at(rectangles, r) orelse return).*)));
                    const right: i32 = (if (whole) (Inheritance.jx(Inheritance.call((platform orelse { Inheritance.raiseNull(); return; }), "getX2", .{  })) orelse return) else (left +% (Inheritance.at(rectangles, (r +% @as(i32, 2))) orelse return).*));
                    if (((x >= right) or (((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getX2", .{  })) orelse return) +% dx) <= left))) {
                        continue;
                    }
                    const top: i32 = (((if (field) @as(i32, 0) else (Inheritance.jx(Inheritance.call((platform orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return))) +% ((if (whole) @as(i32, 0) else (Inheritance.at(rectangles, (r +% @as(i32, 1))) orelse return).*)));
                    const bottom: i32 = (if (whole) (Inheritance.jx(Inheritance.call((platform orelse { Inheritance.raiseNull(); return; }), "getY2", .{  })) orelse return) else (top +% (Inheritance.at(rectangles, (r +% @as(i32, 3))) orelse return).*));
                    const footAtTop: bool = (((body_ orelse { Inheritance.raiseNull(); return; }).initialStep and (body_ orelse { Inheritance.raiseNull(); return; }).footOrigin) and ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) == top));
                    const startsOnFloor: bool = ((((((body_ orelse { Inheritance.raiseNull(); return; }).initialStep or grid)) and !((Inheritance.jx(self.body(platform)) orelse return) orelse { Inheritance.raiseNull(); return; }).jumpThrough_Field) and ((footAtTop or (((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% @divTrunc(height, @as(i32, 2))) <= top)))) and ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getY2", .{  })) orelse return) > top));
                    if (((((body_ orelse { Inheritance.raiseNull(); return; }).vy >= @as(f64, @floatFromInt(@as(i32, 0)))) and ((((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getY2", .{  })) orelse return) <= top) or startsOnFloor))) and ((y +% height) >= top))) {
                        y = (top -% height);
                        (body_ orelse { Inheritance.raiseNull(); return; }).flightSpeed = @as(f64, @floatFromInt(@as(i32, 0)));
                        (body_ orelse { Inheritance.raiseNull(); return; }).grounded_Field = true;
                        (body_ orelse { Inheritance.raiseNull(); return; }).diving = false;
                        (body_ orelse { Inheritance.raiseNull(); return; }).canJump_Field = true;
                        (body_ orelse { Inheritance.raiseNull(); return; }).vy = @as(f64, @floatFromInt(@as(i32, 0)));
                        (body_ orelse { Inheritance.raiseNull(); return; }).remainderY = @as(f64, @floatFromInt(@as(i32, 0)));
                    } else if ((((!((Inheritance.jx(self.body(platform)) orelse return) orelse { Inheritance.raiseNull(); return; }).jumpThrough_Field and ((body_ orelse { Inheritance.raiseNull(); return; }).vy < @as(f64, @floatFromInt(@as(i32, 0))))) and ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) >= bottom)) and (y <= bottom))) {
                        y = bottom;
                        (body_ orelse { Inheritance.raiseNull(); return; }).flightSpeed = @as(f64, @floatFromInt(@as(i32, 0)));
                        (body_ orelse { Inheritance.raiseNull(); return; }).vy = @as(f64, @floatFromInt(@as(i32, 0)));
                        (body_ orelse { Inheritance.raiseNull(); return; }).remainderY = @as(f64, @floatFromInt(@as(i32, 0)));
                    }
                    }
                }
                }
            }
        }
        if ((body_ orelse { Inheritance.raiseNull(); return; }).grounded_Field) {
            (body_ orelse { Inheritance.raiseNull(); return; }).remainingMillis = 0;
        } else if (((wasGrounded and !takingOff) and ((body_ orelse { Inheritance.raiseNull(); return; }).graceMillis >= @as(i64, 0)))) {
            (body_ orelse { Inheritance.raiseNull(); return; }).canJump_Field = false;
            (body_ orelse { Inheritance.raiseNull(); return; }).remainingMillis = (body_ orelse { Inheritance.raiseNull(); return; }).graceMillis;
        }
        (body_ orelse { Inheritance.raiseNull(); return; }).initialStep = false;
        _ = (Inheritance.jx(jcall_N93630: { const jcall_N93630_jo = layer; const jcall_N93630_ja = .{ x, y, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N93630 (jcall_N93630_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N93630_ja[0], jcall_N93630_ja[1], jcall_N93630_ja[2]); }) orelse return);
        _ = (layer orelse { Inheritance.raiseNull(); return; }).updateGDObject(elapsed);
    }
    pub const Body = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Body";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        controls: []?*String = &.{},
        vx: f64 = 0.0,
        vy: f64 = 0.0,
        remainderX: f64 = 0.0,
        remainderY: f64 = 0.0,
        grounded_Field: bool = false,
        footOrigin: bool = false,
        graceMillis: i64 = 0,
        remainingMillis: i64 = 0,
        initialStep: bool = false,
        paused: bool = false,
        canJump_Field: bool = false,
        jump: bool = false,
        jumpHeld: bool = false,
        touchJumpHeld: bool = false,
        jumpSpeed_Field: f64 = 0.0,
        customJumpSpeed: bool = false,
        evaluator: bool = false,
        customSustain: bool = false,
        gravity_Field: f64 = 0.0,
        maxFall_Field: f64 = 0.0,
        customGravity: bool = false,
        customMaxFall: bool = false,
        flightTime: f64 = 0.0,
        flightSpeed: f64 = 0.0,
        flightSustain: f64 = 0.0,
        sustainLeft: f64 = 0.0,
        sustainDuration: f64 = 0.0,
        diving: bool = false,
        requestDive: bool = false,
        dashHeld: bool = false,
        dashing: bool = false,
        dashReady: bool = false,
        facing: i32 = 0,
        dashTime: f64 = 0.0,
        dashInitial: f64 = 0.0,
        dashAcceleration: f64 = 0.0,
        dashMax: f64 = 0.0,
        dashGravity: f64 = 0.0,
        minDuration: f64 = 0.0,
        maxDuration: f64 = 0.0,
        diveSpeed: f64 = 0.0,
        diveGravity: f64 = 0.0,
        diveLimit: f64 = 0.0,
        move: i32 = 0,
        speedLimit: f64 = 0.0,
        maxSpeed: f64 = 0.0,
        ignoreControls_Field: bool = false,
        jumpThrough_Field: bool = false,
        climbing: bool = false,
        grabLadder: bool = false,
        climb: i32 = 0,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.controls, array_N65815: { const array_N65815_array = Inheritance.allocateArray(?*String, @intCast(0)) catch unreachable; @memset(array_N65815_array, null); break :array_N65815 array_N65815_array; });
            
            
            
            
            
            
            this.graceMillis = @as(i64, -1);
            
            this.initialStep = true;
            
            this.canJump_Field = true;
            
            
            
            
            
            
            
            this.gravity_Field = @as(f64, @floatFromInt(@as(i32, 1000)));
            this.maxFall_Field = @as(f64, @floatFromInt(@as(i32, 700)));
            
            
            
            
            
            
            
            
            
            
            
            this.dashReady = true;
            this.facing = 1;
            
            
            
            
            
            
            
            
            
            
            
            this.speedLimit = @as(f64, @floatFromInt(-1));
            
            
            
            
            
            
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

