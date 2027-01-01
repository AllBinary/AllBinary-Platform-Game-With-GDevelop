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
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
pub const GDTopDownMotion = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDTopDownMotion";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    motions: ?*WeakHashMap = null,
    bounds: ?*HashMap = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.motions, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.bounds, (Inheritance.jx(HashMap.create()) orelse return));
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
    

    pub fn reset(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    

    pub fn grid(self: *Self, layer: ?*GDGameLayer, cellSize: i32, offsetX: i32, offsetY: i32) void {
        const motion_: ?*Motion = Inheritance.upcast(?*Motion, (Inheritance.jx(self.motion(layer)) orelse return));
        (motion_ orelse { Inheritance.raiseNull(); return; }).cellSize = cellSize;
        (motion_ orelse { Inheritance.raiseNull(); return; }).offsetX = offsetX;
        (motion_ orelse { Inheritance.raiseNull(); return; }).offsetY = offsetY;
    }
    

    pub fn usesGrid(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_3 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_3)) and ((Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_3))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }).cellSize > @as(i32, 0)));
    }
    

    pub fn velocity(self: *Self, layer: ?*GDGameLayer, horizontal: bool) f64 {
        const JReturn_4 = f64;
        const motion_: ?*Motion = Inheritance.upcast(?*Motion, (Inheritance.jx(self.motion(layer)) orelse return Inheritance.none(JReturn_4)));
        return (if (horizontal) (motion_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).vx else (motion_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }).vy);
    }
    

    pub fn angle(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_5 = f64;
        return ((Inheritance.jx(self.motion(layer)) orelse return Inheritance.none(JReturn_5)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).movementAngle;
    }
    

    pub fn stoppingCell(position: i32, speed: f64, deceleration: f64, cellSize: i32, offset: i32) i32 {
        const distance: f64 = (if ((deceleration > @as(f64, @floatFromInt(@as(i32, 0))))) ((speed * Inheritance.abs(speed)) / ((@as(f64, @floatFromInt(@as(i32, 2))) * deceleration))) else @as(f64, @floatFromInt(@as(i32, 0))));
        const index: f64 = (((@as(f64, @floatFromInt((position -% offset))) + distance)) / @as(f64, @floatFromInt(cellSize)));
        return (offset +% (cellSize *% Inheritance.toInteger(i32, ((if ((speed < @as(f64, @floatFromInt(@as(i32, 0))))) @floor(index) else @ceil(index))))));
    }
    

    pub fn arrivalVelocity(distance: i32, limit: f64, deceleration: f64, dt: f64) f64 {
        if ((dt <= @as(f64, @floatFromInt(@as(i32, 0))))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        const speed: f64 = (if ((deceleration > @as(f64, @floatFromInt(@as(i32, 0))))) Inheritance.smaller(f64, limit, @sqrt(((@as(f64, @floatFromInt(@as(i32, 2))) * deceleration) * @as(f64, @floatFromInt(Inheritance.abs(distance)))))) else limit);
        return Inheritance.callStatic(Math, "copySign", .{ Inheritance.smaller(f64, speed, (@as(f64, @floatFromInt(Inheritance.abs(distance))) / dt)), @as(f64, @floatFromInt(distance)) });
    }
    

    // throws Exception
    pub fn animateDirection(self: *Self, layer: ?*GDGameLayer, prefix: ?*String, directions: i32, offset: f64) void {
        const body: ?*Motion = Inheritance.upcast(?*Motion, (Inheritance.jx(self.motion(layer)) orelse return));
        if (((directions < @as(i32, 1)) or !(Inheritance.jx(self.moving(layer)) orelse return))) {
            return;
        }
        const degrees: f64 = (std.math.radiansToDegrees(std.math.atan2((body orelse { Inheritance.raiseNull(); return; }).vy, (body orelse { Inheritance.raiseNull(); return; }).vx)) - offset);
        const heading: i32 = Inheritance.callStatic(Math, "floorMod", .{ Inheritance.number(i32, Inheritance.rounded(i64, ((degrees * @as(f64, @floatFromInt(directions))) / @as(f64, 360.0)))), directions });
        const animation: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "getAnimation", .{ String.plus(prefix, heading) })) orelse return));
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "setAnimation", .{ animation })) orelse return)) {
            _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).resetAnimation()) orelse return);
        }
    }
    

    pub fn active(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState, behavior: ?*String) bool {
        const JReturn_9 = bool;
        if ((Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "enabled", .{ layer, behavior })) orelse return Inheritance.none(JReturn_9))) {
            return true;
        }
        const body: ?*Motion = Inheritance.upcast(?*Motion, (Inheritance.jx(self.motion(layer)) orelse return Inheritance.none(JReturn_9)));
        (body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).controls = 0;
        (body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).vx = @as(f64, @floatFromInt(@as(i32, 0)));
        (body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).vy = @as(f64, @floatFromInt(@as(i32, 0)));
        (body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).remainderX = @as(f64, @floatFromInt(@as(i32, 0)));
        (body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).remainderY = @as(f64, @floatFromInt(@as(i32, 0)));
        (body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).brakingX = false;
        (body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).brakingY = false;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).barriers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }), "clear", .{  })) orelse return Inheritance.none(JReturn_9));
        return false;
    }
    

    pub fn usePixelIsometry(self: *Self, layer: ?*GDGameLayer) void {
        ((Inheritance.jx(self.motion(layer)) orelse return) orelse { Inheritance.raiseNull(); return; }).pixelIsometric = true;
    }
    

    pub fn needsBounds(self: *Self) bool {
        const JReturn_11 = bool;
        return Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "isEmpty", .{  });
    }
    

    pub fn registerBounds(self: *Self, name: ?*String, animation: i32, originX: f64, originY: f64, polygons: [][]f64) void {
        const rectangles: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return);
        for ((Inheritance.notNull(polygons) orelse return)) |points| {
            const jrcl_N69774 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69774);
            _ = JavaRc.rd(points);
            if (((Inheritance.arrayLength(points) orelse return) < @as(i32, 6))) {
                continue;
            }
            var left: f64 = (Inheritance.at(points, 0) orelse return).*;
            var right: f64 = left;
            var top: f64 = (Inheritance.at(points, 1) orelse return).*;
            var bottom: f64 = top;
            {
                var i: i32 = 2;
                while ((i < (Inheritance.arrayLength(points) orelse return))) : (i = (i +% @as(i32, 2))) {
                left = Inheritance.smaller(f64, left, (Inheritance.at(points, i) orelse return).*);
                right = Inheritance.larger(f64, right, (Inheritance.at(points, i) orelse return).*);
                top = Inheritance.smaller(f64, top, (Inheritance.at(points, (i +% @as(i32, 1))) orelse return).*);
                bottom = Inheritance.larger(f64, bottom, (Inheritance.at(points, (i +% @as(i32, 1))) orelse return).*);
                }
            }
            if (((right > left) and (bottom > top))) {
                _ = (Inheritance.jx(jcall_N70531: { const jcall_N70531_jo = rectangles; const jcall_N70531_ja = .{ Inheritance.arrayDupe(i32, &[_]i32{ Inheritance.toInteger(i32, @floor((left - originX))), Inheritance.toInteger(i32, @floor((top - originY))), Inheritance.toInteger(i32, @ceil((right - originX))), Inheritance.toInteger(i32, @ceil((bottom - originY))) }) }; break :jcall_N70531 Inheritance.call((jcall_N70531_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N70531_ja); }) orelse return);
            }
        }
        _ = Inheritance.cast([][]i32, jcall_N70878: { const jcall_N70878_jo = JavaRc.rd(self.bounds); const jcall_N70878_ja = .{ String.plus(String.plus(name, String.literal("/")), animation), (Inheritance.jx(Inheritance.call((rectangles orelse { Inheritance.raiseNull(); return; }), "toArray", .{ array_N70971: { const array_N70971_array = Inheritance.allocateArray([]i32, @intCast(0)) catch unreachable; @memset(array_N70971_array, &.{}); break :array_N70971 array_N70971_array; } })) orelse return) }; break :jcall_N70878 Inheritance.call((jcall_N70878_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N70878_ja); });
    }
    

    pub fn motion(self: *Self, layer: ?*GDGameLayer) ?*Motion {
        const JReturn_15 = ?*Motion;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_15))) {
            _ = Inheritance.cast(?*Motion, (Inheritance.jx(jcall_N71205: { const jcall_N71205_jo = JavaRc.rd(self.motions); const jcall_N71205_ja = .{ layer, (Inheritance.jx(Motion.create()) orelse return Inheritance.none(JReturn_15)) }; break :jcall_N71205 Inheritance.call((jcall_N71205_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "put", jcall_N71205_ja); }) orelse return Inheritance.none(JReturn_15)));
        }
        return Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "get", .{ layer })));
    }
    

    pub fn movingAround(self: *Self, layer: ?*GDGameLayer, center: f64, tolerance: f64) bool {
        const JReturn_16 = bool;
        if (!(Inheritance.jx(self.moving(layer)) orelse return Inheritance.none(JReturn_16))) {
            return false;
        }
        const body: ?*Motion = Inheritance.upcast(?*Motion, (Inheritance.jx(self.motion(layer)) orelse return Inheritance.none(JReturn_16)));
        const delta: f64 = (std.math.radiansToDegrees(std.math.atan2((body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).vy, (body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_16); }).vx)) - center);
        return (Inheritance.abs(Inheritance.callStatic(Math, "IEEEremainder", .{ delta, 360.0 })) <= tolerance);
    }
    

    pub fn moving(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_17 = bool;
        const body: ?*Motion = Inheritance.upcast(?*Motion, Inheritance.cast(?*Motion, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.motions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_17))));
        return (!Object.isNull(body) and ((((body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).vx != @as(f64, @floatFromInt(@as(i32, 0)))) or ((body orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }).vy != @as(f64, @floatFromInt(@as(i32, 0)))))));
    }
    

    pub fn remappedControls(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState, behavior: ?*String, up: ?*String, left: ?*String, down: ?*String, right: ?*String) void {
        if (!(Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "enabled", .{ layer, behavior })) orelse return)) {
            return;
        }
        if ((!(Inheritance.jx(Inheritance.call((up orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(up)) orelse return))) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Up"))) orelse return);
        }
        if ((!(Inheritance.jx(Inheritance.call((left orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(left)) orelse return))) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Left"))) orelse return);
        }
        if ((!(Inheritance.jx(Inheritance.call((down orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(down)) orelse return))) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Down"))) orelse return);
        }
        if ((!(Inheritance.jx(Inheritance.call((right orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(right)) orelse return))) {
            _ = (Inheritance.jx(self.control(layer, String.literal("Right"))) orelse return);
        }
    }
    

    pub fn control(self: *Self, layer: ?*GDGameLayer, name: ?*String) void {
        const body: ?*Motion = Inheritance.upcast(?*Motion, (Inheritance.jx(self.motion(layer)) orelse return));
        if ((Inheritance.jx(Inheritance.call(String.literal("Left").?, "equalsIgnoreCase", .{ name })) orelse return)) {
            (body orelse { Inheritance.raiseNull(); return; }).controls = ((body orelse { Inheritance.raiseNull(); return; }).controls | @as(i32, 1));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Right").?, "equalsIgnoreCase", .{ name })) orelse return)) {
            (body orelse { Inheritance.raiseNull(); return; }).controls = ((body orelse { Inheritance.raiseNull(); return; }).controls | @as(i32, 2));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Up").?, "equalsIgnoreCase", .{ name })) orelse return)) {
            (body orelse { Inheritance.raiseNull(); return; }).controls = ((body orelse { Inheritance.raiseNull(); return; }).controls | @as(i32, 4));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Down").?, "equalsIgnoreCase", .{ name })) orelse return)) {
            (body orelse { Inheritance.raiseNull(); return; }).controls = ((body orelse { Inheritance.raiseNull(); return; }).controls | @as(i32, 8));
        }
    }
    

    pub fn useNavigationCollision(self: *Self, layer: ?*GDGameLayer) void {
        ((Inheritance.jx(self.motion(layer)) orelse return) orelse { Inheritance.raiseNull(); return; }).navigationCollision = true;
    }
    

    pub fn separate(self: *Self, layer: ?*GDGameLayer, obstacle: ?*GDGameLayer) void {
        const body: ?*Motion = Inheritance.upcast(?*Motion, (Inheritance.jx(self.motion(layer)) orelse return));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd((body orelse { Inheritance.raiseNull(); return; }).barriers) orelse { Inheritance.raiseNull(); return; }), "contains", .{ obstacle })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((body orelse { Inheritance.raiseNull(); return; }).barriers) orelse { Inheritance.raiseNull(); return; }), "add", .{ obstacle })) orelse return);
        }
        _ = self.pushOut(layer, obstacle, body);
    }
    

    pub fn pushOut(self: *Self, layer: ?*GDGameLayer, obstacle: ?*GDGameLayer, body: ?*Motion) void {
        const surfaces: []i32 = JavaRc.rd(Inheritance.fieldPointer((obstacle orelse { Inheritance.raiseNull(); return; }), "tileSurfaces").*);
        if (!Object.same(surfaces, JavaRc.rd((jclinit_N73808: { if (Inheritance.initialize(GDGameLayer)) return; break :jclinit_N73808 Inheritance.Declaring(GDGameLayer, "NO_TILE_SURFACES").NO_TILE_SURFACES; })))) {
            {
                var i: i32 = 0;
                while ((i < (Inheritance.arrayLength(surfaces) orelse return))) : (i = (i +% @as(i32, 4))) {
                const jrcl_N73833 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73833);
                _ = (Inheritance.jx(self.separateRectangle(layer, body, ((Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% (Inheritance.at(surfaces, i) orelse return).*), ((Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% (Inheritance.at(surfaces, (i +% @as(i32, 1))) orelse return).*), ((Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% (Inheritance.at(surfaces, (i +% @as(i32, 2))) orelse return).*), ((Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% (Inheritance.at(surfaces, (i +% @as(i32, 3))) orelse return).*))) orelse return);
                }
            }
            return;
        }
        const key: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((obstacle orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "name").*), String.literal("/")), Inheritance.fieldPointer((Inheritance.fieldPointer((obstacle orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "animation").*));
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ key })) orelse return)) {
            for ((Inheritance.notNull(Inheritance.cast([][]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return; }), "get", .{ key })) orelse return))) orelse return)) |rectangle| {
                const jrcl_N74653 = JavaRc.enter(); defer JavaRc.leave(jrcl_N74653);
                _ = JavaRc.rd(rectangle);
                _ = (Inheritance.jx(self.separateRectangle(layer, body, ((Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% (Inheritance.at(rectangle, 0) orelse return).*), ((Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% (Inheritance.at(rectangle, 1) orelse return).*), ((Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% (Inheritance.at(rectangle, 2) orelse return).*), ((Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% (Inheritance.at(rectangle, 3) orelse return).*))) orelse return);
            }
        } else {
            _ = (Inheritance.jx(self.separateRectangle(layer, body, (Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return), (Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return), ((Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% Inheritance.fieldPointer((Inheritance.fieldPointer((obstacle orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*), ((Inheritance.jx(Inheritance.call((obstacle orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% Inheritance.fieldPointer((Inheritance.fieldPointer((obstacle orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*))) orelse return);
        }
    }
    

    pub fn separateRectangle(self: *Self, layer: ?*GDGameLayer, body: ?*Motion, minX: i32, minY: i32, maxX: i32, maxY: i32) void {
        const x: i32 = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return);
        const y: i32 = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return);
        const key: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "name").*), String.literal("/")), Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "animation").*));
        const shapes: [][]i32 = Inheritance.cast([][]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bounds) orelse { Inheritance.raiseNull(); return; }), "get", .{ key })) orelse return));
        if (!Object.isNull(shapes)) {
            for ((Inheritance.notNull(shapes) orelse return)) |shape| {
                const jrcl_N75690 = JavaRc.enter(); defer JavaRc.leave(jrcl_N75690);
                _ = JavaRc.rd(shape);
                _ = (Inheritance.jx(self.resolveOverlap(layer, body, (((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% (Inheritance.at(shape, 2) orelse return).*) -% minX), ((maxX -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)) -% (Inheritance.at(shape, 0) orelse return).*), (((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% (Inheritance.at(shape, 3) orelse return).*) -% minY), ((maxY -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)) -% (Inheritance.at(shape, 1) orelse return).*))) orelse return);
            }
        } else {
            _ = (Inheritance.jx(self.resolveOverlap(layer, body, ((x +% Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*) -% minX), (maxX -% x), ((y +% Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*) -% minY), (maxY -% y))) orelse return);
        }
    }
    

    pub fn resolveOverlap(self: *Self, layer: ?*GDGameLayer, body: ?*Motion, left: i32, right: i32, top: i32, bottom: i32) void {
        _ = &self;
        const x: i32 = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return);
        const y: i32 = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return);
        if (((((left <= @as(i32, 0)) or (right <= @as(i32, 0))) or (top <= @as(i32, 0))) or (bottom <= @as(i32, 0)))) {
            return;
        }
        if ((Inheritance.smaller(i32, left, right) < Inheritance.smaller(i32, top, bottom))) {
            _ = (Inheritance.jx(jcall_N76817: { const jcall_N76817_jo = layer; const jcall_N76817_ja = .{ (x +% ((if ((left < right)) (-%left) else right))), y, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N76817 (jcall_N76817_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N76817_ja[0], jcall_N76817_ja[1], jcall_N76817_ja[2]); }) orelse return);
            (body orelse { Inheritance.raiseNull(); return; }).vx = @as(f64, @floatFromInt(@as(i32, 0)));
            (body orelse { Inheritance.raiseNull(); return; }).remainderX = @as(f64, @floatFromInt(@as(i32, 0)));
        } else {
            _ = (Inheritance.jx(jcall_N76583: { const jcall_N76583_jo = layer; const jcall_N76583_ja = .{ x, (y +% ((if ((top < bottom)) (-%top) else bottom))), (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N76583 (jcall_N76583_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N76583_ja[0], jcall_N76583_ja[1], jcall_N76583_ja[2]); }) orelse return);
            (body orelse { Inheritance.raiseNull(); return; }).vy = @as(f64, @floatFromInt(@as(i32, 0)));
            (body orelse { Inheritance.raiseNull(); return; }).remainderY = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        _ = (layer orelse { Inheritance.raiseNull(); return; }).updateGDObject(0);
    }
    

    pub fn ignoreDefaultControls(self: *Self, layer: ?*GDGameLayer, ignore: bool) void {
        ((Inheritance.jx(self.motion(layer)) orelse return) orelse { Inheritance.raiseNull(); return; }).defaultControls = (if (ignore) @as(i32, 0) else @as(i32, 1));
    }
    

    pub fn setting(self: *Self, layer: ?*GDGameLayer, speed: bool, initial: f64) f64 {
        const JReturn_29 = f64;
        const motion_: ?*Motion = Inheritance.upcast(?*Motion, (Inheritance.jx(self.motion(layer)) orelse return Inheritance.none(JReturn_29)));
        const setting_: f64 = (if (speed) (motion_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).speedSetting else (motion_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).decelerationSetting);
        return (if ((setting_ < @as(f64, @floatFromInt(@as(i32, 0))))) initial else setting_);
    }
    

    pub fn configure(self: *Self, layer: ?*GDGameLayer, speed: bool, value: f64) void {
        if (speed) {
            _ = value_N77823: { const value_N77823_jo = (Inheritance.jx(self.motion(layer)) orelse return); const value_N77823_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N77823_jo orelse { Inheritance.raiseNull(); return; }), "speedSetting").* = value_N77823_jv; break :value_N77823 {}; };
        } else {
            _ = value_N77719: { const value_N77719_jo = (Inheritance.jx(self.motion(layer)) orelse return); const value_N77719_jv = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), value); Inheritance.fieldPointer((value_N77719_jo orelse { Inheritance.raiseNull(); return; }), "decelerationSetting").* = value_N77719_jv; break :value_N77719 {}; };
        }
    }
    

    // throws Exception
    pub fn step(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState, elapsed: i64, initialControls: bool, diagonals: bool, defaultSpeed: f64, acceleration: f64, defaultDeceleration: f64, rotate: bool, turnRate: f64, offset: f64, movementOffset: f64) void {
        @setEvalBranchQuota(5912);
        const body: ?*Motion = Inheritance.upcast(?*Motion, (Inheritance.jx(self.motion(layer)) orelse return));
        const speed: f64 = (if (((body orelse { Inheritance.raiseNull(); return; }).speedSetting < @as(f64, @floatFromInt(@as(i32, 0))))) defaultSpeed else (body orelse { Inheritance.raiseNull(); return; }).speedSetting);
        const defaults: bool = (if (((body orelse { Inheritance.raiseNull(); return; }).defaultControls < @as(i32, 0))) initialControls else ((body orelse { Inheritance.raiseNull(); return; }).defaultControls == @as(i32, 1)));
        const deceleration: f64 = (if (((body orelse { Inheritance.raiseNull(); return; }).decelerationSetting < @as(f64, @floatFromInt(@as(i32, 0))))) defaultDeceleration else (body orelse { Inheritance.raiseNull(); return; }).decelerationSetting);
        const dt: f64 = (@as(f64, @floatFromInt(Inheritance.larger(i64, @as(i64, 0), elapsed))) * @as(f64, 0.001));
        const keys: i32 = (body orelse { Inheritance.raiseNull(); return; }).controls;
        (body orelse { Inheritance.raiseNull(); return; }).controls = 0;
        const x: i32 = (((if (((((keys & @as(i32, 2))) != @as(i32, 0)) or (defaults and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Right"))) orelse return)))) @as(i32, 1) else @as(i32, 0))) -% ((if (((((keys & @as(i32, 1))) != @as(i32, 0)) or (defaults and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Left"))) orelse return)))) @as(i32, 1) else @as(i32, 0))));
        const y: i32 = (if ((!diagonals and (x != @as(i32, 0)))) @as(i32, 0) else (((if (((((keys & @as(i32, 8))) != @as(i32, 0)) or (defaults and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Down"))) orelse return)))) @as(i32, 1) else @as(i32, 0))) -% ((if (((((keys & @as(i32, 4))) != @as(i32, 0)) or (defaults and (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).held(String.literal("Up"))) orelse return)))) @as(i32, 1) else @as(i32, 0)))));
        const grid_: bool = (((body orelse { Inheritance.raiseNull(); return; }).cellSize > @as(i32, 0)) and (movementOffset == @as(f64, @floatFromInt(@as(i32, 0)))));
        const brakeX: bool = ((grid_ and (x == @as(i32, 0))) and (Inheritance.abs((body orelse { Inheritance.raiseNull(); return; }).vx) > @as(f64, 0.00001)));
        const brakeY: bool = ((grid_ and (y == @as(i32, 0))) and (Inheritance.abs((body orelse { Inheritance.raiseNull(); return; }).vy) > @as(f64, 0.00001)));
        if ((brakeX and !(body orelse { Inheritance.raiseNull(); return; }).brakingX)) {
            _ = value_N79643: { const value_N79643_jo = body; const value_N79643_jv = (Inheritance.jx(GDTopDownMotion.stoppingCell((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return), (body orelse { Inheritance.raiseNull(); return; }).vx, deceleration, (body orelse { Inheritance.raiseNull(); return; }).cellSize, (body orelse { Inheritance.raiseNull(); return; }).offsetX)) orelse return); Inheritance.fieldPointer((value_N79643_jo orelse { Inheritance.raiseNull(); return; }), "targetX").* = value_N79643_jv; break :value_N79643 {}; };
        }
        if ((brakeY and !(body orelse { Inheritance.raiseNull(); return; }).brakingY)) {
            _ = value_N79853: { const value_N79853_jo = body; const value_N79853_jv = (Inheritance.jx(GDTopDownMotion.stoppingCell((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return), (body orelse { Inheritance.raiseNull(); return; }).vy, deceleration, (body orelse { Inheritance.raiseNull(); return; }).cellSize, (body orelse { Inheritance.raiseNull(); return; }).offsetY)) orelse return); Inheritance.fieldPointer((value_N79853_jo orelse { Inheritance.raiseNull(); return; }), "targetY").* = value_N79853_jv; break :value_N79853 {}; };
        }
        (body orelse { Inheritance.raiseNull(); return; }).brakingX = brakeX;
        (body orelse { Inheritance.raiseNull(); return; }).brakingY = brakeY;
        const active_: bool = ((x != @as(i32, 0)) or (y != @as(i32, 0)));
        const heading: f64 = (std.math.atan2(@as(f64, @floatFromInt(y)), @as(f64, @floatFromInt(x))) + std.math.degreesToRadians(movementOffset));
        const goalX: f64 = (if (active_) (speed * @cos(heading)) else @as(f64, @floatFromInt(@as(i32, 0))));
        const goalY: f64 = (if (active_) (speed * @sin(heading)) else @as(f64, @floatFromInt(@as(i32, 0))));
        const difference: f64 = Inheritance.callStatic(Math, "hypot", .{ (goalX - (body orelse { Inheritance.raiseNull(); return; }).vx), (goalY - (body orelse { Inheritance.raiseNull(); return; }).vy) });
        const limit: f64 = (dt * ((if (active_) acceleration else deceleration)));
        if ((difference <= limit)) {
            (body orelse { Inheritance.raiseNull(); return; }).vx = goalX;
            (body orelse { Inheritance.raiseNull(); return; }).vy = goalY;
        } else {
            (body orelse { Inheritance.raiseNull(); return; }).vx = ((body orelse { Inheritance.raiseNull(); return; }).vx + ((((goalX - (body orelse { Inheritance.raiseNull(); return; }).vx)) * limit) / difference));
            (body orelse { Inheritance.raiseNull(); return; }).vy = ((body orelse { Inheritance.raiseNull(); return; }).vy + ((((goalY - (body orelse { Inheritance.raiseNull(); return; }).vy)) * limit) / difference));
        }
        if (brakeX) {
            _ = value_N81100: { const value_N81100_jo = body; const value_N81100_jv = (Inheritance.jx(GDTopDownMotion.arrivalVelocity(((body orelse { Inheritance.raiseNull(); return; }).targetX -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)), speed, deceleration, dt)) orelse return); Inheritance.fieldPointer((value_N81100_jo orelse { Inheritance.raiseNull(); return; }), "vx").* = value_N81100_jv; break :value_N81100 {}; };
            if (!diagonals) {
                (body orelse { Inheritance.raiseNull(); return; }).vy = @as(f64, @floatFromInt(@as(i32, 0)));
            }
        }
        if (brakeY) {
            _ = value_N81327: { const value_N81327_jo = body; const value_N81327_jv = (Inheritance.jx(GDTopDownMotion.arrivalVelocity(((body orelse { Inheritance.raiseNull(); return; }).targetY -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)), speed, deceleration, dt)) orelse return); Inheritance.fieldPointer((value_N81327_jo orelse { Inheritance.raiseNull(); return; }), "vy").* = value_N81327_jv; break :value_N81327 {}; };
            if (!diagonals) {
                (body orelse { Inheritance.raiseNull(); return; }).vx = @as(f64, @floatFromInt(@as(i32, 0)));
            }
        }
        if (!(Inheritance.jx(self.moving(layer)) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((body orelse { Inheritance.raiseNull(); return; }).barriers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
            return;
        }
        _ = value_N81628: { const value_N81628_jo = body; const value_N81628_jv = std.math.radiansToDegrees(std.math.atan2((body orelse { Inheritance.raiseNull(); return; }).vy, (body orelse { Inheritance.raiseNull(); return; }).vx)); Inheritance.fieldPointer((value_N81628_jo orelse { Inheritance.raiseNull(); return; }), "movementAngle").* = value_N81628_jv; break :value_N81628 {}; };
        if ((body orelse { Inheritance.raiseNull(); return; }).pixelIsometric) {
            const projected: f64 = (@sqrt(0.5) * dt);
            (body orelse { Inheritance.raiseNull(); return; }).remainderX = ((body orelse { Inheritance.raiseNull(); return; }).remainderX + ((((body orelse { Inheritance.raiseNull(); return; }).vx - (body orelse { Inheritance.raiseNull(); return; }).vy)) * projected));
            (body orelse { Inheritance.raiseNull(); return; }).remainderY = ((body orelse { Inheritance.raiseNull(); return; }).remainderY + (((((body orelse { Inheritance.raiseNull(); return; }).vx + (body orelse { Inheritance.raiseNull(); return; }).vy)) * projected) * @as(f64, 0.5)));
        } else {
            (body orelse { Inheritance.raiseNull(); return; }).remainderX = ((body orelse { Inheritance.raiseNull(); return; }).remainderX + ((body orelse { Inheritance.raiseNull(); return; }).vx * dt));
            (body orelse { Inheritance.raiseNull(); return; }).remainderY = ((body orelse { Inheritance.raiseNull(); return; }).remainderY + ((body orelse { Inheritance.raiseNull(); return; }).vy * dt));
        }
        const dx: i32 = Inheritance.toInteger(i32, (body orelse { Inheritance.raiseNull(); return; }).remainderX);
        const dy: i32 = Inheritance.toInteger(i32, (body orelse { Inheritance.raiseNull(); return; }).remainderY);
        (body orelse { Inheritance.raiseNull(); return; }).remainderX = ((body orelse { Inheritance.raiseNull(); return; }).remainderX - @as(f64, @floatFromInt(dx)));
        (body orelse { Inheritance.raiseNull(); return; }).remainderY = ((body orelse { Inheritance.raiseNull(); return; }).remainderY - @as(f64, @floatFromInt(dy)));
        if (rotate) {
            const diff: f64 = Inheritance.callStatic(Math, "IEEEremainder", .{ ((std.math.radiansToDegrees(std.math.atan2((body orelse { Inheritance.raiseNull(); return; }).vy, (body orelse { Inheritance.raiseNull(); return; }).vx)) + offset) - @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)))), @as(f64, @floatFromInt(@as(i32, 360))) });
            (body orelse { Inheritance.raiseNull(); return; }).remainderAngle = ((body orelse { Inheritance.raiseNull(); return; }).remainderAngle + Inheritance.larger(f64, ((-turnRate) * dt), Inheritance.smaller(f64, diff, (turnRate * dt))));
            const change: i32 = Inheritance.toInteger(i32, (body orelse { Inheritance.raiseNull(); return; }).remainderAngle);
            (body orelse { Inheritance.raiseNull(); return; }).remainderAngle = ((body orelse { Inheritance.raiseNull(); return; }).remainderAngle - @as(f64, @floatFromInt(change)));
            if ((change != @as(i32, 0))) {
                _ = (Inheritance.jx(jcall_N82959: { const jcall_N82959_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N82959_ja = .{ Inheritance.number(i16, ((@as(i32, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)) +% change))), layer }; break :jcall_N82959 (jcall_N82959_jo orelse { Inheritance.raiseNull(); return; }).setAngle2(jcall_N82959_ja[0], jcall_N82959_ja[1]); }) orelse return);
            }
        }
        if ((brakeX and (((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% dx) == (body orelse { Inheritance.raiseNull(); return; }).targetX))) {
            (body orelse { Inheritance.raiseNull(); return; }).vx = @as(f64, @floatFromInt(@as(i32, 0)));
            (body orelse { Inheritance.raiseNull(); return; }).remainderX = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        if ((brakeY and (((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% dy) == (body orelse { Inheritance.raiseNull(); return; }).targetY))) {
            (body orelse { Inheritance.raiseNull(); return; }).vy = @as(f64, @floatFromInt(@as(i32, 0)));
            (body orelse { Inheritance.raiseNull(); return; }).remainderY = @as(f64, @floatFromInt(@as(i32, 0)));
        }
        var nextX: i32 = ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% dx);
        var nextY: i32 = ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% dy);
        if (((body orelse { Inheritance.raiseNull(); return; }).navigationCollision and !(Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "navigation").*) orelse { Inheritance.raiseNull(); return; }).traversable(nextX, nextY)) orelse return))) {
            if ((Inheritance.jx(jcall_N83670: { const jcall_N83670_jo = JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "navigation").*); const jcall_N83670_ja = .{ nextX, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) }; break :jcall_N83670 (jcall_N83670_jo orelse { Inheritance.raiseNull(); return; }).traversable(jcall_N83670_ja[0], jcall_N83670_ja[1]); }) orelse return)) {
                nextY = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return);
            } else if ((Inheritance.jx(jcall_N83746: { const jcall_N83746_jo = JavaRc.rd(Inheritance.fieldPointer((state orelse { Inheritance.raiseNull(); return; }), "navigation").*); const jcall_N83746_ja = .{ (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return), nextY }; break :jcall_N83746 (jcall_N83746_jo orelse { Inheritance.raiseNull(); return; }).traversable(jcall_N83746_ja[0], jcall_N83746_ja[1]); }) orelse return)) {
                nextX = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return);
            } else {
                nextX = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return);
                nextY = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return);
            }
        }
        (body orelse { Inheritance.raiseNull(); return; }).navigationCollision = false;
        _ = (Inheritance.jx(jcall_N84062: { const jcall_N84062_jo = layer; const jcall_N84062_ja = .{ nextX, nextY, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N84062 (jcall_N84062_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N84062_ja[0], jcall_N84062_ja[1], jcall_N84062_ja[2]); }) orelse return);
        _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).updateGDObject(elapsed)) orelse return);
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, JavaRc.rd((body orelse { Inheritance.raiseNull(); return; }).barriers))) orelse return)) |barrier| {
            const jrcl_N84178 = JavaRc.enter(); defer JavaRc.leave(jrcl_N84178);
            _ = JavaRc.rd(barrier);
            if (!(Inheritance.jx((barrier orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return)) {
                _ = (Inheritance.jx(self.pushOut(layer, barrier, body)) orelse return);
            }
        }
        _ = Inheritance.call((JavaRc.rd((body orelse { Inheritance.raiseNull(); return; }).barriers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    pub const Motion = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Motion";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        vx: f64 = 0.0,
        vy: f64 = 0.0,
        remainderX: f64 = 0.0,
        remainderY: f64 = 0.0,
        remainderAngle: f64 = 0.0,
        movementAngle: f64 = 0.0,
        speedSetting: f64 = 0.0,
        decelerationSetting: f64 = 0.0,
        defaultControls: i32 = 0,
        controls: i32 = 0,
        cellSize: i32 = 0,
        offsetX: i32 = 0,
        offsetY: i32 = 0,
        brakingX: bool = false,
        brakingY: bool = false,
        pixelIsometric: bool = false,
        navigationCollision: bool = false,
        targetX: i32 = 0,
        targetY: i32 = 0,
        barriers: ?*ArrayList = null,

    fn initFields(this: *Self1) void {
            
            
            
            
            
            
            this.speedSetting = @as(f64, @floatFromInt(-1));
            this.decelerationSetting = @as(f64, @floatFromInt(-1));
            this.defaultControls = -1;
            
            
            
            
            
            
            
            
            
            
            JavaRc.store(&this.barriers, (Inheritance.jx(ArrayList.create()) orelse return));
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

