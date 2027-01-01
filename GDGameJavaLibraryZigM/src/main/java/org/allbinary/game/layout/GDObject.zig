//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const GDBehavior = @import("org/allbinary/game/layer/behavior/GDBehavior.zig").GDBehavior;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const GraphicsStrings = @import("org/allbinary/graphics/GraphicsStrings.zig").GraphicsStrings;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const NoDecimalTrigTable = @import("org/allbinary/math/NoDecimalTrigTable.zig").NoDecimalTrigTable;
const PositionStrings = @import("org/allbinary/math/PositionStrings.zig").PositionStrings;
const CommonLabels = @import("org/allbinary/string/CommonLabels.zig").CommonLabels;
const BaseOffsetBehavior = @import("org/allbinary/game/layout/BaseOffsetBehavior.zig").BaseOffsetBehavior;
const GDInitialVariables = @import("org/allbinary/game/layout/GDInitialVariables.zig").GDInitialVariables;
const GDObjectStrings = @import("org/allbinary/game/layout/GDObjectStrings.zig").GDObjectStrings;
const GDTurret = @import("org/allbinary/game/layout/GDTurret.zig").GDTurret;
const GDVideoTimeline = @import("org/allbinary/game/layout/GDVideoTimeline.zig").GDVideoTimeline;
const OffsetBehavior = @import("org/allbinary/game/layout/OffsetBehavior.zig").OffsetBehavior;
const System = @import("java/lang/System.zig").System;
const Double = @import("java/lang/Double.zig").Double;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const Math = @import("java/lang/Math.zig").Math;

pub const GDObject = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDObject";
    pub const java_numeric_methods = .{ .{ "X2", "X2" }, .{ "Y2", "Y2" }, };
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    noDecimalTrigTable: ?*NoDecimalTrigTable = null,
    initialVariables: ?*GDInitialVariables = null,
    name: ?*String = null,
    @"type": ?*String = null,
    behaviorArray: []?*GDBehavior = &.{},
    isBehaviorEnabledArray: []bool = &.{},
    hasBehaviorArray: []bool = &.{},
    offsetBehavior: ?*BaseOffsetBehavior = null,
    xP: i32 = 0,
    yP: i32 = 0,
    zOrder: i32 = 0,
    placementDepthBase: i32 = 0,
    gdLayerName: ?*String = null,
    sharedFrame: []?*GDWorldImage = &.{},
    rotationP: f32 = 0.0,
    rotationZP: f32 = 0.0,
    angleP: i16 = 0,
    movement_angle: i32 = 0,
    scaleX: f32 = 0.0,
    scaleY: f32 = 0.0,
    initScaleX: f32 = 0.0,
    initScaleY: f32 = 0.0,
    customScale: f32 = 0.0,
    maskAnchorX: f64 = 0.0,
    maskAnchorY: f64 = 0.0,
    animation: i32 = 0,
    video: ?*GDVideoTimeline = null,
    turrets: []?*GDTurret = &.{},
    timeScale: f32 = 0.0,
    animationMixingDuration: f32 = 0.0,
    opacity: f32 = 0.0,
    basicColor: ?*BasicColor = null,
    widthAtInitialScale: i32 = 0,
    heightAtInitialScale: i32 = 0,
    width: i32 = 0,
    height: i32 = 0,
    halfWidth: i32 = 0,
    halfHeight: i32 = 0,
    updateSinceSetAngle: bool = false,
    forceAngle: i32 = 0,
    remainderX: f64 = 0.0,
    remainderY: f64 = 0.0,
    centeredParts: [][]f64 = &.{},
    animationParts: [][][]f64 = &.{},
    orbitSurface: bool = false,
    boxOriginX: f64 = 0.0,
    boxOriginY: f64 = 0.0,
    centerAtOrigin: bool = false,
    offsetX: f32 = 0.0,
    offsetY: f32 = 0.0,
    pub var NO_SHARED_FRAME: []?*GDWorldImage = &.{};
    pub var NO_TURRETS: []?*GDTurret = &.{};
    pub var NO_PARTS: [][]f64 = &.{};
    pub var NO_ANIMATION_PARTS: [][][]f64 = &.{};

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NO_SHARED_FRAME, array_N66793: { const array_N66793_array = Inheritance.allocateArray(?*GDWorldImage, @intCast(0)) catch unreachable; @memset(array_N66793_array, null); break :array_N66793 array_N66793_array; });
        JavaRc.store(&NO_TURRETS, array_N67308: { const array_N67308_array = Inheritance.allocateArray(?*GDTurret, @intCast(0)) catch unreachable; @memset(array_N67308_array, null); break :array_N67308 array_N67308_array; });
        JavaRc.store(&NO_PARTS, array_N73643: { const array_N73643_array = Inheritance.allocateArray([]f64, @intCast(0)) catch unreachable; @memset(array_N73643_array, &.{}); break :array_N73643 array_N73643_array; });
        JavaRc.store(&NO_ANIMATION_PARTS, array_N73767: { const array_N73767_array = Inheritance.allocateArray([][]f64, @intCast(0)) catch unreachable; @memset(array_N73767_array, &.{}); break :array_N73767 array_N73767_array; });
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layout.GDObject");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layout.GDObject");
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
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.noDecimalTrigTable, Inheritance.upcast(?*NoDecimalTrigTable, (Inheritance.jx(NoDecimalTrigTable.getInstance()) orelse return)));
        JavaRc.store(&this.initialVariables, Inheritance.upcast(?*GDInitialVariables, (Inheritance.jx(GDInitialVariables.getInstance()) orelse return)));
        
        
        JavaRc.store(&this.behaviorArray, array_N66396: { const array_N66396_array = Inheritance.allocateArray(?*GDBehavior, (Inheritance.arraySize(Inheritance.fieldPointer(((Inheritance.jx(GDBehaviorUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "MAX").*) orelse return)) catch unreachable; @memset(array_N66396_array, null); break :array_N66396 array_N66396_array; });
        JavaRc.store(&this.isBehaviorEnabledArray, array_N66495: { const array_N66495_array = Inheritance.allocateArray(bool, @intCast(10)) catch unreachable; @memset(array_N66495_array, false); break :array_N66495 array_N66495_array; });
        JavaRc.store(&this.hasBehaviorArray, array_N66557: { const array_N66557_array = Inheritance.allocateArray(bool, @intCast(10)) catch unreachable; @memset(array_N66557_array, false); break :array_N66557 array_N66557_array; });
        
        
        
        
        
        JavaRc.store(&this.gdLayerName, String.literal(""));
        JavaRc.store(&this.sharedFrame, GDObject.NO_SHARED_FRAME);
        
        
        
        
        this.scaleX = @as(f32, 1.0);
        this.scaleY = @as(f32, 1.0);
        this.initScaleX = @as(f32, 1.0);
        this.initScaleY = @as(f32, 1.0);
        this.customScale = @as(f32, 1.0);
        
        
        
        JavaRc.store(&this.video, Inheritance.upcast(?*GDVideoTimeline, (jclinit_N67251: { if (Inheritance.initialize(GDVideoTimeline)) return; break :jclinit_N67251 Inheritance.Declaring(GDVideoTimeline, "EMPTY").EMPTY; })));
        JavaRc.store(&this.turrets, GDObject.NO_TURRETS);
        this.timeScale = @as(f32, 1.0);
        
        this.opacity = @as(f32, @floatFromInt(@as(i32, 255)));
        JavaRc.store(&this.basicColor, Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "NULL_COLOR").*));
        
        
        
        
        
        
        
        this.forceAngle = 0;
        
        
        JavaRc.store(&this.centeredParts, GDObject.NO_PARTS);
        JavaRc.store(&this.animationParts, GDObject.NO_ANIMATION_PARTS);
        
        
        
        
        this.offsetX = (Inheritance.jx(((Inheritance.jx(GDConfig.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getInverseScale()) orelse return);
        this.offsetY = @as(f32, 1.00);
    }
    

    pub fn configureTurret(self: *Self, name: ?*String, minimum: f64, maximum: f64, speedMax: f64, acceleration: f64, deceleration: f64, rotate: bool) void {
        const configured: []?*GDTurret = array_N67439: { const array_N67439_array = Inheritance.allocateArray(?*GDTurret, (Inheritance.arraySize(((Inheritance.arrayLength(self.turrets) orelse return) +% @as(i32, 1))) orelse return)) catch unreachable; @memset(array_N67439_array, null); break :array_N67439 array_N67439_array; };
        _ = (Inheritance.jx(Inheritance.arraycopy(JavaRc.rd(self.turrets), 0, configured, 0, (Inheritance.arrayLength(self.turrets) orelse return))) orelse return);
        _ = value_N67614: { const value_N67614_ja = configured; const value_N67614_ji = (Inheritance.arrayLength(self.turrets) orelse return); const value_N67614_jv = Inheritance.upcast(@TypeOf(value_N67614_ja[0]), Inheritance.upcast(@TypeOf((Inheritance.at(configured, (Inheritance.arrayLength(self.turrets) orelse return)) orelse return).*), (Inheritance.jx(GDTurret.create7(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)) orelse return))); JavaRc.store(&(Inheritance.at(value_N67614_ja, value_N67614_ji) orelse return).*, value_N67614_jv); break :value_N67614 {}; };
        JavaRc.store(&self.turrets, configured);
    }
    

    pub fn turret(self: *Self, name: ?*String) ?*GDTurret {
        const JReturn_2 = ?*GDTurret;
        for ((Inheritance.notNull(JavaRc.rd(self.turrets)) orelse return Inheritance.none(JReturn_2))) |turret_| {
            const jrcl_N67967 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67967);
            _ = JavaRc.rd(turret_);
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((turret_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "name").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "equals", .{ name })) orelse return Inheritance.none(JReturn_2))) {
                return JavaRc.hold(jrcl_N67967 - 1, Inheritance.upcast(?*GDTurret, turret_));
            }
        }
        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.plus(String.literal("Unknown turret "), name) })) orelse return Inheritance.none(JReturn_2))); return Inheritance.none(JReturn_2); }
    }
    

    pub fn configureClip(self: *Self, frames: i32, strip: i32, rate: f64, loop: bool, volume: f64) void {
        JavaRc.store(&self.video, (Inheritance.jx(GDVideoTimeline.create5(frames, strip, rate, loop, volume)) orelse return));
    }
    

    pub fn create4(width: i32, height: i32, name: ?*String, @"type": ?*String) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit4(width, height, name, @"type");
        return this;
    }

    pub fn jinit4(this: *Self, width: i32, height: i32, name: ?*String, @"type": ?*String) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.name, name);
        JavaRc.store(&this.@"type", @"type");
        _ = (Inheritance.jx(this.updateSize(width, height)) orelse return);
        const features: ?*Features = Inheritance.upcast(?*Features, (Inheritance.jx(Features.getInstance()) orelse return));
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, (Inheritance.jx(OpenGLFeatureFactory.getInstance()) orelse return));
        if (((Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); return; }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((openGLFeatureFactory orelse { Inheritance.raiseNull(); return; }), "OPENGL_2D_AND_3D").*) })) orelse return) or (Inheritance.jx(Inheritance.call((features orelse { Inheritance.raiseNull(); return; }), "isFeature", .{ JavaRc.rd(Inheritance.fieldPointer((openGLFeatureFactory orelse { Inheritance.raiseNull(); return; }), "OPENGL_3D").*) })) orelse return))) {
            JavaRc.store(&this.offsetBehavior, Inheritance.upcast(@TypeOf(this.offsetBehavior), (Inheritance.jx(BaseOffsetBehavior.getInstance()) orelse return)));
        } else {
            JavaRc.store(&this.offsetBehavior, Inheritance.upcast(@TypeOf(this.offsetBehavior), (Inheritance.jx(OffsetBehavior.getInstance()) orelse return)));
        }
    }
    

    pub fn set__String_double_double_int(self: *Self, unknown: ?*String, x: f64, y: f64, zOrder: i32) void {
        _ = Inheritance.call(self, "set", .{ unknown, Inheritance.toInteger(i32, x), Inheritance.toInteger(i32, y), zOrder });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn set__String_int_int_int(self: *Self, unknown: ?*String, x: i32, y: i32, zOrder: i32) void {
        _ = unknown;
        self.xP = x;
        self.yP = y;
        self.remainderX = @as(f64, @floatFromInt(@as(i32, 0)));
        self.remainderY = @as(f64, @floatFromInt(@as(i32, 0)));
        self.zOrder = zOrder;
        self.placementDepthBase = 0;
    }
    

    pub fn updateScale(self: *Self, scaleX: f32, scaleY: f32) void {
        self.initScaleX = scaleX;
        self.initScaleY = scaleY;
        _ = self.updateSize(Inheritance.toInteger(i32, ((@as(f32, @floatFromInt(self.width)) * scaleX))), Inheritance.toInteger(i32, ((@as(f32, @floatFromInt(self.height)) * scaleY))));
    }
    

    pub fn updateSize(self: *Self, width: i32, height: i32) void {
        self.width = width;
        self.height = height;
        self.halfWidth = @divTrunc(width, @as(i32, 2));
        self.halfHeight = @divTrunc(height, @as(i32, 2));
    }
    

    pub fn hasEffect(self: *Self, name: ?*String) bool {
        _ = name;
        _ = &self;
        return false;
    }
    

    pub fn usesMultipleDirections(self: *Self) bool {
        _ = &self;
        return false;
    }
    

    pub fn Direction(self: *Self) i32 {
        return self.directionOrAngle();
    }
    

    pub fn Animation(self: *Self) i32 {
        return self.animation;
    }
    

    pub fn directionOrAngle(self: *Self) i32 {
        const JReturn_14 = i32;
        const angle: i32 = @as(i32, (Inheritance.jx(self.Angle()) orelse return Inheritance.none(JReturn_14)));
        if ((Inheritance.jx(self.usesMultipleDirections()) orelse return Inheritance.none(JReturn_14))) {
            const normalized: i32 = @rem((((@rem(angle, @as(i32, 360))) +% @as(i32, 360))), @as(i32, 360));
            return @rem((@divTrunc(((normalized +% @as(i32, 22))), @as(i32, 45))), @as(i32, 8));
        }
        return angle;
    }
    

    pub fn ForceAngle(self: *Self) i32 {
        return self.forceAngle;
    }
    

    pub fn animationFrameCount(self: *Self) i32 {
        _ = &self;
        return 0;
    }
    

    pub fn setAnimationByIndex(self: *Self, index: i32) bool {
        const JReturn_17 = bool;
        return Inheritance.call(self, "setAnimation", .{ (Inheritance.jx(Inheritance.call(self, "getAnimationFromIndex", .{ index })) orelse return Inheritance.none(JReturn_17)) });
    }
    

    pub fn getAnimationFromIndex(self: *Self, index: i32) ?*String {
        _ = index;
        _ = &self;
        const JReturn_18 = ?*String;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return Inheritance.none(JReturn_18)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "EMPTY_STRING").*)));
    }
    

    pub fn getAnimation(self: *Self, animationName: ?*String) ?*String {
        _ = animationName;
        _ = &self;
        const JReturn_19 = ?*String;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_19))); return Inheritance.none(JReturn_19); }
    }
    

    pub fn setAnimation(self: *Self, animationName: ?*String) bool {
        _ = animationName;
        _ = &self;
        return false;
    }
    

    pub fn Width(self: *Self, graphicsCanBeNull: ?*Graphics) i32 {
        _ = graphicsCanBeNull;
        return self.width;
    }
    

    pub fn Height(self: *Self, graphicsCanBeNull: ?*Graphics) i32 {
        _ = graphicsCanBeNull;
        return self.height;
    }
    

    pub fn addX(self: *Self, change: f64) void {
        self.remainderX = (self.remainderX + change);
        const delta: i32 = Inheritance.number(i32, Inheritance.rounded(i64, self.remainderX));
        self.remainderX = (self.remainderX - @as(f64, @floatFromInt(delta)));
        self.xP = (self.xP +% delta);
    }
    

    pub fn setX__double(self: *Self, x: f64) void {
        _ = Inheritance.call(self, "setX", .{ Inheritance.toInteger(i32, x) });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn setX__int(self: *Self, x: i32) void {
        self.xP = x;
    }
    

    pub fn addY(self: *Self, change: f64) void {
        self.remainderY = (self.remainderY + change);
        const delta: i32 = Inheritance.number(i32, Inheritance.rounded(i64, self.remainderY));
        self.remainderY = (self.remainderY - @as(f64, @floatFromInt(delta)));
        self.yP = (self.yP +% delta);
    }
    

    pub fn setY__double(self: *Self, y: f64) void {
        _ = Inheritance.call(self, "setY", .{ Inheritance.toInteger(i32, y) });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn setY__int(self: *Self, y: i32) void {
        self.yP = y;
    }
    

    pub fn X(self: *Self) i32 {
        return self.xP;
    }
    

    pub fn Y(self: *Self) i32 {
        return self.yP;
    }
    

    pub fn AngleToObject(self: *Self, other: ?*GDObject) i32 {
        const JReturn_31 = i32;
        return self.AngleToPosition((Inheritance.jx((other orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_31); }).CenterX()) orelse return Inheritance.none(JReturn_31)), (Inheritance.jx((other orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_31); }).CenterY()) orelse return Inheritance.none(JReturn_31)));
    }
    

    pub fn AngleToPosition(self: *Self, x: i32, y: i32) i32 {
        const JReturn_32 = i32;
        return Inheritance.number(i32, Inheritance.rounded(i64, std.math.radiansToDegrees(std.math.atan2(@as(f64, @floatFromInt((y -% (Inheritance.jx(self.CenterY()) orelse return Inheritance.none(JReturn_32))))), @as(f64, @floatFromInt((x -% (Inheritance.jx(self.CenterX()) orelse return Inheritance.none(JReturn_32)))))))));
    }
    

    pub fn BoundingBoxLeft(self: *Self) i32 {
        return self.X();
    }
    

    pub fn BoundingBoxBottom(self: *Self) i32 {
        return Inheritance.call(self, "Y2", .{  });
    }
    

    pub fn BoundingBoxTop(self: *Self) i32 {
        return self.Y();
    }
    

    pub fn XFromAngleAndDistance(self: *Self, degrees: f64, distance: f64) f64 {
        const JReturn_36 = f64;
        return (@as(f64, @floatFromInt((Inheritance.jx(self.CenterX()) orelse return Inheritance.none(JReturn_36)))) + (distance * @cos(std.math.degreesToRadians(degrees))));
    }
    

    pub fn YFromAngleAndDistance(self: *Self, degrees: f64, distance: f64) f64 {
        const JReturn_37 = f64;
        return (@as(f64, @floatFromInt((Inheritance.jx(self.CenterY()) orelse return Inheritance.none(JReturn_37)))) + (distance * @sin(std.math.degreesToRadians(degrees))));
    }
    

    pub fn BoundingBoxCenterX(self: *Self) i32 {
        return self.CenterX();
    }
    

    pub fn BoundingBoxCenterY(self: *Self) i32 {
        return self.CenterY();
    }
    

    pub fn BoundingBoxRight(self: *Self) i32 {
        return Inheritance.call(self, "X2", .{  });
    }
    

    pub fn ScaleX(self: *Self) f32 {
        return self.scaleX;
    }
    

    pub fn ScaleY(self: *Self) f32 {
        return self.scaleY;
    }
    

    pub fn collisionParts(self: *Self) [][]f64 {
        const JReturn_43 = [][]f64;
        return (if (((self.animation >= @as(i32, 0)) and (self.animation < (Inheritance.arrayLength(self.animationParts) orelse return Inheritance.none(JReturn_43))))) JavaRc.rd((Inheritance.at(JavaRc.rd(self.animationParts), self.animation) orelse return Inheritance.none(JReturn_43)).*) else JavaRc.rd(self.centeredParts));
    }
    

    pub fn intersectsCenteredParts(self: *Self, box: ?*GDObject) bool {
        const JReturn_44 = bool;
        if (((self.scaleX == @as(f32, @floatFromInt(@as(i32, 0)))) or (self.scaleY == @as(f32, @floatFromInt(@as(i32, 0)))))) {
            return false;
        }
        const cx: f64 = (((((@as(f64, @floatFromInt((Inheritance.jx((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).X()) orelse return Inheritance.none(JReturn_44)))) + (@as(f64, @floatFromInt((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).width)) * @as(f64, 0.5))) - ((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).boxOriginX * @as(f64, @floatCast(Inheritance.abs((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).scaleX))))) - @as(f64, @floatFromInt((Inheritance.jx(self.X()) orelse return Inheritance.none(JReturn_44)))))) / @as(f64, @floatCast(self.scaleX)));
        const cy: f64 = (((((@as(f64, @floatFromInt((Inheritance.jx((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).Y()) orelse return Inheritance.none(JReturn_44)))) + (@as(f64, @floatFromInt((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).height)) * @as(f64, 0.5))) - ((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).boxOriginY * @as(f64, @floatCast(Inheritance.abs((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).scaleY))))) - @as(f64, @floatFromInt((Inheritance.jx(self.Y()) orelse return Inheritance.none(JReturn_44)))))) / @as(f64, @floatCast(self.scaleY)));
        const halfWidth: f64 = Inheritance.abs(((@as(f64, @floatFromInt((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).width)) * @as(f64, 0.5)) / @as(f64, @floatCast(self.scaleX))));
        const halfHeight: f64 = Inheritance.abs(((@as(f64, @floatFromInt((box orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_44); }).height)) * @as(f64, 0.5)) / @as(f64, @floatCast(self.scaleY))));
        for ((Inheritance.notNull((Inheritance.jx(self.collisionParts()) orelse return Inheritance.none(JReturn_44))) orelse return Inheritance.none(JReturn_44))) |vertices| {
            _ = JavaRc.rd(vertices);
            var separated: bool = false;
            {
                var edge: i32 = -4;
                while ((edge < (Inheritance.arrayLength(vertices) orelse return Inheritance.none(JReturn_44)))) : (edge = (edge +% @as(i32, 2))) {
                const next: i32 = (if (((edge +% @as(i32, 2)) == (Inheritance.arrayLength(vertices) orelse return Inheritance.none(JReturn_44)))) @as(i32, 0) else (edge +% @as(i32, 2)));
                const nx: f64 = (if ((edge < @as(i32, 0))) @as(f64, @floatFromInt(((if ((edge == -4)) @as(i32, 1) else @as(i32, 0))))) else ((Inheritance.at(vertices, (next +% @as(i32, 1))) orelse return Inheritance.none(JReturn_44)).* - (Inheritance.at(vertices, (edge +% @as(i32, 1))) orelse return Inheritance.none(JReturn_44)).*));
                const ny: f64 = (if ((edge < @as(i32, 0))) @as(f64, @floatFromInt(((if ((edge == -2)) @as(i32, 1) else @as(i32, 0))))) else ((Inheritance.at(vertices, edge) orelse return Inheritance.none(JReturn_44)).* - (Inheritance.at(vertices, next) orelse return Inheritance.none(JReturn_44)).*));
                if (((nx == @as(f64, @floatFromInt(@as(i32, 0)))) and (ny == @as(f64, @floatFromInt(@as(i32, 0)))))) {
                    continue;
                }
                const radius: f64 = ((halfWidth * Inheritance.abs(nx)) + (halfHeight * Inheritance.abs(ny)));
                var min: f64 = Inheritance.number(f64, std.math.inf(f64));
                var max: f64 = Inheritance.number(f64, -std.math.inf(f64));
                {
                    var point: i32 = 0;
                    while ((point < (Inheritance.arrayLength(vertices) orelse return Inheritance.none(JReturn_44)))) : (point = (point +% @as(i32, 2))) {
                    const distance: f64 = (((((Inheritance.at(vertices, point) orelse return Inheritance.none(JReturn_44)).* - cx)) * nx) + ((((Inheritance.at(vertices, (point +% @as(i32, 1))) orelse return Inheritance.none(JReturn_44)).* - cy)) * ny));
                    min = Inheritance.smaller(f64, min, distance);
                    max = Inheritance.larger(f64, max, distance);
                    }
                }
                if (((min > radius) or (max < (-radius)))) {
                    separated = true;
                    break;
                }
                }
            }
            if (!separated) {
                return true;
            }
        }
        return false;
    }
    

    pub fn rotateAboutOrigin(self: *Self, originX: f64, originY: f64) void {
        self.centerAtOrigin = true;
        const radians: f64 = std.math.degreesToRadians(@as(f64, @floatFromInt((Inheritance.jx(self.Angle()) orelse return))));
        const cosine: f64 = @cos(radians);
        const sine: f64 = @sin(radians);
        const x: f64 = ((@as(f64, @floatFromInt(self.width)) * @as(f64, 0.5)) - originX);
        const y: f64 = ((@as(f64, @floatFromInt(self.height)) * @as(f64, 0.5)) - originY);
        self.boxOriginX = ((@as(f64, @floatFromInt(self.width)) * @as(f64, 0.5)) - (((x * cosine) - (y * sine))));
        self.boxOriginY = ((@as(f64, @floatFromInt(self.height)) * @as(f64, 0.5)) - (((x * sine) + (y * cosine))));
    }
    

    pub fn CenterX(self: *Self) i32 {
        const JReturn_49 = i32;
        return (if (self.centerAtOrigin) (Inheritance.jx(self.X()) orelse return Inheritance.none(JReturn_49)) else (((Inheritance.jx(self.X()) orelse return Inheritance.none(JReturn_49)) +% @divTrunc(self.width, @as(i32, 2))) -% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(self.width)) * self.maskAnchorX)))));
    }
    

    pub fn CenterY(self: *Self) i32 {
        const JReturn_50 = i32;
        return (if (self.centerAtOrigin) (Inheritance.jx(self.Y()) orelse return Inheritance.none(JReturn_50)) else (((Inheritance.jx(self.Y()) orelse return Inheritance.none(JReturn_50)) +% @divTrunc(self.height, @as(i32, 2))) -% Inheritance.toInteger(i32, ((@as(f64, @floatFromInt(self.height)) * self.maskAnchorY)))));
    }
    

    pub fn X2(self: *Self) i32 {
        return (self.xP +% self.width);
    }
    

    pub fn Y2(self: *Self) i32 {
        return (self.yP +% self.height);
    }
    

    pub fn PointX(self: *Self, point: ?*GPoint) i32 {
        const JReturn_53 = i32;
        var adjustedAngle: i32 = @as(i32, self.angleP);
        while ((adjustedAngle > @as(i32, 359))) {
            adjustedAngle = (adjustedAngle -% @as(i32, 360));
        }
        while ((adjustedAngle < @as(i32, 0))) {
            adjustedAngle = (adjustedAngle +% @as(i32, 360));
        }
        const x: i32 = (Inheritance.quotient(i32, Inheritance.number(i32, (((Inheritance.jx((JavaRc.rd(self.noDecimalTrigTable) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_53); }).cos(adjustedAngle)) orelse return Inheritance.none(JReturn_53)) *% @as(i64, ((((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_53); }), "getX", .{  })) orelse return Inheritance.none(JReturn_53)) -% self.halfWidth) -% (@divTrunc(self.halfWidth, @as(i32, 2))))))))), Inheritance.fieldPointer((self.noDecimalTrigTable orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_53); }), "SCALE").*) orelse return Inheritance.none(JReturn_53));
        return Inheritance.toInteger(i32, (((@as(f32, @floatFromInt(self.xP)) + ((@as(f32, @floatFromInt(x)) * self.offsetX))) + @as(f32, @floatFromInt((Inheritance.jx(Inheritance.call((JavaRc.rd(self.offsetBehavior) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_53); }), "PointX", .{ self.halfWidth })) orelse return Inheritance.none(JReturn_53)))))));
    }
    

    pub fn PointY(self: *Self, point: ?*GPoint) i32 {
        const JReturn_56 = i32;
        var adjustedAngle: i32 = @as(i32, self.angleP);
        while ((adjustedAngle > @as(i32, 359))) {
            adjustedAngle = (adjustedAngle -% @as(i32, 360));
        }
        while ((adjustedAngle < @as(i32, 0))) {
            adjustedAngle = (adjustedAngle +% @as(i32, 360));
        }
        if (((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }), "getX", .{  })) orelse return Inheritance.none(JReturn_56)) > self.halfWidth)) {
            const y: i32 = (Inheritance.quotient(i32, Inheritance.number(i32, (((Inheritance.jx((JavaRc.rd(self.noDecimalTrigTable) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }).sin(adjustedAngle)) orelse return Inheritance.none(JReturn_56)) *% @as(i64, (((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }), "getY", .{  })) orelse return Inheritance.none(JReturn_56)) -% (@divTrunc(self.halfHeight, @as(i32, 2))))))))), Inheritance.fieldPointer((self.noDecimalTrigTable orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }), "SCALE").*) orelse return Inheritance.none(JReturn_56));
            return Inheritance.toInteger(i32, (((@as(f32, @floatFromInt(self.yP)) + ((@as(f32, @floatFromInt(y)) * self.offsetY))) + @as(f32, @floatFromInt((Inheritance.jx(Inheritance.call((JavaRc.rd(self.offsetBehavior) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }), "PointY", .{ self.halfHeight })) orelse return Inheritance.none(JReturn_56)))))));
        } else {
            const y: i32 = (Inheritance.quotient(i32, Inheritance.number(i32, (((Inheritance.jx((JavaRc.rd(self.noDecimalTrigTable) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }).sin(adjustedAngle)) orelse return Inheritance.none(JReturn_56)) *% @as(i64, (-%(((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }), "getY", .{  })) orelse return Inheritance.none(JReturn_56)) -% (@divTrunc(self.halfHeight, @as(i32, 2)))))))))), Inheritance.fieldPointer((self.noDecimalTrigTable orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }), "SCALE").*) orelse return Inheritance.none(JReturn_56));
            return Inheritance.toInteger(i32, (((@as(f32, @floatFromInt(self.yP)) + ((@as(f32, @floatFromInt(y)) * self.offsetY))) + @as(f32, @floatFromInt((Inheritance.jx(Inheritance.call((JavaRc.rd(self.offsetBehavior) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }), "PointY", .{ self.halfHeight })) orelse return Inheritance.none(JReturn_56)))))));
        }
    }
    

    pub fn setAngle(self: *Self, angle: i16) void {
        self.angleP = angle;
    }
    

    pub fn setAngle2(self: *Self, angle: i16, gameLayer: ?*GDGameLayer) void {
        self.updateSinceSetAngle = false;
        var adjustedAngle: i16 = angle;
        while ((@as(i32, adjustedAngle) > @as(i32, 359))) {
            adjustedAngle = Inheritance.number(i16, (@as(i32, adjustedAngle) -% @as(i32, 360)));
        }
        while ((@as(i32, adjustedAngle) < @as(i32, 0))) {
            adjustedAngle = Inheritance.number(i16, (@as(i32, adjustedAngle) +% @as(i32, 360)));
        }
        const change: i16 = Inheritance.number(i16, ((@as(i32, adjustedAngle) -% @as(i32, self.angleP))));
        self.angleP = adjustedAngle;
        _ = (gameLayer orelse { Inheritance.raiseNull(); return; }).setRotation(change);
    }
    

    pub fn Angle1(self: *Self, gameLayer: ?*GDGameLayer) i16 {
        _ = gameLayer;
        return self.angleP;
    }
    

    pub fn Angle(self: *Self) i16 {
        return self.angleP;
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
    

    pub fn VariableChildCount__intArray(self: *Self, array: []i32) i32 {
        _ = &self;
        const JReturn_67 = i32;
        return (Inheritance.arrayLength(array) orelse return Inheritance.none(JReturn_67));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn VariableChildCount__StringArray(self: *Self, array: []?*String) i32 {
        _ = &self;
        const JReturn_68 = i32;
        return (Inheritance.arrayLength(array) orelse return Inheritance.none(JReturn_68));
    }
    

    pub fn ObjectName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, JavaRc.rd(self.name));
    }
    

    pub fn reset(self: *Self) void {
        _ = &self;
    }
    

    pub fn getBehavior(self: *Self, index: i32) ?*GDBehavior {
        const JReturn_71 = ?*GDBehavior;
        return Inheritance.upcast(?*GDBehavior, Inheritance.upcast(?*GDBehavior, Inheritance.cast(?*GDBehavior, JavaRc.rd((Inheritance.at(self.behaviorArray, index) orelse return Inheritance.none(JReturn_71)).*))));
    }
    

    pub fn toShortString(self: *Self) ?*String {
        const JReturn_72 = ?*String;
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, (Inheritance.jx(CommonSeps.getInstance()) orelse return Inheritance.none(JReturn_72)));
        const gdObjectStrings: ?*GDObjectStrings = Inheritance.upcast(?*GDObjectStrings, (Inheritance.jx(GDObjectStrings.getInstance()) orelse return Inheritance.none(JReturn_72)));
        const positionStrings: ?*PositionStrings = Inheritance.upcast(?*PositionStrings, (Inheritance.jx(PositionStrings.getInstance()) orelse return Inheritance.none(JReturn_72)));
        const commonLabels: ?*CommonLabels = Inheritance.upcast(?*CommonLabels, (Inheritance.jx(CommonLabels.getInstance()) orelse return Inheritance.none(JReturn_72)));
        const stringBuilder: ?*StringMaker = (Inheritance.jx(StringMaker.create()) orelse return Inheritance.none(JReturn_72));
        return Inheritance.upcast(?*String, Object.toString(Object.of((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(jcall_N81122: { const jcall_N81122_jo = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).append(JavaRc.rd(Inheritance.fieldPointer((gdObjectStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "GDOBJECT").*))) orelse return Inheritance.none(JReturn_72)); const jcall_N81122_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(CommonSeps.getInstance()) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "COLON").*) }; break :jcall_N81122 (jcall_N81122_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).append(jcall_N81122_ja[0]); }) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).append(JavaRc.rd(self.name))) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "SPACE").*))) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).append(JavaRc.rd(Inheritance.fieldPointer((positionStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "X_LABEL").*))) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).appendint(self.xP)) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).append(JavaRc.rd(Inheritance.fieldPointer((positionStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "Y_LABEL").*))) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).appendint(self.yP)) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).append(JavaRc.rd(Inheritance.fieldPointer((commonLabels orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "WIDTH_LABEL").*))) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).appendint(self.width)) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).append(JavaRc.rd(Inheritance.fieldPointer((commonLabels orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "HEIGHT_LABEL").*))) orelse return Inheritance.none(JReturn_72)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).appendint(self.height)) orelse return Inheritance.none(JReturn_72)))));
    }
    

    pub fn toString(self: *Self) ?*String {
        const JReturn_73 = ?*String;
        @setEvalBranchQuota(4984);
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, (Inheritance.jx(CommonSeps.getInstance()) orelse return Inheritance.none(JReturn_73)));
        const graphicsStrings: ?*GraphicsStrings = Inheritance.upcast(?*GraphicsStrings, (Inheritance.jx(GraphicsStrings.getInstance()) orelse return Inheritance.none(JReturn_73)));
        const positionStrings: ?*PositionStrings = Inheritance.upcast(?*PositionStrings, (Inheritance.jx(PositionStrings.getInstance()) orelse return Inheritance.none(JReturn_73)));
        const commonLabels: ?*CommonLabels = Inheritance.upcast(?*CommonLabels, (Inheritance.jx(CommonLabels.getInstance()) orelse return Inheritance.none(JReturn_73)));
        const gdObjectStrings: ?*GDObjectStrings = Inheritance.upcast(?*GDObjectStrings, (Inheritance.jx(GDObjectStrings.getInstance()) orelse return Inheritance.none(JReturn_73)));
        const stringBuilder: ?*StringMaker = (Inheritance.jx(StringMaker.create()) orelse return Inheritance.none(JReturn_73));
        return Inheritance.upcast(?*String, Object.toString(Object.of((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(jcall_N82434: { const jcall_N82434_jo = (Inheritance.jx(((Inheritance.jx(jcall_N82464: { const jcall_N82464_jo = (Inheritance.jx((stringBuilder orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((gdObjectStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "GDOBJECT").*))) orelse return Inheritance.none(JReturn_73)); const jcall_N82464_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(CommonSeps.getInstance()) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "COLON").*) }; break :jcall_N82464 (jcall_N82464_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(jcall_N82464_ja[0]); }) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(self.name))) orelse return Inheritance.none(JReturn_73)); const jcall_N82434_ja = .{ (Inheritance.jx(Object.hashCode(Object.of(self))) orelse return Inheritance.none(JReturn_73)) }; break :jcall_N82434 (jcall_N82434_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendint(jcall_N82434_ja[0]); }) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "SPACE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((positionStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "X_LABEL").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendint(self.xP)) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((positionStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "Y_LABEL").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendint(self.yP)) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "SPACE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((positionStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "Z_LABEL").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendint(self.zOrder)) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "SPACE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonLabels orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "WIDTH_LABEL").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendint(self.width)) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "SPACE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonLabels orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "HEIGHT_LABEL").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendint(self.height)) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "SPACE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonLabels orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "WIDTH_LABEL").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendint(self.halfWidth)) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "SPACE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonLabels orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "HEIGHT_LABEL").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendint(self.halfHeight)) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "SPACE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((graphicsStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "ANIMATION").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendint(self.animation)) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "SPACE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((graphicsStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "ANGLE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "COLON").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendint(@as(i32, self.angleP))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "SPACE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((graphicsStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "MOVEMENT_ANGLE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "COLON").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendint(self.movement_angle)) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "SPACE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((graphicsStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "ROTATION").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "COLON").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendfloat(self.rotationP)) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "SPACE").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((graphicsStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "OPACITY").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).append(JavaRc.rd(Inheritance.fieldPointer((commonSeps orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }), "COLON").*))) orelse return Inheritance.none(JReturn_73)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_73); }).appendfloat(self.opacity)) orelse return Inheritance.none(JReturn_73)))));
    }
};

