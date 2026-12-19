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
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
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
const OffsetBehavior = @import("org/allbinary/game/layout/OffsetBehavior.zig").OffsetBehavior;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDObject = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDObject";
    pub const java_numeric_methods = .{ .{ "X2", "X2" }, .{ "Y2", "Y2" }, };
    pub const java_virtual = true;
    jdynamic: ?Object = null,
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
    rotationP: f32 = 0.0,
    rotationZP: f32 = 0.0,
    angleP: i16 = 0,
    movement_angle: i32 = 0,
    scaleX: f32 = 0.0,
    scaleY: f32 = 0.0,
    initScaleX: f32 = 0.0,
    initScaleY: f32 = 0.0,
    customScale: f32 = 0.0,
    animation: i32 = 0,
    timeScale: f32 = 0.0,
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
    offsetX: f32 = 0.0,
    offsetY: f32 = 0.0,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.noDecimalTrigTable = Inheritance.upcast(?*NoDecimalTrigTable, NoDecimalTrigTable.getInstance());
        this.initialVariables = Inheritance.upcast(?*GDInitialVariables, GDInitialVariables.getInstance());
        
        
        this.behaviorArray = array_N66339: { const array_N66339_array = Inheritance.allocateArray(?*GDBehavior, @intCast(Inheritance.fieldPointer(GDBehaviorUtil.getInstance().?, "MAX").*)) catch unreachable; @memset(array_N66339_array, null); break :array_N66339 array_N66339_array; };
        this.isBehaviorEnabledArray = array_N66425: { const array_N66425_array = Inheritance.allocateArray(bool, @intCast(10)) catch unreachable; @memset(array_N66425_array, false); break :array_N66425 array_N66425_array; };
        this.hasBehaviorArray = array_N66483: { const array_N66483_array = Inheritance.allocateArray(bool, @intCast(10)) catch unreachable; @memset(array_N66483_array, false); break :array_N66483 array_N66483_array; };
        this.offsetBehavior = null;
        this.xP = 0;
        this.yP = 0;
        this.zOrder = 0;
        this.rotationP = 0.0;
        this.rotationZP = 0.0;
        this.angleP = 0;
        this.movement_angle = 0;
        this.scaleX = 1.0;
        this.scaleY = 1.0;
        this.initScaleX = 1.0;
        this.initScaleY = 1.0;
        this.customScale = 1.0;
        this.animation = 0;
        this.timeScale = 1.0;
        this.opacity = 255.0;
        this.basicColor = Inheritance.upcast(?*BasicColor, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "NULL_COLOR").*);
        this.widthAtInitialScale = 0;
        this.heightAtInitialScale = 0;
        this.width = 0;
        this.height = 0;
        this.halfWidth = 0;
        this.halfHeight = 0;
        this.updateSinceSetAngle = false;
        this.forceAngle = 0;
        this.offsetX = Inheritance.call(GDConfig.getInstance().?, "getInverseScale", .{  });
        this.offsetY = 1.00;
    }
    

    pub fn create4(width: i32, height: i32, name: ?*String, @"type": ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(width, height, name, @"type");
        return this;
    }

    pub fn jinit4(this: *Self, width: i32, height: i32, name: ?*String, @"type": ?*String) void {
        _ = &this;
        this.initFields();
        this.name = name;
        this.@"type" = @"type";
        _ = Inheritance.call(this, "updateSize", .{ width, height });
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, OpenGLFeatureFactory.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_2D_AND_3D").* }) or Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_3D").* })) {
            this.offsetBehavior = Inheritance.upcast(@TypeOf(this.offsetBehavior), BaseOffsetBehavior.getInstance());
        } else {
            this.offsetBehavior = Inheritance.upcast(@TypeOf(this.offsetBehavior), OffsetBehavior.getInstance());
        }
    }
    

    pub fn set(self: *Self, unknown: ?*String, x: i32, y: i32, zOrder: i32) void {
        _ = unknown;
        self.xP = x;
        self.yP = y;
        self.zOrder = zOrder;
    }
    

    pub fn updateScale(self: *Self, scaleX: f32, scaleY: f32) void {
        self.initScaleX = scaleX;
        self.initScaleY = scaleY;
        _ = Inheritance.call(self, "updateSize", .{ @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt(self.width))) * scaleX))), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt(self.height))) * scaleY))) });
    }
    

    pub fn updateSize(self: *Self, width: i32, height: i32) void {
        self.width = width;
        self.height = height;
        self.halfWidth = @divTrunc(width, 2);
        self.halfHeight = @divTrunc(height, 2);
    }
    

    pub fn ForceAngle(self: *Self) i32 {
        return self.forceAngle;
    }
    

    pub fn getAnimationFromIndex(self: *Self, index: i32) ?*String {
        _ = index;
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
    }
    

    pub fn getAnimation(self: *Self, animationName: ?*String) ?*String {
        _ = animationName;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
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
    

    pub fn setX__double(self: *Self, x: f64) void {
        _ = Inheritance.call(self, "setX", .{ @as(i32, @intFromFloat(x)) });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn setX__int(self: *Self, x: i32) void {
        self.xP = x;
    }
    

    pub fn setY__double(self: *Self, y: f64) void {
        _ = Inheritance.call(self, "setY", .{ @as(i32, @intFromFloat(y)) });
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
    

    pub fn X2(self: *Self) i32 {
        return self.xP + self.width;
    }
    

    pub fn Y2(self: *Self) i32 {
        return self.yP + self.height;
    }
    

    pub fn PointX(self: *Self, point: ?*GPoint) i32 {
        var adjustedAngle: i32 = Inheritance.number(i32, self.angleP);
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        const x: i32 = @divTrunc(Inheritance.number(i32, (Inheritance.arithmetic(.multiply, Inheritance.call(self.noDecimalTrigTable.?, "cos", .{ adjustedAngle }), (Inheritance.arithmetic(.subtract, Inheritance.arithmetic(.subtract, Inheritance.call(point.?, "getX", .{  }), self.halfWidth), (@divTrunc(self.halfWidth, 2))))))), Inheritance.fieldPointer(self.noDecimalTrigTable.?, "SCALE").*);
        return Inheritance.number(i32, (Inheritance.number(f32, @as(f32, @floatFromInt(self.xP))) + (Inheritance.number(f32, @as(f32, @floatFromInt(x))) * self.offsetX) + Inheritance.number(f32, Inheritance.call(self.offsetBehavior.?, "PointX", .{ self.halfWidth }))));
    }
    

    pub fn PointY(self: *Self, point: ?*GPoint) i32 {
        var adjustedAngle: i32 = Inheritance.number(i32, self.angleP);
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        if (Inheritance.arithmetic(.greater, Inheritance.call(point.?, "getX", .{  }), self.halfWidth)) {
            const y: i32 = @divTrunc(Inheritance.number(i32, (Inheritance.arithmetic(.multiply, Inheritance.call(self.noDecimalTrigTable.?, "sin", .{ adjustedAngle }), (Inheritance.arithmetic(.subtract, Inheritance.call(point.?, "getY", .{  }), (@divTrunc(self.halfHeight, 2))))))), Inheritance.fieldPointer(self.noDecimalTrigTable.?, "SCALE").*);
            return Inheritance.number(i32, (Inheritance.number(f32, @as(f32, @floatFromInt(self.yP))) + (Inheritance.number(f32, @as(f32, @floatFromInt(y))) * self.offsetY) + Inheritance.number(f32, Inheritance.call(self.offsetBehavior.?, "PointY", .{ self.halfHeight }))));
        } else {
            const y: i32 = @divTrunc(Inheritance.number(i32, (Inheritance.arithmetic(.multiply, Inheritance.call(self.noDecimalTrigTable.?, "sin", .{ adjustedAngle }), -(Inheritance.arithmetic(.subtract, Inheritance.call(point.?, "getY", .{  }), (@divTrunc(self.halfHeight, 2))))))), Inheritance.fieldPointer(self.noDecimalTrigTable.?, "SCALE").*);
            return Inheritance.number(i32, (Inheritance.number(f32, @as(f32, @floatFromInt(self.yP))) + (Inheritance.number(f32, @as(f32, @floatFromInt(y))) * self.offsetY) + Inheritance.number(f32, Inheritance.call(self.offsetBehavior.?, "PointY", .{ self.halfHeight }))));
        }
    }
    

    pub fn setAngle(self: *Self, angle: i16) void {
        self.angleP = angle;
    }
    

    pub fn setAngle2(self: *Self, angle: i16, gameLayer: ?*GDGameLayer) void {
        self.updateSinceSetAngle = false;
        var adjustedAngle: i16 = angle;
        while (Inheritance.number(i32, adjustedAngle) > 359) {
            adjustedAngle = Inheritance.number(i16, adjustedAngle - 360);
        }
        while (Inheritance.number(i32, adjustedAngle) < 0) {
            adjustedAngle = Inheritance.number(i16, adjustedAngle + 360);
        }
        self.angleP = adjustedAngle;
        _ = Inheritance.call(gameLayer.?, "setRotation", .{ adjustedAngle });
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
        return @as(i32, @intCast(array.len));
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn VariableChildCount__StringArray(self: *Self, array: []?*String) i32 {
        _ = &self;
        return @as(i32, @intCast(array.len));
    }
    

    pub fn ObjectName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, self.name);
    }
    

    pub fn reset(self: *Self) void {
        _ = &self;
    }
    

    pub fn getBehavior(self: *Self, index: i32) ?*GDBehavior {
        return Inheritance.upcast(?*GDBehavior, Inheritance.upcast(?*GDBehavior, Inheritance.cast(?*GDBehavior, self.behaviorArray[@intCast(index)])));
    }
    

    pub fn toShortString(self: *Self) ?*String {
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        const gdObjectStrings: ?*GDObjectStrings = Inheritance.upcast(?*GDObjectStrings, GDObjectStrings.getInstance());
        const positionStrings: ?*PositionStrings = Inheritance.upcast(?*PositionStrings, PositionStrings.getInstance());
        const commonLabels: ?*CommonLabels = Inheritance.upcast(?*CommonLabels, CommonLabels.getInstance());
        const stringBuilder: ?*StringMaker = StringMaker.create();
        return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(gdObjectStrings.?, "GDOBJECT").* }).?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "COLON").* }).?, "append", .{ self.name }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(positionStrings.?, "X_LABEL").* }).?, "appendint", .{ self.xP }).?, "append", .{ Inheritance.fieldPointer(positionStrings.?, "Y_LABEL").* }).?, "appendint", .{ self.yP }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "WIDTH_LABEL").* }).?, "appendint", .{ self.width }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "HEIGHT_LABEL").* }).?, "appendint", .{ self.height }))));
    }
    

    pub fn toString(self: *Self) ?*String {
        const commonSeps: ?*CommonSeps = Inheritance.upcast(?*CommonSeps, CommonSeps.getInstance());
        const graphicsStrings: ?*GraphicsStrings = Inheritance.upcast(?*GraphicsStrings, GraphicsStrings.getInstance());
        const positionStrings: ?*PositionStrings = Inheritance.upcast(?*PositionStrings, PositionStrings.getInstance());
        const commonLabels: ?*CommonLabels = Inheritance.upcast(?*CommonLabels, CommonLabels.getInstance());
        const gdObjectStrings: ?*GDObjectStrings = Inheritance.upcast(?*GDObjectStrings, GDObjectStrings.getInstance());
        const stringBuilder: ?*StringMaker = StringMaker.create();
        return Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(stringBuilder.?, "append", .{ Inheritance.fieldPointer(gdObjectStrings.?, "GDOBJECT").* }).?, "append", .{ Inheritance.fieldPointer(CommonSeps.getInstance().?, "COLON").* }).?, "append", .{ self.name }).?, "appendint", .{ Object.hashCode(Object.of(self)) }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(positionStrings.?, "X_LABEL").* }).?, "appendint", .{ self.xP }).?, "append", .{ Inheritance.fieldPointer(positionStrings.?, "Y_LABEL").* }).?, "appendint", .{ self.yP }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(positionStrings.?, "Z_LABEL").* }).?, "appendint", .{ self.zOrder }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "WIDTH_LABEL").* }).?, "appendint", .{ self.width }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "HEIGHT_LABEL").* }).?, "appendint", .{ self.height }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "WIDTH_LABEL").* }).?, "appendint", .{ self.halfWidth }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(commonLabels.?, "HEIGHT_LABEL").* }).?, "appendint", .{ self.halfHeight }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(graphicsStrings.?, "ANIMATION").* }).?, "appendint", .{ self.animation }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(graphicsStrings.?, "ANGLE").* }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* }).?, "appendint", .{ Inheritance.number(i32, self.angleP) }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(graphicsStrings.?, "MOVEMENT_ANGLE").* }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* }).?, "appendint", .{ self.movement_angle }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(graphicsStrings.?, "ROTATION").* }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* }).?, "appendfloat", .{ self.rotationP }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "SPACE").* }).?, "append", .{ Inheritance.fieldPointer(graphicsStrings.?, "OPACITY").* }).?, "append", .{ Inheritance.fieldPointer(commonSeps.?, "COLON").* }).?, "appendfloat", .{ self.opacity }))));
    }
};

