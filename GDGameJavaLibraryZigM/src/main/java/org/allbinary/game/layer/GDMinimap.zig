// Generated Code Do Not Modify
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const Arrays = @import("java/util/Arrays.zig").Arrays;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDRichText = @import("org/allbinary/game/layer/GDRichText.zig").GDRichText;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Projects live layer positions into a fixed map or a player-relative radar. 
pub const GDMinimap = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDMinimap";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    dots: ?*ArrayList = null,
    pixels: []i32 = &.{},
    used: i32 = 0,
    count: i32 = 0,
    width: i32 = 0,
    height: i32 = 0,
    shiftX: i32 = 0,
    shiftY: i32 = 0,
    follow: bool = false,
    round: bool = false,
    rotate: bool = false,
    sweep: f64 = 0.0,
    speed: f64 = 0.0,
    focusX: f64 = 0.0,
    focusY: f64 = 0.0,
    angle: f64 = 0.0,
    radiusX: f64 = 0.0,
    radiusY: f64 = 0.0,
    scaleX: f64 = 0.0,
    scaleY: f64 = 0.0,
    pub var NONE: ?*GDMinimap = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NONE, (Inheritance.jx(GDMinimap.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDMinimap");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDMinimap");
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
        JavaRc.store(&this.dots, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.pixels, array_N65809: { const array_N65809_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N65809_array, 0); break :array_N65809 array_N65809_array; });
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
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
    

    pub fn begin(self: *Self, map: ?*GDGameLayer, follow: bool, round: bool, rotate: bool, padding: f64, range: f64, speed: f64, left: f64, top: f64, areaWidth: f64, areaHeight: f64, shiftX: i32, shiftY: i32, elapsed: i64) void {
        self.used = 0;
        self.width = (Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).width;
        self.height = (Inheritance.fieldPointer((map orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).height;
        self.shiftX = shiftX;
        self.shiftY = shiftY;
        self.follow = follow;
        self.round = round;
        self.rotate = rotate;
        self.speed = speed;
        self.sweep = Inheritance.floatRemainder(f64, ((self.sweep + ((@as(f64, @floatFromInt(elapsed)) * speed) * @as(f64, 0.001)))), @as(f64, @floatFromInt(@as(i32, 360))));
        self.focusX = (left + (areaWidth / @as(f64, @floatFromInt(@as(i32, 2)))));
        self.focusY = (top + (areaHeight / @as(f64, @floatFromInt(@as(i32, 2)))));
        self.angle = @as(f64, @floatFromInt(@as(i32, 0)));
        self.radiusX = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), ((@as(f64, @floatFromInt(self.width)) / @as(f64, 2.0)) - padding));
        self.radiusY = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), ((@as(f64, @floatFromInt(self.height)) / @as(f64, 2.0)) - padding));
        self.scaleX = (self.radiusX / Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), (if (follow) range else (areaWidth / @as(f64, @floatFromInt(@as(i32, 2)))))));
        self.scaleY = (self.radiusY / Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), (if (follow) range else (areaHeight / @as(f64, @floatFromInt(@as(i32, 2)))))));
    }
    

    pub fn focus(self: *Self, candidates: ?*BasicArrayList) void {
        if ((!self.follow or ((Inheritance.jx((candidates orelse { Inheritance.raiseNull(); return; }).size()) orelse return) == @as(i32, 0)))) {
            return;
        }
        const target: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((candidates orelse { Inheritance.raiseNull(); return; }).get(0)) orelse return))) orelse return));
        self.focusX = @as(f64, @floatFromInt((((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return) +% self.shiftX) -% Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "viewOriginX").*)));
        self.focusY = @as(f64, @floatFromInt((((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return) +% self.shiftY) -% Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "viewOriginY").*)));
        if (self.rotate) {
            self.angle = @as(f64, @floatFromInt((-%@as(i32, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)))));
        }
    }
    

    // throws Exception
    pub fn mark(self: *Self, layers: ?*BasicArrayList, color: ?*String, shape: ?*String, size: f64, edge: bool, rotateMarker: bool) void {
        const rgb: i32 = (Inheritance.jx(GDRichText.rgb(color)) orelse return);
        const cos: f64 = @cos(std.math.degreesToRadians(self.angle));
        const sin: f64 = @sin(std.math.degreesToRadians(self.angle));
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N68545 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68545);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if ((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return)) {
                continue;
            }
            const dx: f64 = (@as(f64, @floatFromInt((((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return) +% self.shiftX) -% Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "viewOriginX").*))) - self.focusX);
            const dy: f64 = (@as(f64, @floatFromInt((((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return) +% self.shiftY) -% Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "viewOriginY").*))) - self.focusY);
            var x: f64 = ((((dx * cos) - (dy * sin))) * self.scaleX);
            var y: f64 = ((((dy * cos) + (dx * sin))) * self.scaleY);
            const distance: f64 = (if (self.round) Inheritance.callStatic(Math, "hypot", .{ (x / self.radiusX), (y / self.radiusY) }) else Inheritance.larger(f64, Inheritance.abs((x / self.radiusX)), Inheritance.abs((y / self.radiusY))));
            if ((distance > @as(f64, @floatFromInt(@as(i32, 1))))) {
                if (!edge) {
                    continue;
                }
                x = (x / distance);
                y = (y / distance);
            }
            if ((self.used == (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dots) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dots) orelse { Inheritance.raiseNull(); return; }), "add", .{ array_N69691: { const array_N69691_array = Inheritance.allocateArray(i32, @intCast(6)) catch unreachable; @memset(array_N69691_array, 0); break :array_N69691 array_N69691_array; } })) orelse return);
            }
            const dot: []i32 = Inheritance.cast([]i32, (Inheritance.jx(jcall_N69740: { const jcall_N69740_jo = JavaRc.rd(self.dots); const jcall_N69740_ja = .{ value_N69769: { const value_N69769_value = self.used; self.used +%= 1; break :value_N69769 value_N69769_value; } }; break :jcall_N69740 Inheritance.call((jcall_N69740_jo orelse { Inheritance.raiseNull(); return; }), "get", jcall_N69740_ja); }) orelse return));
            _ = value_N69813: { const value_N69813_ja = dot; const value_N69813_ji = 0; const value_N69813_jv = Inheritance.number(i32, Inheritance.rounded(i64, x)); (Inheritance.at(value_N69813_ja, value_N69813_ji) orelse return).* = value_N69813_jv; break :value_N69813 {}; };
            _ = value_N69891: { const value_N69891_ja = dot; const value_N69891_ji = 1; const value_N69891_jv = Inheritance.number(i32, Inheritance.rounded(i64, y)); (Inheritance.at(value_N69891_ja, value_N69891_ji) orelse return).* = value_N69891_jv; break :value_N69891 {}; };
            (Inheritance.at(dot, 2) orelse return).* = rgb;
            _ = value_N70013: { const value_N70013_ja = dot; const value_N70013_ji = 3; const value_N70013_jv = Inheritance.larger(i32, @as(i32, 1), Inheritance.number(i32, Inheritance.rounded(i64, (size / @as(f64, @floatFromInt(@as(i32, 2))))))); (Inheritance.at(value_N70013_ja, value_N70013_ji) orelse return).* = value_N70013_jv; break :value_N70013 {}; };
            _ = value_N70135: { const value_N70135_ja = dot; const value_N70135_ji = 4; const value_N70135_jv = (if ((Inheritance.jx(Inheritance.call(String.literal("Square").?, "equals", .{ shape })) orelse return)) @as(i32, 4) else (if ((Inheritance.jx(Inheritance.call(String.literal("Triangle").?, "equals", .{ shape })) orelse return)) @as(i32, 3) else (if ((Inheritance.jx(Inheritance.call(String.literal("Star").?, "equals", .{ shape })) orelse return)) @as(i32, 10) else (if ((Inheritance.jx(Inheritance.call(String.literal("Diamond").?, "equals", .{ shape })) orelse return)) @as(i32, 8) else @as(i32, 0))))); (Inheritance.at(value_N70135_ja, value_N70135_ji) orelse return).* = value_N70135_jv; break :value_N70135 {}; };
            _ = value_N70347: { const value_N70347_ja = dot; const value_N70347_ji = 5; const value_N70347_jv = (Inheritance.toInteger(i32, self.angle) +% @as(i32, ((if (rotateMarker) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return) else 0)))); (Inheritance.at(value_N70347_ja, value_N70347_ji) orelse return).* = value_N70347_jv; break :value_N70347 {}; };
            }
        }
    }
    

    pub fn finish(self: *Self) void {
        self.count = self.used;
    }
    

    pub fn line(self: *Self, x1: i32, y1: i32, x2: i32, y2: i32, rgb: i32) void {
        const length: i32 = Inheritance.larger(i32, @as(i32, 1), Inheritance.larger(i32, Inheritance.abs((x2 -% x1)), Inheritance.abs((y2 -% y1))));
        {
            var i: i32 = 0;
            while ((i <= length)) : (i +%= 1) {
            const x: i32 = (x1 +% Inheritance.rounded(i32, ((@as(f32, @floatFromInt(((x2 -% x1)))) * @as(f32, @floatFromInt(i))) / @as(f32, @floatFromInt(length)))));
            const y: i32 = (y1 +% Inheritance.rounded(i32, ((@as(f32, @floatFromInt(((y2 -% y1)))) * @as(f32, @floatFromInt(i))) / @as(f32, @floatFromInt(length)))));
            if (((((x >= @as(i32, 0)) and (x < self.width)) and (y >= @as(i32, 0))) and (y < self.height))) {
                (Inheritance.at(JavaRc.rd(self.pixels), ((y *% self.width) +% x)) orelse return).* = (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | rgb);
            }
            }
        }
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics, left: i32, top: i32) void {
        if (((self.width <= @as(i32, 0)) or (self.height <= @as(i32, 0)))) {
            return;
        }
        if (((Inheritance.arrayLength(self.pixels) orelse return) != (self.width *% self.height))) {
            JavaRc.store(&self.pixels, Inheritance.upcast(@TypeOf(self.pixels), array_N72006: { const array_N72006_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((self.width *% self.height)) orelse return)) catch unreachable; @memset(array_N72006_array, 0); break :array_N72006 array_N72006_array; }));
        } else {
            _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.pixels), 0 })) orelse return);
        }
        const cx: i32 = @divTrunc(self.width, @as(i32, 2));
        const cy: i32 = @divTrunc(self.height, @as(i32, 2));
        if ((self.speed != @as(f64, @floatFromInt(@as(i32, 0))))) {
            _ = (Inheritance.jx(self.line(cx, cy, (cx +% Inheritance.toInteger(i32, ((self.radiusX * @cos(std.math.degreesToRadians(self.sweep)))))), (cy +% Inheritance.toInteger(i32, ((self.radiusY * @sin(std.math.degreesToRadians(self.sweep)))))), 0x55bb99)) orelse return);
        }
        {
            var i: i32 = 0;
            while ((i < self.count)) : (i +%= 1) {
            const jrcl_N72516 = JavaRc.enter(); defer JavaRc.leave(jrcl_N72516);
            const dot: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dots) orelse { Inheritance.raiseNull(); return; }), "get", .{ i })) orelse return));
            const x: i32 = (cx +% (Inheritance.at(dot, 0) orelse return).*);
            const y: i32 = (cy +% (Inheritance.at(dot, 1) orelse return).*);
            const r: i32 = (Inheritance.at(dot, 3) orelse return).*;
            if ((((Inheritance.at(dot, 4) orelse return).* == @as(i32, 0)) or ((Inheritance.at(dot, 4) orelse return).* == @as(i32, 4)))) {
                {
                    var row: i32 = (-%r);
                    while ((row <= r)) : (row +%= 1) {
                    const jrcl_N73881 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73881);
                    const extent: i32 = (if (((Inheritance.at(dot, 4) orelse return).* == @as(i32, 4))) r else Inheritance.toInteger(i32, @sqrt(@as(f64, @floatFromInt(((r *% r) -% (row *% row)))))));
                    _ = (Inheritance.jx(self.line((x -% extent), (y +% row), (x +% extent), (y +% row), (Inheritance.at(dot, 2) orelse return).*)) orelse return);
                    }
                }
            } else {
                const sides: i32 = (if (((Inheritance.at(dot, 4) orelse return).* == @as(i32, 8))) @as(i32, 4) else (Inheritance.at(dot, 4) orelse return).*);
                var previousX: i32 = x;
                var previousY: i32 = y;
                {
                    var point: i32 = 0;
                    while ((point <= sides)) : (point +%= 1) {
                    const jrcl_N73062 = JavaRc.enter(); defer JavaRc.leave(jrcl_N73062);
                    const angle: f64 = std.math.degreesToRadians((@as(f64, @floatFromInt((Inheritance.at(dot, 5) orelse return).*)) + ((@as(f64, @floatFromInt(point)) * @as(f64, 360.0)) / @as(f64, @floatFromInt(sides)))));
                    const radius: i32 = (if (((sides == @as(i32, 10)) and (@rem(point, @as(i32, 2)) == @as(i32, 1)))) @divTrunc(r, @as(i32, 2)) else r);
                    const nextX: i32 = (x +% Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(radius)) * @cos(angle)))));
                    const nextY: i32 = (y +% Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(radius)) * @sin(angle)))));
                    if ((point > @as(i32, 0))) {
                        _ = (Inheritance.jx(self.line(previousX, previousY, nextX, nextY, (Inheritance.at(dot, 2) orelse return).*)) orelse return);
                    }
                    previousX = nextX;
                    previousY = nextY;
                    }
                }
            }
            }
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), 0, self.width, left, top, self.width, self.height, true });
    }
};

