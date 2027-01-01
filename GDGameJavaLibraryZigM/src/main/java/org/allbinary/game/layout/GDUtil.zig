// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.game.layout

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Date = @import("java/util/Date.zig").Date;
const GDSceneGlobals = @import("org/allbinary/game/canvas/GDSceneGlobals.zig").GDSceneGlobals;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const System = @import("java/lang/System.zig").System;
const Integer = @import("java/lang/Integer.zig").Integer;
const Long = @import("java/lang/Long.zig").Long;
const Float = @import("java/lang/Float.zig").Float;
const Math = @import("java/lang/Math.zig").Math;

pub const GDUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDUtil";
    pub const java_numeric_methods = .{ .{ "log2", "log2" }, };
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    commonSeps: ?*CommonSeps = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    randomFactory: ?*MyRandomFactory = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    globalsGameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    adaptResolution: bool = false,
    resizeMode: ?*String = null,
    resolutionWidth: i32 = 0,
    resolutionHeight: i32 = 0,
    currentSceneName: ?*String = null,
    fStringMaker: ?*StringMaker = null,
    pub var instance: ?*GDUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDUtil.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layout.GDUtil");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layout.GDUtil");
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
        JavaRc.store(&this.commonSeps, Inheritance.upcast(?*CommonSeps, (Inheritance.jx(CommonSeps.getInstance()) orelse return)));
        JavaRc.store(&this.smallIntegerSingletonFactory, Inheritance.upcast(?*SmallIntegerSingletonFactory, (Inheritance.jx(SmallIntegerSingletonFactory.getInstance()) orelse return)));
        JavaRc.store(&this.randomFactory, Inheritance.upcast(?*MyRandomFactory, (Inheritance.jx(MyRandomFactory.getInstance()) orelse return)));
        JavaRc.store(&this.gameGlobalsFactory, Inheritance.upcast(?*GameGlobalsFactory, (Inheritance.jx(GameGlobalsFactory.getInstance()) orelse return)));
        JavaRc.store(&this.gameTickDisplayInfoSingleton, Inheritance.upcast(?*GameTickDisplayInfoSingleton, (Inheritance.jx(GameTickDisplayInfoSingleton.getInstance()) orelse return)));
        JavaRc.store(&this.globalsGameTickTimeDelayHelper, (Inheritance.jx(GameTickTimeDelayHelper.create1(std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds())) orelse return));
        
        JavaRc.store(&this.resizeMode, String.literal(""));
        
        
        JavaRc.store(&this.currentSceneName, String.literal(""));
        JavaRc.store(&this.fStringMaker, (Inheritance.jx(StringMaker.create()) orelse return));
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
    

    pub fn getInstance() ?*GDUtil {
        if (Self.jclinit()) return Inheritance.none(?*GDUtil);
        return Inheritance.upcast(?*GDUtil, Inheritance.upcast(?*GDUtil, JavaRc.rd(GDUtil.instance)));
    }
    

    pub fn TimeDelta(self: *Self) f64 {
        const JReturn_2 = f64;
        return (@as(f64, @floatFromInt(Inheritance.fieldPointer((self.globalsGameTickTimeDelayHelper orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "timeDelta").*)) * @as(f64, 0.001));
    }
    

    pub fn setAdaptResolution(self: *Self, enabled: bool, projectWidth: i32, projectHeight: i32) void {
        if ((enabled and (self.resolutionWidth == @as(i32, 0)))) {
            _ = (Inheritance.jx(self.setResolution(projectWidth, projectHeight)) orelse return);
        }
        self.adaptResolution = enabled;
    }
    

    pub fn setResizeMode(self: *Self, mode: ?*String) void {
        JavaRc.store(&self.resizeMode, mode);
    }
    

    pub fn mouseInsideCanvas(self: *Self) bool {
        const JReturn_5 = bool;
        const x: i32 = (Inheritance.jx(self.MouseX()) orelse return Inheritance.none(JReturn_5));
        const y: i32 = (Inheritance.jx(self.MouseY()) orelse return Inheritance.none(JReturn_5));
        return ((((x >= @as(i32, 0)) and (y >= @as(i32, 0))) and (x < (Inheritance.jx(self.ScreenWidth()) orelse return Inheritance.none(JReturn_5)))) and (y < (Inheritance.jx((JavaRc.rd(self.gameTickDisplayInfoSingleton) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).getLastHeight()) orelse return Inheritance.none(JReturn_5))));
    }
    

    pub fn setResolution(self: *Self, width: i32, height: i32) void {
        if (((width > @as(i32, 0)) and (height > @as(i32, 0)))) {
            self.resolutionWidth = width;
            self.resolutionHeight = height;
        }
    }
    

    pub fn resetResolution(self: *Self) void {
        self.adaptResolution = false;
        JavaRc.store(&self.resizeMode, String.literal(""));
        self.resolutionWidth = 0;
        self.resolutionHeight = 0;
    }
    

    pub fn ScreenWidth(self: *Self) i32 {
        const JReturn_8 = i32;
        return (JavaRc.rd(self.gameTickDisplayInfoSingleton) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_8); }).getLastWidth();
    }
    

    pub fn setCurrentSceneName(self: *Self, name: ?*String) void {
        JavaRc.store(&self.currentSceneName, name);
    }
    

    pub fn CurrentSceneName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.currentSceneName));
    }
    

    pub fn SceneWindowWidth(self: *Self) i32 {
        const JReturn_11 = i32;
        const physical: i32 = (Inheritance.jx((JavaRc.rd(self.gameTickDisplayInfoSingleton) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).getLastWidth()) orelse return Inheritance.none(JReturn_11));
        const other: i32 = (Inheritance.jx((JavaRc.rd(self.gameTickDisplayInfoSingleton) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_11); }).getLastHeight()) orelse return Inheritance.none(JReturn_11));
        if (((((self.adaptResolution and (self.resolutionHeight > @as(i32, 0))) and (physical > @as(i32, 0))) and (other > @as(i32, 0))) and (((Inheritance.jx(Inheritance.call(String.literal("adaptWidth").?, "equals", .{ JavaRc.rd(self.resizeMode) })) orelse return Inheritance.none(JReturn_11)) or (((Inheritance.jx(Inheritance.call(String.literal("scaleOuter").?, "equals", .{ JavaRc.rd(self.resizeMode) })) orelse return Inheritance.none(JReturn_11)) and ((@as(i64, physical) *% @as(i64, self.resolutionHeight)) > (@as(i64, other) *% @as(i64, self.resolutionWidth))))))))) {
            return Inheritance.number(i32, ((Inheritance.quotient(i64, (@as(i64, self.resolutionHeight) *% @as(i64, physical)), @as(i64, other)) orelse return Inheritance.none(JReturn_11))));
        }
        return (if ((self.resolutionWidth > @as(i32, 0))) self.resolutionWidth else physical);
    }
    

    pub fn getWindowHeightScale(self: *Self, designHeight: i32) f32 {
        const JReturn_12 = f32;
        const height: i32 = (Inheritance.jx((JavaRc.rd(self.gameTickDisplayInfoSingleton) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }).getLastHeight()) orelse return Inheritance.none(JReturn_12));
        return (if ((height > @as(i32, 0))) ((@as(f32, @floatFromInt(height))) / @as(f32, @floatFromInt(designHeight))) else @as(f32, 1.0));
    }
    

    pub fn SceneWindowHeight(self: *Self) i32 {
        const JReturn_13 = i32;
        const physical: i32 = (Inheritance.jx((JavaRc.rd(self.gameTickDisplayInfoSingleton) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).getLastHeight()) orelse return Inheritance.none(JReturn_13));
        const other: i32 = (Inheritance.jx((JavaRc.rd(self.gameTickDisplayInfoSingleton) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_13); }).getLastWidth()) orelse return Inheritance.none(JReturn_13));
        if (((((self.adaptResolution and (self.resolutionWidth > @as(i32, 0))) and (physical > @as(i32, 0))) and (other > @as(i32, 0))) and (((Inheritance.jx(Inheritance.call(String.literal("adaptHeight").?, "equals", .{ JavaRc.rd(self.resizeMode) })) orelse return Inheritance.none(JReturn_13)) or (((Inheritance.jx(Inheritance.call(String.literal("scaleOuter").?, "equals", .{ JavaRc.rd(self.resizeMode) })) orelse return Inheritance.none(JReturn_13)) and ((@as(i64, physical) *% @as(i64, self.resolutionWidth)) > (@as(i64, other) *% @as(i64, self.resolutionHeight))))))))) {
            return Inheritance.number(i32, ((Inheritance.quotient(i64, (@as(i64, self.resolutionWidth) *% @as(i64, physical)), @as(i64, other)) orelse return Inheritance.none(JReturn_13))));
        }
        return (if ((self.resolutionHeight > @as(i32, 0))) self.resolutionHeight else physical);
    }
    

    pub fn createTint(self: *Self, argb: i32) ?*BasicColor {
        _ = &self;
        const JReturn_14 = ?*BasicColor;
        return Inheritance.upcast(?*BasicColor, ((Inheritance.jx(BasicColorFactory.getInstance()) orelse return Inheritance.none(JReturn_14)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_14); }).createInstanceA((argb & @as(i32, @as(i32, @bitCast(@as(u32, 0xff000000))))), (argb & @as(i32, 0xffffff))));
    }
    

    pub fn RandomInRange(self: *Self, a: i32, b: i32) i32 {
        const JReturn_15 = i32;
        return (Inheritance.smaller(i32, a, b) +% (Inheritance.jx(Inheritance.call(self, "Random", .{ Inheritance.abs((b -% a)) })) orelse return Inheritance.none(JReturn_15)));
    }
    

    pub fn CameraBorderLeft(self: *Self) i32 {
        const JReturn_16 = i32;
        return ((Inheritance.jx(self.CameraX2(String.literal(""), 0)) orelse return Inheritance.none(JReturn_16)) -% @divTrunc((Inheritance.jx(self.SceneWindowWidth()) orelse return Inheritance.none(JReturn_16)), @as(i32, 2)));
    }
    

    pub fn CameraBorderLeft1(self: *Self, layer: ?*String) i32 {
        return self.CameraBorderLeft2(layer, 0);
    }
    

    pub fn CameraBorderTop1(self: *Self, layer: ?*String) i32 {
        return self.CameraBorderTop2(layer, 0);
    }
    

    pub fn CameraBorderBottom1(self: *Self, layer: ?*String) i32 {
        return self.CameraBorderBottom2(layer, 0);
    }
    

    pub fn CameraZoom(self: *Self, layer: ?*String, camera: i32) f64 {
        _ = camera;
        _ = &self;
        const JReturn_20 = f64;
        return (if ((Inheritance.jx(GDSceneGlobals.hasCurrent()) orelse return Inheritance.none(JReturn_20))) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_20)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }), "instructions").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_20); }).cameraZoom(layer)) orelse return Inheritance.none(JReturn_20)) else @as(f64, 1.0));
    }
    

    pub fn CameraBorderLeft2(self: *Self, layer: ?*String, camera: i32) i32 {
        const JReturn_21 = i32;
        return ((Inheritance.jx(self.CameraX2(layer, camera)) orelse return Inheritance.none(JReturn_21)) -% @divTrunc((Inheritance.jx(self.SceneWindowWidth()) orelse return Inheritance.none(JReturn_21)), @as(i32, 2)));
    }
    

    pub fn CameraBorderTop2(self: *Self, layer: ?*String, camera: i32) i32 {
        const JReturn_22 = i32;
        return ((Inheritance.jx(self.CameraY(layer, camera)) orelse return Inheritance.none(JReturn_22)) -% @divTrunc((Inheritance.jx(self.SceneWindowHeight()) orelse return Inheritance.none(JReturn_22)), @as(i32, 2)));
    }
    

    pub fn CameraBorderRight2(self: *Self, layer: ?*String, camera: i32) i32 {
        const JReturn_23 = i32;
        return ((Inheritance.jx(self.CameraBorderLeft2(layer, camera)) orelse return Inheritance.none(JReturn_23)) +% (Inheritance.jx(self.SceneWindowWidth()) orelse return Inheritance.none(JReturn_23)));
    }
    

    pub fn CameraBorderBottom2(self: *Self, layer: ?*String, camera: i32) i32 {
        const JReturn_24 = i32;
        return ((Inheritance.jx(self.CameraBorderTop2(layer, camera)) orelse return Inheritance.none(JReturn_24)) +% (Inheritance.jx(self.SceneWindowHeight()) orelse return Inheritance.none(JReturn_24)));
    }
    

    pub fn CameraBorderTop(self: *Self) i32 {
        const JReturn_25 = i32;
        return ((Inheritance.jx(self.CameraY(String.literal(""), 0)) orelse return Inheritance.none(JReturn_25)) -% @divTrunc((Inheritance.jx(self.SceneWindowHeight()) orelse return Inheritance.none(JReturn_25)), @as(i32, 2)));
    }
    

    pub fn CameraBorderRight(self: *Self) i32 {
        const JReturn_26 = i32;
        return ((Inheritance.jx(self.CameraBorderLeft()) orelse return Inheritance.none(JReturn_26)) +% (Inheritance.jx(self.SceneWindowWidth()) orelse return Inheritance.none(JReturn_26)));
    }
    

    pub fn CameraBorderRight1(self: *Self, layer: ?*String) i32 {
        const JReturn_27 = i32;
        const width: i32 = (Inheritance.jx(self.SceneWindowWidth()) orelse return Inheritance.none(JReturn_27));
        return (((Inheritance.jx(self.CameraX2(layer, 0)) orelse return Inheritance.none(JReturn_27)) -% @divTrunc(width, @as(i32, 2))) +% width);
    }
    

    pub fn CameraBorderBottom(self: *Self) i32 {
        const JReturn_28 = i32;
        return ((Inheritance.jx(self.CameraBorderTop()) orelse return Inheritance.none(JReturn_28)) +% (Inheritance.jx(self.SceneWindowHeight()) orelse return Inheritance.none(JReturn_28)));
    }
    

    pub fn CursorX(self: *Self) i32 {
        const JReturn_29 = i32;
        return ((Inheritance.jx(self.MouseX()) orelse return Inheritance.none(JReturn_29)) +% (Inheritance.jx(self.CameraBorderLeft()) orelse return Inheritance.none(JReturn_29)));
    }
    

    pub fn CursorY(self: *Self) i32 {
        const JReturn_30 = i32;
        return ((Inheritance.jx(self.MouseY()) orelse return Inheritance.none(JReturn_30)) +% (Inheritance.jx(self.CameraBorderTop()) orelse return Inheritance.none(JReturn_30)));
    }
    

    pub fn CursorX2(self: *Self, layer: ?*String, camera: i32) i32 {
        const JReturn_31 = i32;
        return ((Inheritance.jx(self.MouseX()) orelse return Inheritance.none(JReturn_31)) +% (Inheritance.jx(self.CameraBorderLeft2(layer, camera)) orelse return Inheritance.none(JReturn_31)));
    }
    

    pub fn CursorY2(self: *Self, layer: ?*String, camera: i32) i32 {
        const JReturn_32 = i32;
        return ((Inheritance.jx(self.MouseY()) orelse return Inheritance.none(JReturn_32)) +% (Inheritance.jx(self.CameraBorderTop2(layer, camera)) orelse return Inheritance.none(JReturn_32)));
    }
    

    pub fn Random__int(self: *Self, range: i32) i32 {
        const JReturn_33 = i32;
        return (JavaRc.rd(self.randomFactory) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_33); }).getAbsoluteNextInt((range +% @as(i32, 1)));
    }
    

    pub fn DistanceBetweenPositions(self: *Self, x: f64, y: f64, otherX: f64, otherY: f64) f64 {
        _ = &self;
        const dx: f64 = (otherX - x);
        const dy: f64 = (otherY - y);
        return @sqrt(((dx * dx) + (dy * dy)));
    }
    

    pub fn lerp(self: *Self, start: i32, end: i32, fraction: f64) i32 {
        _ = &self;
        return Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(start)) + (((@as(f64, @floatFromInt(end)) - @as(f64, @floatFromInt(start)))) * fraction))));
    }
    

    pub fn RandomWithStep__double_double_double(self: *Self, min_: f64, max_: f64, step: f64) f64 {
        _ = &self;
        if (((max_ <= min_) or (step <= @as(f64, @floatFromInt(@as(i32, 0)))))) {
            return min_;
        }
        const intervals: f64 = (((max_ - min_)) / step);
        const choices: f64 = (@floor((intervals + Inheritance.callStatic(Math, "ulp", .{ intervals }))) + @as(f64, @floatFromInt(@as(i32, 1))));
        return Inheritance.smaller(f64, max_, (min_ + (@floor((std.crypto.random.float(f64) * choices)) * step)));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn RandomWithStep__int_int_int(self: *Self, min_: i32, max_: i32, step: i32) i32 {
        const JReturn_37 = i32;
        if ((max_ <= min_)) {
            return min_;
        }
        const stride: i64 = @as(i64, Inheritance.larger(i32, @as(i32, 1), step));
        const choices: i64 = ((Inheritance.quotient(i64, ((@as(i64, max_) -% @as(i64, min_))), stride) orelse return Inheritance.none(JReturn_37)) +% @as(i64, 1));
        if ((choices <= @as(i64, @as(i32, std.math.maxInt(i32))))) {
            return Inheritance.number(i32, ((@as(i64, min_) +% (@as(i64, (Inheritance.jx(Inheritance.call(self, "Random", .{ (Inheritance.number(i32, choices) -% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_37))) *% stride))));
        }
        return Inheritance.number(i32, ((@as(i64, min_) +% (Inheritance.toInteger(i64, ((std.crypto.random.float(f64) * @as(f64, @floatFromInt(choices))))) *% stride))));
    }
    

    pub fn RandomFloat(self: *Self, range: f64) f32 {
        if ((range <= @as(f64, @floatFromInt(@as(i32, 0))))) {
            return @as(f32, @floatFromInt(@as(i32, 0)));
        }
        return Inheritance.call(self, "Random", .{ range });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn Random__double(self: *Self, range: f64) f32 {
        const JReturn_39 = f32;
        return ((@as(f32, @floatFromInt((Inheritance.jx((JavaRc.rd(self.randomFactory) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }).getAbsoluteNextInt(Inheritance.toInteger(i32, ((range * @as(f64, @floatFromInt(@as(i32, 1000)))))))) orelse return Inheritance.none(JReturn_39))))) / @as(f32, @floatFromInt(@as(i32, 1000))));
    }
    

    pub fn RandomFloatInRange__double_double(self: *Self, min_: f64, max_: f64) f32 {
        const JReturn_40 = f32;
        const next: f64 = ((max_ - min_));
        const nextF: f32 = (@as(f32, @floatCast(next)) * @as(f32, @floatFromInt(@as(i32, 1000))));
        const nextI: i32 = Inheritance.rounded(i32, nextF);
        const random: i32 = (Inheritance.jx((JavaRc.rd(self.randomFactory) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_40); }).getAbsoluteNextInt(nextI)) orelse return Inheritance.none(JReturn_40));
        const randomF: f32 = @as(f32, @floatFromInt(random));
        const result: f32 = (@as(f32, @floatCast(min_)) + ((randomF / @as(f32, @floatFromInt(@as(i32, 1000))))));
        return result;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn RandomFloatInRange__float_float(self: *Self, min_: f32, max_: f32) f32 {
        const JReturn_41 = f32;
        const nextF: f32 = (((max_ - min_)) * @as(f32, @floatFromInt(@as(i32, 1000))));
        const nextI: i32 = Inheritance.rounded(i32, nextF);
        const random: i32 = (Inheritance.jx((JavaRc.rd(self.randomFactory) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_41); }).getAbsoluteNextInt(nextI)) orelse return Inheritance.none(JReturn_41));
        const randomF: f32 = @as(f32, @floatFromInt(random));
        const result: f32 = (min_ + ((randomF / @as(f32, @floatFromInt(@as(i32, 1000))))));
        return result;
    }
    

    pub fn Variable__int(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn Variable__float(self: *Self, value: f32) f32 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn Variable__double(self: *Self, value: f64) f64 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn Variable__String(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    pub fn VariableString__String(self: *Self, string: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, string);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn VariableString__Any(self: *Self, anyType: ?Object) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Object.toString(Object.of(anyType)));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn VariableString__int(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    pub fn VariableChildCount__StringArray(self: *Self, array: []?*String) i32 {
        _ = &self;
        const JReturn_49 = i32;
        return (Inheritance.arrayLength(array) orelse return Inheritance.none(JReturn_49));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn VariableChildCount__intArray(self: *Self, array: []i32) i32 {
        _ = &self;
        const JReturn_50 = i32;
        return (Inheritance.arrayLength(array) orelse return Inheritance.none(JReturn_50));
    }
    

    pub fn GlobalVariable__String(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariable__float(self: *Self, value: f32) f32 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariable__long(self: *Self, value: i64) i64 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariable__int(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    pub fn GlobalVariableString__int(self: *Self, value: i32) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariableString__long(self: *Self, value: i64) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariableString__String(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    pub fn GlobalVariableChildCount__StringArray(self: *Self, array: []?*String) i32 {
        _ = &self;
        const JReturn_58 = i32;
        return (Inheritance.arrayLength(array) orelse return Inheritance.none(JReturn_58));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariableChildCount__intArray(self: *Self, array: []i32) i32 {
        _ = &self;
        const JReturn_59 = i32;
        return (Inheritance.arrayLength(array) orelse return Inheritance.none(JReturn_59));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVariableChildCount__longArray(self: *Self, array: []i64) i32 {
        _ = &self;
        const JReturn_60 = i32;
        return (Inheritance.arrayLength(array) orelse return Inheritance.none(JReturn_60));
    }
    

    pub fn GlobalVarToJSON__String(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVarToJSON__int(self: *Self, value: i32) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn GlobalVarToJSON__long(self: *Self, value: i64) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    pub fn ToJSONType(self: *Self, value: ?*GDStructure) i32 {
        _ = &self;
        const JReturn_64 = i32;
        return (value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).getJSONType();
    }
    

    pub fn ToJSON__GDStructure(self: *Self, value: ?*GDStructure) ?*String {
        _ = &self;
        const JReturn_65 = ?*String;
        return Inheritance.upcast(?*String, (value orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_65); }).toJSONAsString());
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToJSON__String(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToJSON__int(self: *Self, value: i32) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToJSON__long(self: *Self, value: i64) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    pub fn SceneInstancesCount(self: *Self, size: i32) i32 {
        _ = &self;
        return size;
    }
    

    pub fn MouseX(self: *Self) i32 {
        const JReturn_70 = i32;
        return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.gameGlobalsFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_70); }), "point").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_70); }), "getX", .{  });
    }
    

    pub fn MouseY(self: *Self) i32 {
        const JReturn_71 = i32;
        return Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((self.gameGlobalsFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_71); }), "point").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_71); }), "getY", .{  });
    }
    

    pub fn MouseX2(self: *Self, layer: ?*String, camera: i32) i32 {
        const JReturn_72 = i32;
        const zoom: f64 = (if ((Inheritance.jx(GDSceneGlobals.hasCurrent()) orelse return Inheritance.none(JReturn_72))) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "instructions").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).cameraZoom(layer)) orelse return Inheritance.none(JReturn_72)) else @as(f64, 1.0));
        const offset: i32 = ((Inheritance.jx(self.MouseX()) orelse return Inheritance.none(JReturn_72)) -% @divTrunc((Inheritance.jx(self.SceneWindowWidth()) orelse return Inheritance.none(JReturn_72)), @as(i32, 2)));
        return ((Inheritance.jx(self.CameraX2(layer, camera)) orelse return Inheritance.none(JReturn_72)) +% Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(offset)) / zoom))));
    }
    

    pub fn MouseY2(self: *Self, layer: ?*String, camera: i32) i32 {
        const JReturn_73 = i32;
        const zoom: f64 = (if ((Inheritance.jx(GDSceneGlobals.hasCurrent()) orelse return Inheritance.none(JReturn_73))) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "instructions").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).cameraZoom(layer)) orelse return Inheritance.none(JReturn_73)) else @as(f64, 1.0));
        const offset: i32 = ((Inheritance.jx(self.MouseY()) orelse return Inheritance.none(JReturn_73)) -% @divTrunc((Inheritance.jx(self.SceneWindowHeight()) orelse return Inheritance.none(JReturn_73)), @as(i32, 2)));
        return ((Inheritance.jx(self.CameraY(layer, camera)) orelse return Inheritance.none(JReturn_73)) +% Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(offset)) / zoom))));
    }
    

    pub fn CameraCenterX(self: *Self) i32 {
        return self.CameraX2(String.literal(""), 0);
    }
    

    pub fn CameraCenterY(self: *Self) i32 {
        return self.CameraY(String.literal(""), 0);
    }
    

    pub fn CameraCenterX1(self: *Self, layer: ?*String) i32 {
        return self.CameraX2(layer, 0);
    }
    

    pub fn CameraCenterY1(self: *Self, layer: ?*String) i32 {
        return self.CameraY(layer, 0);
    }
    

    pub fn CameraCenterX2(self: *Self, layer: ?*String, camera: i32) i32 {
        return self.CameraX2(layer, camera);
    }
    

    pub fn CameraCenterY2(self: *Self, layer: ?*String, camera: i32) i32 {
        return self.CameraY(layer, camera);
    }
    

    pub fn CameraX(self: *Self) i32 {
        return self.CameraX2(String.literal(""), 0);
    }
    

    pub fn CameraX2(self: *Self, layer: ?*String, camera: i32) i32 {
        _ = camera;
        const JReturn_81 = i32;
        return (((if ((Inheritance.jx(GDSceneGlobals.hasCurrent()) orelse return Inheritance.none(JReturn_81))) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_81)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_81); }), "instructions").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_81); }).cameraLeft(layer)) orelse return Inheritance.none(JReturn_81)) else @as(i32, 0))) +% @divTrunc((Inheritance.jx(self.SceneWindowWidth()) orelse return Inheritance.none(JReturn_81)), @as(i32, 2)));
    }
    

    pub fn CameraY(self: *Self, layer: ?*String, camera: i32) i32 {
        _ = camera;
        const JReturn_82 = i32;
        return (((if ((Inheritance.jx(GDSceneGlobals.hasCurrent()) orelse return Inheritance.none(JReturn_82))) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_82)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_82); }), "instructions").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_82); }).cameraTop(layer)) orelse return Inheritance.none(JReturn_82)) else @as(i32, 0))) +% @divTrunc((Inheritance.jx(self.SceneWindowHeight()) orelse return Inheritance.none(JReturn_82)), @as(i32, 2)));
    }
    

    pub fn CameraWidth(self: *Self) i32 {
        return self.CameraWidth2(String.literal(""), 0);
    }
    

    pub fn CameraHeight(self: *Self) i32 {
        return self.CameraHeight2(String.literal(""), 0);
    }
    

    pub fn CameraWidth2(self: *Self, layer: ?*String, camera: i32) i32 {
        _ = layer;
        _ = camera;
        return self.SceneWindowWidth();
    }
    

    pub fn CameraHeight2(self: *Self, layer: ?*String, camera: i32) i32 {
        _ = layer;
        _ = camera;
        return self.SceneWindowHeight();
    }
    

    pub fn TimerElapsedTime(self: *Self, timeDelayHelper: ?*TimeDelayHelper) i64 {
        const JReturn_87 = i64;
        return @divTrunc((Inheritance.jx((timeDelayHelper orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_87); }).getElapsed(Inheritance.fieldPointer((self.globalsGameTickTimeDelayHelper orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_87); }), "lastStartTime").*)) orelse return Inheritance.none(JReturn_87)), @as(i64, 1000));
    }
    

    pub fn GetArgumentAsNumber(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    pub fn trunc(self: *Self, value: f64) i32 {
        _ = &self;
        return Inheritance.toInteger(i32, value);
    }
    

    pub fn floor__int(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn floor__long(self: *Self, value: i64) f32 {
        _ = &self;
        return @as(f32, @floatFromInt(value));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn floor__float(self: *Self, value: f32) f32 {
        _ = &self;
        return @as(f32, @floatCast(@floor(@as(f64, @floatCast(value)))));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn floor__double(self: *Self, value: f64) i32 {
        _ = &self;
        return Inheritance.toInteger(i32, @floor(value));
    }
    

    pub fn mod__double_double(self: *Self, value: f64, mod_: f64) f32 {
        _ = &self;
        return @as(f32, @floatCast((Inheritance.floatRemainder(f64, value, mod_))));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn mod__int_int(self: *Self, value: i32, mod_: i32) i32 {
        _ = &self;
        const JReturn_95 = i32;
        return (Inheritance.remainder(i32, value, mod_) orelse return Inheritance.none(JReturn_95));
    }
    

    pub fn XFromAngleAndDistance(self: *Self, degrees: f64, distance: f64) f64 {
        _ = &self;
        return (distance * @cos(std.math.degreesToRadians(degrees)));
    }
    

    pub fn YFromAngleAndDistance(self: *Self, degrees: f64, distance: f64) f64 {
        _ = &self;
        return (distance * @sin(std.math.degreesToRadians(degrees)));
    }
    

    pub fn AngleDifference(self: *Self, first: f64, second: f64) f64 {
        _ = &self;
        return Inheritance.callStatic(Math, "IEEEremainder", .{ (first - second), 360.0 });
    }
    

    pub fn AngleBetweenPositions(self: *Self, x1: f64, y1: f64, x2: f64, y2: f64) f64 {
        _ = &self;
        return std.math.radiansToDegrees(std.math.atan2((y2 - y1), (x2 - x1)));
    }
    

    pub fn clamp(self: *Self, value: i32, minimum: i32, maximum: i32) i32 {
        _ = &self;
        return Inheritance.smaller(i32, maximum, Inheritance.larger(i32, minimum, value));
    }
    

    pub fn round__int(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn round__long(self: *Self, value: i64) i64 {
        _ = &self;
        return value;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn round__double(self: *Self, value: f64) i64 {
        _ = &self;
        return Inheritance.rounded(i64, value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn round__float(self: *Self, value: f32) f32 {
        _ = &self;
        return @as(f32, @floatFromInt(Inheritance.rounded(i32, value)));
    }
    

    pub fn abs__int(self: *Self, value: i32) i32 {
        _ = &self;
        return Inheritance.abs(value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn abs__double(self: *Self, value: f64) f64 {
        _ = &self;
        return Inheritance.abs(value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn abs__float(self: *Self, value: f32) f32 {
        _ = &self;
        return Inheritance.abs(value);
    }
    

    pub fn log2(self: *Self, value: i32) f64 {
        _ = &self;
        return @log(@as(f64, @floatFromInt(value)));
    }
    

    pub fn sqrt(self: *Self, value: f64) f64 {
        _ = &self;
        return @sqrt(value);
    }
    

    pub fn sin(self: *Self, angle: f64) f64 {
        _ = &self;
        return @sin(angle);
    }
    

    pub fn cos(self: *Self, angle: f64) f64 {
        _ = &self;
        return @cos(angle);
    }
    

    pub fn min__double_double(self: *Self, first: f64, second: f64) f64 {
        _ = &self;
        return Inheritance.smaller(f64, first, second);
    }
    

    pub fn max__double_double(self: *Self, first: f64, second: f64) f64 {
        _ = &self;
        return Inheritance.larger(f64, first, second);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn min__int_int(self: *Self, min_: i32, max_: i32) i32 {
        _ = &self;
        return Inheritance.smaller(i32, min_, max_);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn max__int_int(self: *Self, min_: i32, max_: i32) i32 {
        _ = &self;
        return Inheritance.larger(i32, min_, max_);
    }
    

    pub fn ceil(self: *Self, value: f64) i32 {
        _ = &self;
        return Inheritance.toInteger(i32, @ceil(value));
    }
    

    pub fn ToRad(self: *Self, angdeg: f64) f64 {
        _ = &self;
        return angdeg;
    }
    

    pub fn Time(self: *Self, field: ?*String) i64 {
        _ = &self;
        const JReturn_118 = i64;
        const now: ?*Date = (Inheritance.jx(Date.create()) orelse return Inheritance.none(JReturn_118));
        {
            const jselector_119 = field;
            const jcase_119: usize = if (Object.equals(Object.of(jselector_119), String.literal("timestamp"))) 0 else if (Object.equals(Object.of(jselector_119), String.literal("hour"))) 1 else if (Object.equals(Object.of(jselector_119), String.literal("min"))) 2 else if (Object.equals(Object.of(jselector_119), String.literal("sec"))) 3 else if (Object.equals(Object.of(jselector_119), String.literal("mday"))) 4 else if (Object.equals(Object.of(jselector_119), String.literal("mon"))) 5 else if (Object.equals(Object.of(jselector_119), String.literal("year"))) 6 else if (Object.equals(Object.of(jselector_119), String.literal("wday"))) 7 else if (Object.equals(Object.of(jselector_119), String.literal("yday"))) 8 else 9;
            if (jcase_119 == 0) {
                return Inheritance.call((now orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_118); }), "getTime", .{  });
            }
            if (jcase_119 == 1) {
                return @as(i64, Inheritance.call((now orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_118); }), "getHours", .{  }));
            }
            if (jcase_119 == 2) {
                return @as(i64, Inheritance.call((now orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_118); }), "getMinutes", .{  }));
            }
            if (jcase_119 == 3) {
                return @as(i64, Inheritance.call((now orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_118); }), "getSeconds", .{  }));
            }
            if (jcase_119 == 4) {
                return @as(i64, Inheritance.call((now orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_118); }), "getDate", .{  }));
            }
            if (jcase_119 == 5) {
                return @as(i64, Inheritance.call((now orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_118); }), "getMonth", .{  }));
            }
            if (jcase_119 == 6) {
                return @as(i64, Inheritance.call((now orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_118); }), "getYear", .{  }));
            }
            if (jcase_119 == 7) {
                return @as(i64, Inheritance.call((now orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_118); }), "getDay", .{  }));
            }
            if (jcase_119 == 8) {
                return @divTrunc((((Inheritance.jx(Inheritance.call((now orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_118); }), "getTime", .{  })) orelse return Inheritance.none(JReturn_118)) -% (Inheritance.jx((Inheritance.jx(Inheritance.callStatic(Date, "create3", .{ (Inheritance.jx(Inheritance.call((now orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_118); }), "getYear", .{  })) orelse return Inheritance.none(JReturn_118)), 0, 0 })) orelse return Inheritance.none(JReturn_118)).getTime()) orelse return Inheritance.none(JReturn_118)))), @as(i64, @as(i64, 86400000)));
            }
            if (jcase_119 == 9) {
                return 0;
            }
            unreachable;
        }
    }
    

    pub fn TimeFromStart(self: *Self) i64 {
        const JReturn_120 = i64;
        return @divTrunc((Inheritance.jx((JavaRc.rd(self.globalsGameTickTimeDelayHelper) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_120); }).getTimeFromStart()) orelse return Inheritance.none(JReturn_120)), @as(i64, 100));
    }
    

    pub fn NewLine(self: *Self) ?*String {
        const JReturn_121 = ?*String;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer((self.commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_121); }), "NEW_LINE").*)));
    }
    

    pub fn LastTouchId(self: *Self) i32 {
        _ = &self;
        return 0;
    }
    

    pub fn LastEndedTouchId(self: *Self) i32 {
        _ = &self;
        return 0;
    }
    

    pub fn StartedTouchCount(self: *Self) i32 {
        _ = &self;
        const JReturn_124 = i32;
        return (JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_124)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_124); }), "instructions").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_124); }).startedTouches();
    }
    

    pub fn StartedTouchId(self: *Self, index: i32) i32 {
        _ = &self;
        const JReturn_125 = i32;
        return (JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_125)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_125); }), "instructions").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_125); }).startedId(index);
    }
    

    pub fn TouchX(self: *Self, touchId: i32) i32 {
        _ = &self;
        const JReturn_126 = i32;
        return (JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_126)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_126); }), "instructions").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_126); }).touchCoordinate(touchId, true);
    }
    

    pub fn TouchY(self: *Self, touchId: i32) i32 {
        _ = &self;
        const JReturn_127 = i32;
        return (JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_127)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_127); }), "instructions").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_127); }).touchCoordinate(touchId, false);
    }
    

    pub fn TouchX3(self: *Self, touchId: i32, name: ?*String, unknown: i32) i32 {
        _ = unknown;
        const JReturn_128 = i32;
        return ((Inheritance.jx(self.TouchX(touchId)) orelse return Inheritance.none(JReturn_128)) +% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_128)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_128); }), "instructions").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_128); }).cameraLeft(name)) orelse return Inheritance.none(JReturn_128)));
    }
    

    pub fn TouchY3(self: *Self, touchId: i32, name: ?*String, unknown: i32) i32 {
        _ = unknown;
        const JReturn_129 = i32;
        return ((Inheritance.jx(self.TouchY(touchId)) orelse return Inheritance.none(JReturn_129)) +% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GDSceneGlobals.current()) orelse return Inheritance.none(JReturn_129)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_129); }), "instructions").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_129); }).cameraTop(name)) orelse return Inheritance.none(JReturn_129)));
    }
    

    pub fn ToNumber(self: *Self, string: ?*String) f32 {
        _ = &self;
        return @import("java/lang/Float.zig").Float.parseJava(string, 10);
    }
    

    pub fn StrLength(self: *Self, string: ?*String) i32 {
        _ = &self;
        const JReturn_131 = i32;
        return Inheritance.call((string orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_131); }), "length", .{  });
    }
    

    pub fn StrFind(self: *Self, string: ?*String, key: ?*String) i32 {
        _ = &self;
        const JReturn_132 = i32;
        return Inheritance.call((string orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_132); }), "indexOf", .{ key });
    }
    

    pub fn StrReplaceAll(self: *Self, string: ?*String, find: ?*String, replace: ?*String) ?*String {
        _ = &self;
        const JReturn_133 = ?*String;
        return Inheritance.upcast(?*String, Inheritance.call((string orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_133); }), "replace", .{ find, replace }));
    }
    

    pub fn SubStr(self: *Self, string: ?*String, startIndex: i32, endIndex: i32) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, string.?.substring2(startIndex, endIndex));
    }
    

    pub fn ToString__String(self: *Self, value: ?*String) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, value);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToString__int(self: *Self, value: i32) ?*String {
        const JReturn_136 = ?*String;
        if (((Inheritance.jx(Inheritance.call(self, "abs", .{ value })) orelse return Inheritance.none(JReturn_136)) > @as(i32, 499))) {
            return Inheritance.upcast(?*String, String.valueOf(value));
        } else {
            return Inheritance.upcast(?*String, (JavaRc.rd(self.smallIntegerSingletonFactory) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_136); }).getString(value));
        }
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToString__long(self: *Self, value: i64) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    pub fn LargeNumberToString__long(self: *Self, value: i64) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(value));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn LargeNumberToString__float(self: *Self, value: f32) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, String.valueOf(Inheritance.toInteger(i64, value)));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn ToString__float(self: *Self, value: f32) ?*String {
        const JReturn_140 = ?*String;
        _ = (Inheritance.jx(jcall_N85695: { const jcall_N85695_jo = JavaRc.rd(self.fStringMaker); const jcall_N85695_ja = .{ 0, (Inheritance.jx((JavaRc.rd(self.fStringMaker) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_140); }).length()) orelse return Inheritance.none(JReturn_140)) }; break :jcall_N85695 (jcall_N85695_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_140); }).delete(jcall_N85695_ja[0], jcall_N85695_ja[1]); }) orelse return Inheritance.none(JReturn_140));
        return Inheritance.upcast(?*String, Object.toString(Object.of((Inheritance.jx((JavaRc.rd(self.fStringMaker) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_140); }).appendfloat(value)) orelse return Inheritance.none(JReturn_140)))));
    }
    

    pub fn ToNotString(self: *Self, value: i32) i32 {
        _ = &self;
        return value;
    }
};

