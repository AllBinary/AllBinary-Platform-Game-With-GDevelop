// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const Collections = @import("java/util/Collections.zig").Collections;
const PriorityQueue = @import("java/util/PriorityQueue.zig").PriorityQueue;
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDInstructionState = @import("org/allbinary/game/canvas/GDInstructionState.zig").GDInstructionState;
const Double = @import("java/lang/Double.zig").Double;
const Exception = @import("java/lang/Exception.zig").Exception;
const Comparable = @import("java/lang/Comparable.zig").Comparable;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

// Cell paths with rectangular obstacle costs, in layer coordinates. 
pub const GDPathMotion = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDPathMotion";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    provider: ?*Navigation = null,
    obstacles_Field: ?*ArrayList = null,
    speedLimits: ?*WeakHashMap = null,
    grids: ?*WeakHashMap = null,
    routes: ?*WeakHashMap = null,
    navigationCells: ?*String = null,
    originX: i32 = 0,
    originY: i32 = 0,
    columns: i32 = 0,
    rows: i32 = 0,
    cellWidth: i32 = 0,
    cellHeight: i32 = 0,
    navigationObstacles: ?*String = null,
    pub var GRID: ?*Navigation = null;
    pub var factory: ?*NavigationFactory = null;
    pub var EMPTY: ?*GDPathMotion = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&GRID, Inheritance.upcast(?*Navigation, (Inheritance.jx(GridNavigation.create()) orelse return)));
        JavaRc.store(&factory, Inheritance.upcast(?*NavigationFactory, (Inheritance.jx(GridNavigationFactory.create()) orelse return)));
        JavaRc.store(&EMPTY, (Inheritance.jx(GDPathMotion.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDPathMotion");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDPathMotion");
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
        JavaRc.store(&this.provider, Inheritance.upcast(?*Navigation, GDPathMotion.GRID));
        JavaRc.store(&this.obstacles_Field, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.speedLimits, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.grids, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.routes, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.navigationCells, String.literal(""));
        
        
        
        
        
        
        JavaRc.store(&this.navigationObstacles, String.literal(""));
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
    

    pub fn registerNavigation(factory_: ?*NavigationFactory) void {
        if (Self.jclinit()) return Inheritance.none(void);
        JavaRc.store(&GDPathMotion.factory, Inheritance.upcast(@TypeOf(GDPathMotion.factory), factory_));
    }
    

    pub fn movingAround(self: *Self, layer: ?*GDGameLayer, angle: f64, tolerance: f64) bool {
        const JReturn_10 = bool;
        const route: ?*Route = Inheritance.upcast(?*Route, Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_10))));
        return ((!Object.isNull(route) and ((route orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).speed_Field > @as(f64, @floatFromInt(@as(i32, 0))))) and (Inheritance.abs(Inheritance.callStatic(Math, "IEEEremainder", .{ ((route orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_10); }).heading - angle), @as(f64, @floatFromInt(@as(i32, 360))) })) <= tolerance));
    }
    

    pub fn speed(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_11 = f64;
        const route: ?*Route = Inheritance.upcast(?*Route, Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_11))));
        return (if (Object.isNull(route)) @as(f64, 0.0) else (route orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).speed_Field);
    }
    

    pub fn found(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_12 = bool;
        const route: ?*Route = Inheritance.upcast(?*Route, Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_12))));
        return (((!Object.isNull(route) and !(route orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }).pending) and !(route orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }).failedRefresh) and !(Inheritance.jx(Inheritance.call((JavaRc.rd((route orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }).points) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_12)));
    }
    

    pub fn paint(self: *Self, layer: ?*GDGameLayer, graphics: ?*Graphics, x: i32, y: i32) void {
        const route: ?*Route = Inheritance.upcast(?*Route, Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
        if ((Object.isNull(route) or (route orelse { Inheritance.raiseNull(); return; }).pending)) {
            return;
        }
        const previous: i32 = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "getColor", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ 0x4a4a4a })) orelse return);
        var startX: i32 = (x +% @divTrunc(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*, @as(i32, 2)));
        var startY: i32 = (y +% @divTrunc(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*, @as(i32, 2)));
        {
            var index: i32 = (route orelse { Inheritance.raiseNull(); return; }).next;
            while ((index < (Inheritance.jx(Inheritance.call((JavaRc.rd((route orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) : (index +%= 1) {
            const jrcl_N69043 = JavaRc.enter(); defer JavaRc.leave(jrcl_N69043);
            const node: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd((route orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return));
            const nextX: i32 = (((x +% (Inheritance.at(node, 0) orelse return).*) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).X()) orelse return)) +% @divTrunc(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*, @as(i32, 2)));
            const nextY: i32 = (((y +% (Inheritance.at(node, 1) orelse return).*) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Y()) orelse return)) +% @divTrunc(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*, @as(i32, 2)));
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawLine", .{ startX, startY, nextX, nextY })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawLine", .{ startX, (startY +% @as(i32, 1)), nextX, (nextY +% @as(i32, 1)) })) orelse return);
            startX = nextX;
            startY = nextY;
            }
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "setColor", .{ previous });
    }
    

    pub fn limit(self: *Self, layer: ?*GDGameLayer) f64 {
        const JReturn_15 = f64;
        return (Inheritance.unboxed(f64, Inheritance.call((JavaRc.rd(self.speedLimits) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "getOrDefault", .{ layer, Inheritance.box(@as(f64, 0.0)) })) orelse return Inheritance.none(JReturn_15));
    }
    

    pub fn setSpeedLimit(self: *Self, layer: ?*GDGameLayer, limit_: f64) void {
        _ = jcall_N70282: { const jcall_N70282_jo = JavaRc.rd(self.speedLimits); const jcall_N70282_ja = .{ layer, Inheritance.box(@as(f64, @max(@as(f64, @floatFromInt(@as(i32, 0))), limit_))) }; break :jcall_N70282 Inheritance.call((jcall_N70282_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N70282_ja); };
    }
    

    pub fn containsObstacle(self: *Self, obstacle: ?*GDGameLayer) bool {
        const JReturn_17 = bool;
        return (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.navigationCells) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_17)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.navigationObstacles) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "contains", .{ String.plus(String.plus(String.literal("|"), JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((obstacle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "name").*)), String.literal("|")) })) orelse return Inheritance.none(JReturn_17)));
    }
    

    // throws Exception
    pub fn traversable(self: *Self, x: i32, y: i32) bool {
        const JReturn_18 = bool;
        return ((Inheritance.jx(Inheritance.call(self, "cost", .{ x, y, 0, 0 })) orelse return Inheritance.none(JReturn_18)) > @as(f64, @floatFromInt(@as(i32, 0))));
    }
    

    pub fn setNavigation(self: *Self, cells: ?*String, x: i32, y: i32, width: i32, height: i32, cellWidth: i32, cellHeight: i32, obstacles_: ?*String) void {
        if (((((((((self.columns == width) and (self.rows == height)) and (self.originX == x)) and (self.originY == y)) and (self.cellWidth == cellWidth)) and (self.cellHeight == cellHeight)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.navigationCells) orelse { Inheritance.raiseNull(); return; }), "equals", .{ cells })) orelse return)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.navigationObstacles) orelse { Inheritance.raiseNull(); return; }), "equals", .{ obstacles_ })) orelse return))) {
            return;
        }
        if (((((Inheritance.jx(Inheritance.call((cells orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) != (width *% height)) or (cellWidth < @as(i32, 1))) or (cellHeight < @as(i32, 1)))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Invalid scene navigation dimensions") })) orelse return)); return; }
        }
        JavaRc.store(&self.provider, Inheritance.upcast(@TypeOf(self.provider), (Inheritance.jx(Inheritance.call((JavaRc.rd(GDPathMotion.factory) orelse { Inheritance.raiseNull(); return; }), "bake", .{ cells, width, height })) orelse return)));
        JavaRc.store(&self.navigationCells, cells);
        JavaRc.store(&self.navigationObstacles, obstacles_);
        self.originX = x;
        self.originY = y;
        self.columns = width;
        self.rows = height;
        self.cellWidth = cellWidth;
        self.cellHeight = cellHeight;
    }
    

    pub fn distanceSquared(self: *Self, layer: ?*GDGameLayer) i32 {
        const JReturn_20 = i32;
        const route: ?*Route = Inheritance.upcast(?*Route, Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_20))));
        if (Object.isNull(route)) {
            return 0;
        }
        const dx: f64 = @as(f64, @floatFromInt(((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }).X()) orelse return Inheritance.none(JReturn_20)) -% (route orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }).targetX)));
        const dy: f64 = @as(f64, @floatFromInt(((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }).Y()) orelse return Inheritance.none(JReturn_20)) -% (route orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }).targetY)));
        return Inheritance.toInteger(i32, (((dx * dx) + (dy * dy))));
    }
    

    pub fn moving(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_21 = bool;
        return ((Inheritance.jx(self.found(layer)) orelse return Inheritance.none(JReturn_21)) and ((Inheritance.jx(Inheritance.call(self, "speed", .{ layer })) orelse return Inheritance.none(JReturn_21)) > @as(f64, @floatFromInt(@as(i32, 0)))));
    }
    

    pub fn reached(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_22 = bool;
        return !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_22));
    }
    

    // throws Exception
    pub fn stepNavigation(self: *Self, layer: ?*GDGameLayer, state: ?*GDInstructionState, behavior: ?*String, elapsed: i64, speed_: f64, acceleration: f64, rotate: bool, rotation: f64, offset: f64, prefix: ?*String, directions: i32, directionOffset: f64) void {
        if (!(Inheritance.jx(Inheritance.call((state orelse { Inheritance.raiseNull(); return; }), "enabled", .{ layer, behavior })) orelse return)) {
            _ = Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return; }), "remove", .{ layer })) orelse return));
            return;
        }
        const width: i32 = Inheritance.larger(i32, @as(i32, 1), self.cellWidth);
        const height: i32 = Inheritance.larger(i32, @as(i32, 1), self.cellHeight);
        _ = (Inheritance.jx(self.step(layer, elapsed, width, height, true, speed_, acceleration, rotate, rotation, offset, 0, self.originX, self.originY)) orelse return);
        if (((!(Inheritance.jx(self.moving(layer)) orelse return) or (directions <= @as(i32, 0))) or (Inheritance.jx(Inheritance.call((prefix orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) {
            return;
        }
        const route: ?*Route = Inheritance.upcast(?*Route, Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
        const angle: f64 = ((route orelse { Inheritance.raiseNull(); return; }).heading - directionOffset);
        const direction: i32 = Inheritance.callStatic(Math, "floorMod", .{ Inheritance.number(i32, Inheritance.rounded(i64, ((angle * @as(f64, @floatFromInt(directions))) / @as(f64, 360.0)))), directions });
        const animation: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "getAnimation", .{ String.plus(prefix, direction) })) orelse return));
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "setAnimation", .{ animation })) orelse return)) {
            _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).resetAnimation()) orelse return);
        }
    }
    

    pub fn clear(self: *Self) void {
        JavaRc.store(&self.provider, Inheritance.upcast(@TypeOf(self.provider), GDPathMotion.GRID));
        JavaRc.store(&self.navigationCells, String.literal(""));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.obstacles_Field) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.speedLimits) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.grids) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    

    pub fn beginFrame(self: *Self) void {
        _ = Inheritance.call((JavaRc.rd(self.obstacles_Field) orelse { Inheritance.raiseNull(); return; }), "clear", .{  });
    }
    

    pub fn obstacles(self: *Self, objects: ?*BasicArrayList, blocked: bool, cost_: f64) void {
        _ = jcall_N74526: { const jcall_N74526_jo = JavaRc.rd(self.obstacles_Field); const jcall_N74526_ja = .{ (Inheritance.jx(Obstacle.create2(objects, (if (blocked) @as(f64, @floatFromInt(-1)) else Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), cost_)))) orelse return) }; break :jcall_N74526 Inheritance.call((jcall_N74526_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N74526_ja); };
    }
    

    // throws Exception
    pub fn destination(self: *Self, layer: ?*GDGameLayer, x: i32, y: i32) void {
        const previous: ?*Route = Inheritance.upcast(?*Route, Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
        if (((!Object.isNull(previous) and ((previous orelse { Inheritance.raiseNull(); return; }).targetX == x)) and ((previous orelse { Inheritance.raiseNull(); return; }).targetY == y))) {
            (previous orelse { Inheritance.raiseNull(); return; }).failedRefresh = false;
            return;
        }
        const route: ?*Route = (Inheritance.jx(Route.create3(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), x, y)) orelse return);
        if (((!Object.isNull(previous) and (Inheritance.rounded(i64, (previous orelse { Inheritance.raiseNull(); return; }).x) == @as(i64, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).X()) orelse return)))) and (Inheritance.rounded(i64, (previous orelse { Inheritance.raiseNull(); return; }).y) == @as(i64, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Y()) orelse return))))) {
            (route orelse { Inheritance.raiseNull(); return; }).x = (previous orelse { Inheritance.raiseNull(); return; }).x;
            (route orelse { Inheritance.raiseNull(); return; }).y = (previous orelse { Inheritance.raiseNull(); return; }).y;
            (route orelse { Inheritance.raiseNull(); return; }).speed_Field = (previous orelse { Inheritance.raiseNull(); return; }).speed_Field;
            (route orelse { Inheritance.raiseNull(); return; }).angle = (previous orelse { Inheritance.raiseNull(); return; }).angle;
            (route orelse { Inheritance.raiseNull(); return; }).heading = (previous orelse { Inheritance.raiseNull(); return; }).heading;
        }
        _ = Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, route })) orelse return));
        const grid: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.grids) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return));
        if (!Object.isNull(grid)) {
            _ = (Inheritance.jx(self.plan(route, layer, (Inheritance.at(grid, 0) orelse return).*, (Inheritance.at(grid, 1) orelse return).*, ((Inheritance.at(grid, 2) orelse return).* != @as(i32, 0)), (Inheritance.at(grid, 3) orelse return).*, (Inheritance.at(grid, 4) orelse return).*, (Inheritance.at(grid, 5) orelse return).*)) orelse return);
            if ((((((Inheritance.jx(Inheritance.call((JavaRc.rd((route orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) and !Object.isNull(previous)) and ((previous orelse { Inheritance.raiseNull(); return; }).next < (Inheritance.jx(Inheritance.call((JavaRc.rd((previous orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) and (Inheritance.rounded(i64, (previous orelse { Inheritance.raiseNull(); return; }).x) == @as(i64, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).X()) orelse return)))) and (Inheritance.rounded(i64, (previous orelse { Inheritance.raiseNull(); return; }).y) == @as(i64, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Y()) orelse return))))) {
                (previous orelse { Inheritance.raiseNull(); return; }).failedRefresh = true;
                _ = Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, previous })) orelse return));
            }
        }
    }
    

    // throws Exception
    pub fn cellCost(self: *Self, costs: []f64, index: i32, x: i32, y: i32, borderX: i32, borderY: i32) f64 {
        const JReturn_28 = f64;
        if (((Inheritance.at(costs, index) orelse return Inheritance.none(JReturn_28)).* == @as(f64, @floatFromInt(@as(i32, 0))))) {
            _ = value_N76541: { const value_N76541_ja = costs; const value_N76541_ji = index; const value_N76541_jv = (Inheritance.jx(Inheritance.call(self, "cost", .{ x, y, borderX, borderY })) orelse return Inheritance.none(JReturn_28)); (Inheritance.at(value_N76541_ja, value_N76541_ji) orelse return Inheritance.none(JReturn_28)).* = value_N76541_jv; break :value_N76541 {}; };
        }
        return (Inheritance.at(costs, index) orelse return Inheritance.none(JReturn_28)).*;
    }
    

    // throws Exception
    pub fn cost(self: *Self, x: i32, y: i32, borderX: i32, borderY: i32) f64 {
        const JReturn_29 = f64;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.navigationCells) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_29))) {
            const col: i32 = Inheritance.callStatic(Math, "floorDiv", .{ (x -% self.originX), self.cellWidth });
            const row: i32 = Inheritance.callStatic(Math, "floorDiv", .{ (y -% self.originY), self.cellHeight });
            if (((((col < @as(i32, 0)) or (row < @as(i32, 0))) or (col >= self.columns)) or (row >= self.rows))) {
                return @as(f64, @floatFromInt(-1));
            }
            return @as(f64, @floatFromInt((if ((@as(i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.navigationCells) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "charAt", .{ ((row *% self.columns) +% col) })) orelse return Inheritance.none(JReturn_29))) == @as(i32, @as(u16, '1')))) -1 else 1)));
        }
        var rate: f64 = @as(f64, @floatFromInt(@as(i32, 1)));
        for ((Inheritance.jx(Inheritance.forEachItems(?*Obstacle, JavaRc.rd(self.obstacles_Field))) orelse return Inheritance.none(JReturn_29))) |set| {
            const jrcl_N77408 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77408);
            _ = JavaRc.rd(set);
            {
                var i: i32 = 0;
                while ((i < (Inheritance.jx((JavaRc.rd((set orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).objects) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).size()) orelse return Inheritance.none(JReturn_29)))) : (i +%= 1) {
                const jrcl_N77418 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77418);
                const obstacle: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((JavaRc.rd((set orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).objects) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).get(i)) orelse return Inheritance.none(JReturn_29)))) orelse return Inheritance.none(JReturn_29)));
                if ((Inheritance.jx((obstacle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).isDestroyed()) orelse return Inheritance.none(JReturn_29))) {
                    continue;
                }
                const obj: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((obstacle orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "gdObject").*));
                if (((((x >= ((Inheritance.jx((obj orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).X()) orelse return Inheritance.none(JReturn_29)) -% borderX)) and (x < (((Inheritance.jx((obj orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).X()) orelse return Inheritance.none(JReturn_29)) +% Inheritance.fieldPointer((obj orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "width").*) +% borderX))) and (y >= ((Inheritance.jx((obj orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).Y()) orelse return Inheritance.none(JReturn_29)) -% borderY))) and (y < (((Inheritance.jx((obj orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).Y()) orelse return Inheritance.none(JReturn_29)) +% Inheritance.fieldPointer((obj orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "height").*) +% borderY)))) {
                    if (((set orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).cost_Field < @as(f64, @floatFromInt(@as(i32, 0))))) {
                        return @as(f64, @floatFromInt(-1));
                    }
                    rate = Inheritance.larger(f64, rate, (set orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }).cost_Field);
                }
                }
            }
        }
        return rate;
    }
    

    // throws Exception
    pub fn plan(self: *Self, route: ?*Route, layer: ?*GDGameLayer, width: i32, height: i32, diagonal: bool, border: i32, offsetX: i32, offsetY: i32) void {
        (route orelse { Inheritance.raiseNull(); return; }).pending = false;
        const obj: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
        if (!Object.same(JavaRc.rd(self.provider), JavaRc.rd(GDPathMotion.GRID))) {
            _ = (Inheritance.jx(self.findRoute((Inheritance.jx((obj orelse { Inheritance.raiseNull(); return; }).X()) orelse return), (Inheritance.jx((obj orelse { Inheritance.raiseNull(); return; }).Y()) orelse return), (route orelse { Inheritance.raiseNull(); return; }).targetX, (route orelse { Inheritance.raiseNull(); return; }).targetY, JavaRc.rd((route orelse { Inheritance.raiseNull(); return; }).points))) orelse return);
            return;
        }
        const halfWidth: i32 = (if (((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).hasPathOrigin()) orelse return) or !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.navigationCells) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) @as(i32, 0) else @divTrunc(Inheritance.fieldPointer((obj orelse { Inheritance.raiseNull(); return; }), "width").*, @as(i32, 2)));
        const halfHeight: i32 = (if (((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).hasPathOrigin()) orelse return) or !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.navigationCells) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) @as(i32, 0) else @divTrunc(Inheritance.fieldPointer((obj orelse { Inheritance.raiseNull(); return; }), "height").*, @as(i32, 2)));
        const borderX: i32 = (halfWidth +% border);
        const borderY: i32 = (halfHeight +% border);
        const sx: i32 = Inheritance.callStatic(Math, "floorDiv", .{ (((Inheritance.jx((obj orelse { Inheritance.raiseNull(); return; }).X()) orelse return) +% halfWidth) -% offsetX), width });
        const sy: i32 = Inheritance.callStatic(Math, "floorDiv", .{ (((Inheritance.jx((obj orelse { Inheritance.raiseNull(); return; }).Y()) orelse return) +% halfHeight) -% offsetY), height });
        const tx: i32 = Inheritance.callStatic(Math, "floorDiv", .{ (((route orelse { Inheritance.raiseNull(); return; }).targetX +% halfWidth) -% offsetX), width });
        const ty: i32 = Inheritance.callStatic(Math, "floorDiv", .{ (((route orelse { Inheritance.raiseNull(); return; }).targetY +% halfHeight) -% offsetY), height });
        if (((((sx != tx) or (sy != ty))) and ((Inheritance.jx(Inheritance.call(self, "cost", .{ ((offsetX +% (tx *% width)) +% @divTrunc(width, @as(i32, 2))), ((offsetY +% (ty *% height)) +% @divTrunc(height, @as(i32, 2))), borderX, borderY })) orelse return) < @as(f64, @floatFromInt(@as(i32, 0)))))) {
            return;
        }
        const left: i32 = (Inheritance.smaller(i32, sx, tx) -% @as(i32, 32));
        const top: i32 = (Inheritance.smaller(i32, sy, ty) -% @as(i32, 32));
        const cols: i32 = (Inheritance.abs((tx -% sx)) +% @as(i32, 65));
        const rows: i32 = (Inheritance.abs((ty -% sy)) +% @as(i32, 65));
        if ((((cols < @as(i32, 1)) or (rows < @as(i32, 1))) or ((@as(i64, cols) *% @as(i64, rows)) > @as(i64, 1000000)))) {
            return;
        }
        const size: i32 = (cols *% rows);
        const start: i32 = (((((sy -% top)) *% cols) +% sx) -% left);
        const end: i32 = (((((ty -% top)) *% cols) +% tx) -% left);
        const distances: []f64 = array_N80684: { const array_N80684_array = Inheritance.allocateArray(f64, (Inheritance.arraySize(size) orelse return)) catch unreachable; @memset(array_N80684_array, 0.0); break :array_N80684 array_N80684_array; }; defer Inheritance.freeArray(distances);
        const costs: []f64 = array_N80751: { const array_N80751_array = Inheritance.allocateArray(f64, (Inheritance.arraySize(size) orelse return)) catch unreachable; @memset(array_N80751_array, 0.0); break :array_N80751 array_N80751_array; }; defer Inheritance.freeArray(costs);
        const parent: []i32 = array_N80818: { const array_N80818_array = Inheritance.allocateArray(i32, (Inheritance.arraySize(size) orelse return)) catch unreachable; @memset(array_N80818_array, 0); break :array_N80818 array_N80818_array; }; defer Inheritance.freeArray(parent);
        const visited: []bool = array_N80885: { const array_N80885_array = Inheritance.allocateArray(bool, (Inheritance.arraySize(size) orelse return)) catch unreachable; @memset(array_N80885_array, false); break :array_N80885 array_N80885_array; }; defer Inheritance.freeArray(visited);
        const queue: ?*PriorityQueue = (Inheritance.jx(PriorityQueue.create()) orelse return);
        _ = (Inheritance.jx(jcall_N80998: { const jcall_N80998_jo = queue; const jcall_N80998_ja = .{ (Inheritance.jx(Node.create2(start, @as(f64, @floatFromInt(@as(i32, 0))))) orelse return) }; break :jcall_N80998 Inheritance.call((jcall_N80998_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N80998_ja); }) orelse return);
        while (!(Inheritance.jx(Inheritance.call((queue orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            const jrcl_N81062 = JavaRc.enter(); defer JavaRc.leave(jrcl_N81062);
            const id: i32 = (Inheritance.cast(?*Node, (Inheritance.jx(Inheritance.call((queue orelse { Inheritance.raiseNull(); return; }), "remove", .{  })) orelse return)) orelse { Inheritance.raiseNull(); return; }).id;
            if ((Inheritance.at(visited, id) orelse return).*) {
                continue;
            }
            (Inheritance.at(visited, id) orelse return).* = true;
            if ((id == end)) {
                break;
            }
            const x: i32 = (Inheritance.remainder(i32, id, cols) orelse return);
            const y: i32 = (Inheritance.quotient(i32, id, cols) orelse return);
            {
                var dy: i32 = -1;
                while ((dy <= @as(i32, 1))) : (dy +%= 1) {
                const jrcl_N81385 = JavaRc.enter(); defer JavaRc.leave(jrcl_N81385);
                {
                    var dx: i32 = -1;
                    while ((dx <= @as(i32, 1))) : (dx +%= 1) {
                    const jrcl_N81394 = JavaRc.enter(); defer JavaRc.leave(jrcl_N81394);
                    if (((((((!diagonal and ((dx *% dy) != @as(i32, 0)))) or ((x +% dx) < @as(i32, 0))) or ((x +% dx) >= cols)) or ((y +% dy) < @as(i32, 0))) or ((y +% dy) >= rows))) {
                        continue;
                    }
                    const next: i32 = ((id +% dx) +% (dy *% cols));
                    if ((Inheritance.at(visited, next) orelse return).*) {
                        continue;
                    }
                    const px: i32 = ((offsetX +% ((((x +% dx) +% left)) *% width)) +% @divTrunc(width, @as(i32, 2)));
                    const py: i32 = ((offsetY +% ((((y +% dy) +% top)) *% height)) +% @divTrunc(height, @as(i32, 2)));
                    const cost_: f64 = (Inheritance.jx(self.cellCost(costs, next, px, py, borderX, borderY)) orelse return);
                    if (((cost_ < @as(f64, @floatFromInt(@as(i32, 0)))) or ((((dx *% dy) != @as(i32, 0)) and ((((Inheritance.jx(self.cellCost(costs, (next -% dx), (px -% (dx *% width)), py, borderX, borderY)) orelse return) < @as(f64, @floatFromInt(@as(i32, 0)))) or ((Inheritance.jx(self.cellCost(costs, (next -% (dy *% cols)), px, (py -% (dy *% height)), borderX, borderY)) orelse return) < @as(f64, @floatFromInt(@as(i32, 0)))))))))) {
                        continue;
                    }
                    const d: f64 = ((Inheritance.at(distances, id) orelse return).* + (Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt((dx *% width))), @as(f64, @floatFromInt((dy *% height))) }) * cost_));
                    if ((((Inheritance.at(distances, next) orelse return).* != @as(f64, @floatFromInt(@as(i32, 0)))) and ((Inheritance.at(distances, next) orelse return).* <= d))) {
                        continue;
                    }
                    (Inheritance.at(distances, next) orelse return).* = d;
                    (Inheritance.at(parent, next) orelse return).* = id;
                    _ = (Inheritance.jx(jcall_N83023: { const jcall_N83023_jo = queue; const jcall_N83023_ja = .{ (Inheritance.jx(Node.create2(next, (d + Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt((((((tx -% x) -% dx) -% left)) *% width))), @as(f64, @floatFromInt((((((ty -% y) -% dy) -% top)) *% height))) })))) orelse return) }; break :jcall_N83023 Inheritance.call((jcall_N83023_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N83023_ja); }) orelse return);
                    }
                }
                }
            }
        }
        if (!(Inheritance.at(visited, end) orelse return).*) {
            return;
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((route orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.arrayDupe(i32, &[_]i32{ (route orelse { Inheritance.raiseNull(); return; }).targetX, (route orelse { Inheritance.raiseNull(); return; }).targetY }) })) orelse return);
        if ((end != start)) {
            {
                var v: i32 = (Inheritance.at(parent, end) orelse return).*;
                while ((v != start)) : (v = (Inheritance.at(parent, v) orelse return).*) {
                const jrcl_N83679 = JavaRc.enter(); defer JavaRc.leave(jrcl_N83679);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((route orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.arrayDupe(i32, &[_]i32{ (((offsetX +% ((((Inheritance.remainder(i32, v, cols) orelse return) +% left)) *% width)) +% @divTrunc(width, @as(i32, 2))) -% halfWidth), (((offsetY +% ((((Inheritance.quotient(i32, v, cols) orelse return) +% top)) *% height)) +% @divTrunc(height, @as(i32, 2))) -% halfHeight) }) })) orelse return);
                }
            }
        }
        _ = Inheritance.callStatic(Collections, "reverse", .{ JavaRc.rd((route orelse { Inheritance.raiseNull(); return; }).points) });
    }
    

    // throws Exception
    pub fn findRoute(self: *Self, x: i32, y: i32, tx: i32, ty: i32, points: ?*ArrayList) void {
        if ((!(Inheritance.jx(self.traversable(x, y)) orelse return) or !(Inheritance.jx(self.traversable(tx, ty)) orelse return))) {
            return;
        }
        const path: []f32 = (Inheritance.jx(jcall_N84550: { const jcall_N84550_jo = JavaRc.rd(self.provider); const jcall_N84550_ja = .{ (@as(f32, @floatFromInt(Inheritance.callStatic(Math, "floorDiv", .{ (x -% self.originX), self.cellWidth }))) + @as(f32, 0.5)), (@as(f32, @floatFromInt(Inheritance.callStatic(Math, "floorDiv", .{ (y -% self.originY), self.cellHeight }))) + @as(f32, 0.5)), (@as(f32, @floatFromInt(Inheritance.callStatic(Math, "floorDiv", .{ (tx -% self.originX), self.cellWidth }))) + @as(f32, 0.5)), (@as(f32, @floatFromInt(Inheritance.callStatic(Math, "floorDiv", .{ (ty -% self.originY), self.cellHeight }))) + @as(f32, 0.5)) }; break :jcall_N84550 Inheritance.call((jcall_N84550_jo orelse { Inheritance.raiseNull(); return; }), "findPath", jcall_N84550_ja); }) orelse return);
        if (((Inheritance.arrayLength(path) orelse return) == @as(i32, 0))) {
            return;
        }
        {
            var i: i32 = 3;
            while ((i < ((Inheritance.arrayLength(path) orelse return) -% @as(i32, 3)))) : (i = (i +% @as(i32, 3))) {
            const jrcl_N84986 = JavaRc.enter(); defer JavaRc.leave(jrcl_N84986);
            _ = (Inheritance.jx(jcall_N84998: { const jcall_N84998_jo = points; const jcall_N84998_ja = .{ Inheritance.arrayDupe(i32, &[_]i32{ (self.originX +% Inheritance.rounded(i32, ((Inheritance.at(path, i) orelse return).* * @as(f32, @floatFromInt(self.cellWidth))))), (self.originY +% Inheritance.rounded(i32, ((Inheritance.at(path, (i +% @as(i32, 1))) orelse return).* * @as(f32, @floatFromInt(self.cellHeight))))) }) }; break :jcall_N84998 Inheritance.call((jcall_N84998_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N84998_ja); }) orelse return);
            }
        }
        _ = Inheritance.call((points orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.arrayDupe(i32, &[_]i32{ tx, ty }) });
    }
    

    // throws Exception
    pub fn step(self: *Self, layer: ?*GDGameLayer, milliseconds: i64, cellWidth: i32, cellHeight: i32, diagonal: bool, speed_: f64, acceleration: f64, rotate: bool, rotationSpeed: f64, offset: f64, border: i32, offsetX: i32, offsetY: i32) void {
        const route: ?*Route = Inheritance.upcast(?*Route, Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.grids) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            _ = Inheritance.cast([]i32, (Inheritance.jx(jcall_N85729: { const jcall_N85729_jo = JavaRc.rd(self.grids); const jcall_N85729_ja = .{ layer, Inheritance.arrayDupe(i32, &[_]i32{ Inheritance.larger(i32, @as(i32, 1), cellWidth), Inheritance.larger(i32, @as(i32, 1), cellHeight), (if (diagonal) @as(i32, 1) else @as(i32, 0)), border, offsetX, offsetY }) }; break :jcall_N85729 Inheritance.call((jcall_N85729_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N85729_ja); }) orelse return));
        }
        if ((Object.isNull(route) or (milliseconds <= @as(i64, 0)))) {
            return;
        }
        const obj: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
        if ((route orelse { Inheritance.raiseNull(); return; }).pending) {
            _ = (Inheritance.jx(self.plan(route, layer, Inheritance.larger(i32, @as(i32, 1), cellWidth), Inheritance.larger(i32, @as(i32, 1), cellHeight), diagonal, border, offsetX, offsetY)) orelse return);
        }
        const seconds: f64 = (@as(f64, @floatFromInt(milliseconds)) * @as(f64, 0.001));
        const limitSpeed: f64 = (Inheritance.unboxed(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.speedLimits) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ layer, Inheritance.box(@as(f64, speed_)) })) orelse return)) orelse return);
        _ = value_N86405: { const value_N86405_jo = route; const value_N86405_jv = (if ((acceleration > @as(f64, @floatFromInt(@as(i32, 0))))) Inheritance.smaller(f64, limitSpeed, ((route orelse { Inheritance.raiseNull(); return; }).speed_Field + (acceleration * seconds))) else limitSpeed); Inheritance.fieldPointer((value_N86405_jo orelse { Inheritance.raiseNull(); return; }), "speed").* = value_N86405_jv; break :value_N86405 {}; };
        var remaining: f64 = ((route orelse { Inheritance.raiseNull(); return; }).speed_Field * seconds);
        while ((((route orelse { Inheritance.raiseNull(); return; }).next < (Inheritance.jx(Inheritance.call((JavaRc.rd((route orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return)) and (remaining > @as(f64, @floatFromInt(@as(i32, 0)))))) {
            const jrcl_N86626 = JavaRc.enter(); defer JavaRc.leave(jrcl_N86626);
            const point: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd((route orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "get", .{ (route orelse { Inheritance.raiseNull(); return; }).next })) orelse return));
            const dx: f64 = (@as(f64, @floatFromInt((Inheritance.at(point, 0) orelse return).*)) - (route orelse { Inheritance.raiseNull(); return; }).x);
            const dy: f64 = (@as(f64, @floatFromInt((Inheritance.at(point, 1) orelse return).*)) - (route orelse { Inheritance.raiseNull(); return; }).y);
            const distance: f64 = Inheritance.callStatic(Math, "hypot", .{ dx, dy });
            if ((distance > @as(f64, @floatFromInt(@as(i32, 0))))) {
                _ = value_N87009: { const value_N87009_jo = route; const value_N87009_jv = std.math.radiansToDegrees(std.math.atan2(dy, dx)); Inheritance.fieldPointer((value_N87009_jo orelse { Inheritance.raiseNull(); return; }), "heading").* = value_N87009_jv; break :value_N87009 {}; };
            }
            if ((rotate and (distance > @as(f64, @floatFromInt(@as(i32, 0)))))) {
                const turn: f64 = Inheritance.callStatic(Math, "IEEEremainder", .{ (((route orelse { Inheritance.raiseNull(); return; }).heading + offset) - (route orelse { Inheritance.raiseNull(); return; }).angle), @as(f64, @floatFromInt(@as(i32, 360))) });
                const limit_: f64 = (rotationSpeed * seconds);
                (route orelse { Inheritance.raiseNull(); return; }).angle = ((route orelse { Inheritance.raiseNull(); return; }).angle + Inheritance.larger(f64, (-limit_), Inheritance.smaller(f64, turn, limit_)));
                _ = (Inheritance.jx(jcall_N87466: { const jcall_N87466_jo = obj; const jcall_N87466_ja = .{ Inheritance.number(i16, Inheritance.rounded(i64, (route orelse { Inheritance.raiseNull(); return; }).angle)), layer }; break :jcall_N87466 (jcall_N87466_jo orelse { Inheritance.raiseNull(); return; }).setAngle2(jcall_N87466_ja[0], jcall_N87466_ja[1]); }) orelse return);
            }
            if ((distance <= remaining)) {
                (route orelse { Inheritance.raiseNull(); return; }).x = @as(f64, @floatFromInt((Inheritance.at(point, 0) orelse return).*));
                (route orelse { Inheritance.raiseNull(); return; }).y = @as(f64, @floatFromInt((Inheritance.at(point, 1) orelse return).*));
                remaining = (remaining - distance);
                (route orelse { Inheritance.raiseNull(); return; }).next +%= 1;
            } else {
                (route orelse { Inheritance.raiseNull(); return; }).x = ((route orelse { Inheritance.raiseNull(); return; }).x + ((dx * remaining) / distance));
                (route orelse { Inheritance.raiseNull(); return; }).y = ((route orelse { Inheritance.raiseNull(); return; }).y + ((dy * remaining) / distance));
                break;
            }
        }
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd((route orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            _ = (Inheritance.jx(jcall_N88086: { const jcall_N88086_jo = obj; const jcall_N88086_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, (route orelse { Inheritance.raiseNull(); return; }).x)) }; break :jcall_N88086 Inheritance.call((jcall_N88086_jo orelse { Inheritance.raiseNull(); return; }), "setX", jcall_N88086_ja); }) orelse return);
            _ = (Inheritance.jx(jcall_N88171: { const jcall_N88171_jo = obj; const jcall_N88171_ja = .{ Inheritance.number(i32, Inheritance.rounded(i64, (route orelse { Inheritance.raiseNull(); return; }).y)) }; break :jcall_N88171 Inheritance.call((jcall_N88171_jo orelse { Inheritance.raiseNull(); return; }), "setY", jcall_N88171_ja); }) orelse return);
            _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).updatePosition()) orelse return);
        }
        if (((route orelse { Inheritance.raiseNull(); return; }).next >= (Inheritance.jx(Inheritance.call((JavaRc.rd((route orelse { Inheritance.raiseNull(); return; }).points) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) {
            _ = Inheritance.cast(?*Route, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.routes) orelse { Inheritance.raiseNull(); return; }), "remove", .{ layer })) orelse return));
        }
    }
    // Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
    // Java interface: an implementation is a pointer and a table of functions
    pub const Navigation = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Navigation";
        pointer: *anyopaque,
        object: Object,
        toStringFn: *const fn (pointer: *anyopaque) ?*String,
        findPathFn: *const fn (interface_pointer: *anyopaque, startX: f32, startY: f32, endX: f32, endY: f32) []f32,

        pub fn findPath(self: *Self1, startX: f32, startY: f32, endX: f32, endY: f32) []f32 {
            return self.findPathFn(self.pointer, startX, startY, endX, endY);
        }

        pub fn toString(self: *Self1) ?*String {
            return self.toStringFn(self.pointer);
        }

        // The interface value of an object with the methods. Like a Java class a method can be declared by the object or a superclass.
        pub fn of(object: anytype) ?*Self1 {
            const ImplementationType = @TypeOf(object);
            if (comptime Inheritance.extendsInterface(ImplementationType, Self1)) return Inheritance.interfaceBaseOf(Self1, object);
            const Methods = struct {
                fn toString(pointer: *anyopaque) ?*String {
                    const implementation: ImplementationType = @ptrCast(@alignCast(pointer));
                    return String.valueOf(implementation);
                }
                fn findPath(interface_pointer: *anyopaque, startX: f32, startY: f32, endX: f32, endY: f32) []f32 {
                    const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                    return Inheritance.call(implementation, "findPath", .{ startX, startY, endX, endY });
                }
            };
            const this = JavaRc.interfaceBlock(Self1, ImplementationType, Inheritance.thisObject(object).?, .{ .pointer = object, .object = Inheritance.thisObject(object).?, .toStringFn = Methods.toString, .findPathFn = Methods.findPath });
            return this;
        }
    };
    // Java interface: an implementation is a pointer and a table of functions
    pub const NavigationFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.NavigationFactory";
        pointer: *anyopaque,
        object: Object,
        toStringFn: *const fn (pointer: *anyopaque) ?*String,
        bakeFn: *const fn (interface_pointer: *anyopaque, cells: ?*String, columns: i32, rows: i32) ?*Navigation,

        pub fn bake(self: *Self1, cells: ?*String, columns: i32, rows: i32) ?*Navigation {
            return self.bakeFn(self.pointer, cells, columns, rows);
        }

        pub fn toString(self: *Self1) ?*String {
            return self.toStringFn(self.pointer);
        }

        // The interface value of an object with the methods. Like a Java class a method can be declared by the object or a superclass.
        pub fn of(object: anytype) ?*Self1 {
            const ImplementationType = @TypeOf(object);
            if (comptime Inheritance.extendsInterface(ImplementationType, Self1)) return Inheritance.interfaceBaseOf(Self1, object);
            const Methods = struct {
                fn toString(pointer: *anyopaque) ?*String {
                    const implementation: ImplementationType = @ptrCast(@alignCast(pointer));
                    return String.valueOf(implementation);
                }
                fn bake(interface_pointer: *anyopaque, cells: ?*String, columns: i32, rows: i32) ?*Navigation {
                    const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                    return Inheritance.upcast(?*Navigation, Inheritance.call(implementation, "bake", .{ cells, columns, rows }));
                }
            };
            const this = JavaRc.interfaceBlock(Self1, ImplementationType, Inheritance.thisObject(object).?, .{ .pointer = object, .object = Inheritance.thisObject(object).?, .toStringFn = Methods.toString, .bakeFn = Methods.bake });
            return this;
        }
    };
    // No mesh provider: the cells are searched here. 
    pub const GridNavigation = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GridNavigation";
        pub const java_virtual = true;
        pub const java_interfaces = .{ Navigation };
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    // Implements Navigation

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
    }
        

        pub fn findPath(self: *Self1, startX: f32, startY: f32, endX: f32, endY: f32) []f32 {
            _ = startX;
            _ = startY;
            _ = endX;
            _ = endY;
            _ = &self;
            return array_N66042: { const array_N66042_array = Inheritance.allocateArray(f32, @intCast(0)) catch unreachable; @memset(array_N66042_array, 0.0); break :array_N66042 array_N66042_array; };
        }
    };
    pub const GridNavigationFactory = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GridNavigationFactory";
        pub const java_virtual = true;
        pub const java_interfaces = .{ NavigationFactory };
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    // Implements NavigationFactory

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
    }
        

        pub fn bake(self: *Self1, cells: ?*String, columns: i32, rows: i32) ?*Navigation {
            _ = cells;
            _ = columns;
            _ = rows;
            _ = &self;
            return Inheritance.upcast(?*Navigation, Inheritance.upcast(?*Navigation, JavaRc.rd(Inheritance.Declaring(GDPathMotion, "GRID").GRID)));
        }
    };
    pub const Obstacle = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Obstacle";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        objects: ?*BasicArrayList = null,
        cost_Field: f64 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
    }
        

        pub fn create2(objects: ?*BasicArrayList, cost_: f64) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit2(objects, cost_);
            return this;
        }

        pub fn jinit2(this: *Self1, objects: ?*BasicArrayList, cost_: f64) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.objects, objects);
            this.cost_Field = cost_;
        }
    };
    pub const Node = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Node";
        pub const java_virtual = true;
        pub const java_interfaces = .{ Comparable };
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        id: i32 = 0,
        score: f64 = 0.0,
    // Implements Comparable

    fn initFields(this: *Self1) void {
        _ = this;
            
            
    }
        

        pub fn create2(id: i32, score: f64) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit2(id, score);
            return this;
        }

        pub fn jinit2(this: *Self1, id: i32, score: f64) void {
            _ = &this;
            this.initFields();
            this.id = id;
            this.score = score;
        }
        

        pub fn compareTo(self: *Self1, other: ?*Node) i32 {
            const JReturn_8 = i32;
            return Inheritance.callStatic(Double, "compare", .{ self.score, (other orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).score });
        }
    };
    pub const Route = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Route";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        points: ?*ArrayList = null,
        x: f64 = 0.0,
        y: f64 = 0.0,
        speed_Field: f64 = 0.0,
        angle: f64 = 0.0,
        heading: f64 = 0.0,
        targetX: i32 = 0,
        targetY: i32 = 0,
        next: i32 = 0,
        pending: bool = false,
        failedRefresh: bool = false,

    fn initFields(this: *Self1) void {
            JavaRc.store(&this.points, (Inheritance.jx(ArrayList.create()) orelse return));
            
            
            
            
            
            
            
            
            this.pending = true;
            
    }
        

        pub fn create3(anyType: ?*GDObject, x: i32, y: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit3(anyType, x, y);
            return this;
        }

        pub fn jinit3(this: *Self1, anyType: ?*GDObject, x: i32, y: i32) void {
            _ = &this;
            this.initFields(); if (Inheritance.thrown()) return;
            this.x = @as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).X()) orelse return)));
            this.y = @as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Y()) orelse return)));
            this.angle = @as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)));
            this.targetX = x;
            this.targetY = y;
        }
    };
};

