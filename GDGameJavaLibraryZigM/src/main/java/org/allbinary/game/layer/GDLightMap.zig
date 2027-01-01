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
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const GDCameraProjection = @import("org/allbinary/game/layer/GDCameraProjection.zig").GDCameraProjection;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const Exception = @import("java/lang/Exception.zig").Exception;
const Math = @import("java/lang/Math.zig").Math;

// Additive colored lights with a polar depth buffer for polygon shadows. 
pub const GDLightMap = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDLightMap";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    lights: ?*ArrayList = null,
    obstacles: ?*ArrayList = null,
    pixels: []i32 = &.{},
    colors: []i32 = &.{},
    width: i32 = 0,
    height: i32 = 0,
    ambient: i32 = 0,
    ready: bool = false,
    pub var NONE: ?*GDLightMap = null;
    pub const RAYS: i32 = 1024;
    pub var ANGLE: f64 = 0.0;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NONE, (Inheritance.jx(GDLightMap.create()) orelse return));
        JavaRc.store(&ANGLE, ((@as(f64, @floatFromInt(@as(i32, 2))) * @as(f64, std.math.pi)) / @as(f64, @floatFromInt(GDLightMap.RAYS))));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDLightMap");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDLightMap");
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
        JavaRc.store(&this.lights, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.obstacles, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.pixels, array_N66029: { const array_N66029_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66029_array, 0); break :array_N66029 array_N66029_array; });
        JavaRc.store(&this.colors, array_N66083: { const array_N66083_array = Inheritance.allocateArray(i32, @intCast(0)) catch unreachable; @memset(array_N66083_array, 0); break :array_N66083 array_N66083_array; });
        
        
        
        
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
    

    pub fn reset(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        self.ready = false;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lights) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.obstacles) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.width = 0;
    }
    

    pub fn initialized(self: *Self) bool {
        return (self.width > @as(i32, 0));
    }
    

    pub fn begin(self: *Self, width: i32, height: i32, red: i32, green: i32, blue: i32) void {
        self.width = width;
        self.height = height;
        self.ambient = ((((red << 16)) | ((green << 8))) | blue);
        JavaRc.store(&self.pixels, Inheritance.upcast(@TypeOf(self.pixels), array_N66663: { const array_N66663_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width *% height)) orelse return)) catch unreachable; @memset(array_N66663_array, 0); break :array_N66663 array_N66663_array; }));
        JavaRc.store(&self.colors, Inheritance.upcast(@TypeOf(self.colors), array_N66734: { const array_N66734_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width *% height)) orelse return)) catch unreachable; @memset(array_N66734_array, 0); break :array_N66734 array_N66734_array; }));
    }
    

    // throws Exception
    pub fn addLight(self: *Self, layers: ?*BasicArrayList, radius: i32, red: i32, green: i32, blue: i32, texture: ?*String) void {
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N66912 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66912);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.lights) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                JavaRc.store(&Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "lightMap").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "lightMap").*), self));
            }
            _ = (Inheritance.jx(jcall_N67089: { const jcall_N67089_jo = JavaRc.rd(self.lights); const jcall_N67089_ja = .{ (Inheritance.jx(Light.create6(layer, radius, red, green, blue, texture)) orelse return) }; break :jcall_N67089 Inheritance.call((jcall_N67089_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N67089_ja); }) orelse return);
            }
        }
    }
    

    pub fn addObstacle(self: *Self, layers: ?*BasicArrayList, width: f64, height: f64, points: []f64) void {
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N67467 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67467);
            _ = (Inheritance.jx(jcall_N67479: { const jcall_N67479_jo = JavaRc.rd(self.obstacles); const jcall_N67479_ja = .{ (Inheritance.jx(Obstacle.create4((Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return), width, height, points)) orelse return) }; break :jcall_N67479 Inheritance.call((jcall_N67479_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N67479_ja); }) orelse return);
            }
        }
    }
    

    pub fn finish(self: *Self) void {
        self.ready = true;
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        if (((!self.ready or (self.width == @as(i32, 0))) or !(Inheritance.jx(Inheritance.call(((Inheritance.jx(GDCameraProjection.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "readFrame", .{ graphics, JavaRc.rd(self.pixels), self.width, self.height })) orelse return))) {
            return;
        }
        _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd(self.colors), self.ambient })) orelse return);
        for ((Inheritance.jx(Inheritance.forEachItems(?*Obstacle, JavaRc.rd(self.obstacles))) orelse return)) |obstacle| {
            const jrcl_N68126 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68126);
            _ = JavaRc.rd(obstacle);
            _ = (Inheritance.jx((obstacle orelse { Inheritance.raiseNull(); return; }).update()) orelse return);
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*Light, JavaRc.rd(self.lights))) orelse return)) |light| {
            const jrcl_N68216 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68216);
            _ = JavaRc.rd(light);
            if ((!(Inheritance.jx(Inheritance.call((JavaRc.rd((light orelse { Inheritance.raiseNull(); return; }).layer) orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return) or !Inheritance.fieldPointer(((light orelse { Inheritance.raiseNull(); return; }).layer orelse { Inheritance.raiseNull(); return; }), "sceneLayerVisible").*)) {
                continue;
            }
            const radius: i32 = (light orelse { Inheritance.raiseNull(); return; }).radius;
            _ = (Inheritance.jx(Inheritance.callStatic(Arrays, "fill", .{ JavaRc.rd((light orelse { Inheritance.raiseNull(); return; }).reach), @as(f64, @floatFromInt((radius *% radius))) })) orelse return);
            for ((Inheritance.jx(Inheritance.forEachItems(?*Obstacle, JavaRc.rd(self.obstacles))) orelse return)) |obstacle| {
                const jrcl_N68457 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68457);
                _ = JavaRc.rd(obstacle);
                if (((Inheritance.jx(Inheritance.call((JavaRc.rd((obstacle orelse { Inheritance.raiseNull(); return; }).layer) orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return) and Inheritance.fieldPointer(((obstacle orelse { Inheritance.raiseNull(); return; }).layer orelse { Inheritance.raiseNull(); return; }), "sceneLayerVisible").*)) {
                    _ = (Inheritance.jx((light orelse { Inheritance.raiseNull(); return; }).shadow(JavaRc.rd((obstacle orelse { Inheritance.raiseNull(); return; }).world))) orelse return);
                }
            }
            const cx: i32 = (Inheritance.jx(Inheritance.call((JavaRc.rd((light orelse { Inheritance.raiseNull(); return; }).layer) orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return);
            const cy: i32 = (Inheritance.jx(Inheritance.call((JavaRc.rd((light orelse { Inheritance.raiseNull(); return; }).layer) orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return);
            const angle: i32 = @as(i32, (if ((light orelse { Inheritance.raiseNull(); return; }).textured) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(((light orelse { Inheritance.raiseNull(); return; }).layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return) else 0));
            const cos: f64 = @cos(std.math.degreesToRadians(@as(f64, @floatFromInt(angle))));
            const sin: f64 = @sin(std.math.degreesToRadians(@as(f64, @floatFromInt(angle))));
            const right: i32 = Inheritance.smaller(i32, (cx +% radius), self.width);
            const bottom: i32 = Inheritance.smaller(i32, (cy +% radius), self.height);
            const left: i32 = Inheritance.larger(i32, @as(i32, 0), (cx -% radius));
            {
                var y: i32 = Inheritance.larger(i32, @as(i32, 0), (cy -% radius));
                while ((y < bottom)) : (y +%= 1) {
                const dy: i32 = (y -% cy);
                var index: i32 = ((y *% self.width) +% left);
                var sample: i32 = (((((((dy +% radius)) *% radius) *% @as(i32, 2)) +% left) -% cx) +% radius);
                {
                    var x: i32 = left;
                    while ((x < right)) : ({ x +%= 1; index +%= 1; sample +%= 1; }) {
                    const dx: i32 = (x -% cx);
                    var rgb: i32 = 0;
                    if ((angle == @as(i32, 0))) {
                        rgb = (Inheritance.at((light orelse { Inheritance.raiseNull(); return; }).tint, sample) orelse return).*;
                    } else {
                        const u: i32 = (radius +% Inheritance.number(i32, Inheritance.rounded(i64, ((@as(f64, @floatFromInt(dx)) * cos) + (@as(f64, @floatFromInt(dy)) * sin)))));
                        const v: i32 = (radius +% Inheritance.number(i32, Inheritance.rounded(i64, ((@as(f64, @floatFromInt(dy)) * cos) - (@as(f64, @floatFromInt(dx)) * sin)))));
                        if (((((u < @as(i32, 0)) or (v < @as(i32, 0))) or (u >= (radius *% @as(i32, 2)))) or (v >= (radius *% @as(i32, 2))))) {
                            continue;
                        }
                        rgb = (Inheritance.at((light orelse { Inheritance.raiseNull(); return; }).tint, (((v *% radius) *% @as(i32, 2)) +% u)) orelse return).*;
                    }
                    if (((rgb == @as(i32, 0)) or (@as(f64, @floatFromInt(((dx *% dx) +% (dy *% dy)))) > (Inheritance.at((light orelse { Inheritance.raiseNull(); return; }).reach, (Inheritance.at((light orelse { Inheritance.raiseNull(); return; }).ray, sample) orelse return).*) orelse return).*))) {
                        continue;
                    }
                    const old: i32 = (Inheritance.at(self.colors, index) orelse return).*;
                    _ = value_N70659: { const value_N70659_ja = JavaRc.rd(self.colors); const value_N70659_ji = index; const value_N70659_jv = ((((Inheritance.smaller(i32, @as(i32, 255), (((old >> 16)) +% ((rgb >> 16)))) << 16)) | ((Inheritance.smaller(i32, @as(i32, 255), (((((old >> 8)) & @as(i32, 255))) +% ((((rgb >> 8)) & @as(i32, 255))))) << 8))) | Inheritance.smaller(i32, @as(i32, 255), (((old & @as(i32, 255))) +% ((rgb & @as(i32, 255)))))); (Inheritance.at(value_N70659_ja, value_N70659_ji) orelse return).* = value_N70659_jv; break :value_N70659 {}; };
                    }
                }
                }
            }
        }
        {
            var index: i32 = 0;
            while ((index < (Inheritance.arrayLength(self.pixels) orelse return))) : (index +%= 1) {
            const pixel: i32 = (Inheritance.at(self.pixels, index) orelse return).*;
            const color: i32 = (Inheritance.at(self.colors, index) orelse return).*;
            (Inheritance.at(JavaRc.rd(self.pixels), index) orelse return).* = (((@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | (((@divTrunc(((((pixel >> 16) & @as(i32, 255))) *% ((color >> 16))), @as(i32, 255))) << 16))) | (((@divTrunc(((((pixel >> 8) & @as(i32, 255))) *% (((color >> 8) & @as(i32, 255)))), @as(i32, 255))) << 8))) | @divTrunc((((pixel & @as(i32, 255))) *% ((color & @as(i32, 255)))), @as(i32, 255)));
            }
        }
        _ = Inheritance.call((graphics orelse { Inheritance.raiseNull(); return; }), "drawRGB", .{ JavaRc.rd(self.pixels), 0, self.width, 0, 0, self.width, self.height, false });
    }
    pub const Light = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.Light";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        layer: ?*GDGameLayer = null,
        textured: bool = false,
        radius: i32 = 0,
        tint: []i32 = &.{},
        ray: []i16 = &.{},
        reach: []f64 = &.{},
        dx: []f64 = &.{},
        dy: []f64 = &.{},

    fn initFields(this: *Self1) void {
            
            
            
            
            
            JavaRc.store(&this.reach, array_N72333: { const array_N72333_array = Inheritance.allocateArray(f64, (Inheritance.arraySize(Inheritance.Declaring(GDLightMap, "RAYS").RAYS) orelse return)) catch unreachable; @memset(array_N72333_array, 0.0); break :array_N72333 array_N72333_array; });
            JavaRc.store(&this.dx, array_N72401: { const array_N72401_array = Inheritance.allocateArray(f64, (Inheritance.arraySize(Inheritance.Declaring(GDLightMap, "RAYS").RAYS) orelse return)) catch unreachable; @memset(array_N72401_array, 0.0); break :array_N72401 array_N72401_array; });
            JavaRc.store(&this.dy, array_N72469: { const array_N72469_array = Inheritance.allocateArray(f64, (Inheritance.arraySize(Inheritance.Declaring(GDLightMap, "RAYS").RAYS) orelse return)) catch unreachable; @memset(array_N72469_array, 0.0); break :array_N72469 array_N72469_array; });
    }
        

        pub fn create6(layer: ?*GDGameLayer, radius: i32, red: i32, green: i32, blue: i32, texture: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit6(layer, radius, red, green, blue, texture);
            return this;
        }

        pub fn jinit6(this: *Self1, layer: ?*GDGameLayer, radius: i32, red: i32, green: i32, blue: i32, texture: ?*String) void {
            _ = &this;
            this.initFields(); if (Inheritance.thrown()) return;
            JavaRc.store(&this.layer, layer);
            this.textured = !(Inheritance.jx(Inheritance.call((texture orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return);
            this.radius = radius;
            const side: i32 = (radius *% @as(i32, 2));
            JavaRc.store(&this.tint, Inheritance.upcast(@TypeOf(this.tint), array_N72737: { const array_N72737_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((side *% side)) orelse return)) catch unreachable; @memset(array_N72737_array, 0); break :array_N72737 array_N72737_array; }));
            JavaRc.store(&this.ray, Inheritance.upcast(@TypeOf(this.ray), array_N72808: { const array_N72808_array = Inheritance.allocateArray(i16, (Inheritance.arraySize((side *% side)) orelse return)) catch unreachable; @memset(array_N72808_array, 0); break :array_N72808 array_N72808_array; }));
            var width: i32 = 1;
            var height: i32 = 1;
            var source: []i32 = Inheritance.arrayDupe(i32, &[_]i32{ -1 });
            if (!(Inheritance.jx(Inheritance.call((texture orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                const image: ?*Image = Inheritance.upcast(?*Image, (Inheritance.jx(GDWorldImage.load(texture)) orelse return));
                width = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return);
                height = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return);
                source = Inheritance.upcast(@TypeOf(source), array_N73201: { const array_N73201_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((width *% height)) orelse return)) catch unreachable; @memset(array_N73201_array, 0); break :array_N73201 array_N73201_array; });
                _ = (Inheritance.jx(Inheritance.call((image orelse { Inheritance.raiseNull(); return; }), "getRGB", .{ source, 0, width, 0, 0, width, height })) orelse return);
            }
            {
                var i: i32 = 0;
                while ((i < Inheritance.Declaring(GDLightMap, "RAYS").RAYS)) : (i +%= 1) {
                _ = value_N73351: { const value_N73351_ja = JavaRc.rd(this.dx); const value_N73351_ji = i; const value_N73351_jv = @cos((@as(f64, @floatFromInt(i)) * Inheritance.Declaring(GDLightMap, "ANGLE").ANGLE)); (Inheritance.at(value_N73351_ja, value_N73351_ji) orelse return).* = value_N73351_jv; break :value_N73351 {}; };
                _ = value_N73454: { const value_N73454_ja = JavaRc.rd(this.dy); const value_N73454_ji = i; const value_N73454_jv = @sin((@as(f64, @floatFromInt(i)) * Inheritance.Declaring(GDLightMap, "ANGLE").ANGLE)); (Inheritance.at(value_N73454_ja, value_N73454_ji) orelse return).* = value_N73454_jv; break :value_N73454 {}; };
                }
            }
            {
                var y: i32 = 0;
                while ((y < side)) : (y +%= 1) {
                {
                    var x: i32 = 0;
                    while ((x < side)) : (x +%= 1) {
                    const index: i32 = ((y *% side) +% x);
                    const distance: f64 = Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt((x -% radius))), @as(f64, @floatFromInt((y -% radius))) });
                    if ((distance >= @as(f64, @floatFromInt(radius)))) {
                        continue;
                    }
                    const angle: f64 = std.math.atan2(@as(f64, @floatFromInt((y -% radius))), @as(f64, @floatFromInt((x -% radius))));
                    _ = value_N74006: { const value_N74006_ja = JavaRc.rd(this.ray); const value_N74006_ji = index; const value_N74006_jv = Inheritance.number(i16, ((Inheritance.number(i32, Inheritance.rounded(i64, (angle / Inheritance.Declaring(GDLightMap, "ANGLE").ANGLE))) & ((Inheritance.Declaring(GDLightMap, "RAYS").RAYS -% @as(i32, 1)))))); (Inheritance.at(value_N74006_ja, value_N74006_ji) orelse return).* = value_N74006_jv; break :value_N74006 {}; };
                    const pixel: i32 = (Inheritance.at(source, ((((Inheritance.quotient(i32, (y *% height), side) orelse return)) *% width) +% (Inheritance.quotient(i32, (x *% width), side) orelse return))) orelse return).*;
                    const strength: f64 = (((((@as(f64, @floatFromInt(@as(i32, 1))) - (distance / @as(f64, @floatFromInt(radius))))) * @as(f64, @floatFromInt((Inheritance.shifted(.unsigned, i32, pixel, 24))))) * @as(f64, @floatFromInt(((pixel & @as(i32, 255)))))) / @as(f64, 65025.0));
                    (Inheritance.at(JavaRc.rd(this.tint), index) orelse return).* = ((((Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(red)) * strength))) << 16)) | ((Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(green)) * strength))) << 8))) | Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(blue)) * strength))));
                    }
                }
                }
            }
        }
        

        pub fn shadow(self: *Self1, points: []f64) void {
            const x: i32 = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return);
            const y: i32 = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return);
            {
                var i: i32 = 0;
                while ((i < (Inheritance.arrayLength(points) orelse return))) : (i = (i +% @as(i32, 2))) {
                const j: i32 = (Inheritance.remainder(i32, ((i +% @as(i32, 2))), (Inheritance.arrayLength(points) orelse return)) orelse return);
                const ax: f64 = ((Inheritance.at(points, i) orelse return).* - @as(f64, @floatFromInt(x)));
                const ay: f64 = ((Inheritance.at(points, (i +% @as(i32, 1))) orelse return).* - @as(f64, @floatFromInt(y)));
                const ex: f64 = ((Inheritance.at(points, j) orelse return).* - (Inheritance.at(points, i) orelse return).*);
                const ey: f64 = ((Inheritance.at(points, (j +% @as(i32, 1))) orelse return).* - (Inheritance.at(points, (i +% @as(i32, 1))) orelse return).*);
                const cross: f64 = ((ax * ey) - (ay * ex));
                {
                    var rayIndex: i32 = 0;
                    while ((rayIndex < Inheritance.Declaring(GDLightMap, "RAYS").RAYS)) : (rayIndex +%= 1) {
                    const determinant: f64 = (((Inheritance.at(self.dx, rayIndex) orelse return).* * ey) - ((Inheritance.at(self.dy, rayIndex) orelse return).* * ex));
                    if ((Inheritance.abs(determinant) < @as(f64, 0.000001))) {
                        continue;
                    }
                    const distance: f64 = (cross / determinant);
                    if (((distance < @as(f64, @floatFromInt(@as(i32, 0)))) or ((distance * distance) >= (Inheritance.at(self.reach, rayIndex) orelse return).*))) {
                        continue;
                    }
                    const position: f64 = ((((ax * (Inheritance.at(self.dy, rayIndex) orelse return).*) - (ay * (Inheritance.at(self.dx, rayIndex) orelse return).*))) / determinant);
                    if (((position >= @as(f64, @floatFromInt(@as(i32, 0)))) and (position <= @as(f64, @floatFromInt(@as(i32, 1)))))) {
                        (Inheritance.at(JavaRc.rd(self.reach), rayIndex) orelse return).* = (distance * distance);
                    }
                    }
                }
                }
            }
        }
    };
    pub const Obstacle = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.Obstacle";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        layer: ?*GDGameLayer = null,
        vertices: []f64 = &.{},
        world: []f64 = &.{},
        width: f64 = 0.0,
        height: f64 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
    }
        

        pub fn create4(layer: ?*GDGameLayer, width: f64, height: f64, vertices: []f64) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit4(layer, width, height, vertices);
            return this;
        }

        pub fn jinit4(this: *Self1, layer: ?*GDGameLayer, width: f64, height: f64, vertices: []f64) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.layer, layer);
            this.width = width;
            this.height = height;
            JavaRc.store(&this.vertices, vertices);
            JavaRc.store(&this.world, Inheritance.upcast(@TypeOf(this.world), array_N76996: { const array_N76996_array = Inheritance.allocateArray(f64, (Inheritance.arraySize((Inheritance.arrayLength(vertices) orelse return)) orelse return)) catch unreachable; @memset(array_N76996_array, 0.0); break :array_N76996 array_N76996_array; }));
        }
        

        pub fn update(self: *Self1) void {
            const angle: f64 = std.math.degreesToRadians(@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((self.layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return))));
            const cos: f64 = @cos(angle);
            const sin: f64 = @sin(angle);
            const w: i32 = (Inheritance.fieldPointer((self.layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).width;
            const h: i32 = (Inheritance.fieldPointer((self.layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }).height;
            {
                var i: i32 = 0;
                while ((i < (Inheritance.arrayLength(self.vertices) orelse return))) : (i = (i +% @as(i32, 2))) {
                const jrcl_N77516 = JavaRc.enter(); defer JavaRc.leave(jrcl_N77516);
                const x: f64 = (((((Inheritance.at(self.vertices, i) orelse return).* / self.width) - @as(f64, 0.5))) * @as(f64, @floatFromInt(w)));
                const y: f64 = (((((Inheritance.at(self.vertices, (i +% @as(i32, 1))) orelse return).* / self.height) - @as(f64, 0.5))) * @as(f64, @floatFromInt(h)));
                _ = value_N77787: { const value_N77787_ja = JavaRc.rd(self.world); const value_N77787_ji = i; const value_N77787_jv = (((@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return))) + (@as(f64, @floatFromInt(w)) * @as(f64, 0.5))) + (cos * x)) - (sin * y)); (Inheritance.at(value_N77787_ja, value_N77787_ji) orelse return).* = value_N77787_jv; break :value_N77787 {}; };
                _ = value_N77958: { const value_N77958_ja = JavaRc.rd(self.world); const value_N77958_ji = (i +% @as(i32, 1)); const value_N77958_jv = (((@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((JavaRc.rd(self.layer) orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return))) + (@as(f64, @floatFromInt(h)) * @as(f64, 0.5))) + (sin * x)) + (cos * y)); (Inheritance.at(value_N77958_ja, value_N77958_ji) orelse return).* = value_N77958_jv; break :value_N77958 {}; };
                }
            }
        }
    };
};

