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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const GL = @import("javax/microedition/khronos/opengles/GL.zig").GL;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const NullGraphics = @import("javax/microedition/lcdui/NullGraphics.zig").NullGraphics;
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const NullIndexedAnimationFactory = @import("org/allbinary/animation/NullIndexedAnimationFactory.zig").NullIndexedAnimationFactory;
const RotationAnimation = @import("org/allbinary/animation/RotationAnimation.zig").RotationAnimation;
const TextChangeListener = @import("org/allbinary/animation/text/TextChangeListener.zig").TextChangeListener;
const Processor = @import("org/allbinary/canvas/Processor.zig").Processor;
const CombatBaseBehavior = @import("org/allbinary/game/combat/CombatBaseBehavior.zig").CombatBaseBehavior;
const DamageableBaseBehavior = @import("org/allbinary/game/combat/damage/DamageableBaseBehavior.zig").DamageableBaseBehavior;
const GDDestroyableSimpleBehavior = @import("org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.zig").GDDestroyableSimpleBehavior;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const MultiPlayerGameLayer = @import("org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.zig").MultiPlayerGameLayer;
const RemoteInfo = @import("org/allbinary/game/multiplayer/layer/RemoteInfo.zig").RemoteInfo;
const VelocityProperties = @import("org/allbinary/game/physics/velocity/VelocityProperties.zig").VelocityProperties;
const DragVelocityBehavior = @import("org/allbinary/game/physics/velocity/DragVelocityBehavior.zig").DragVelocityBehavior;
const VelocityBehaviorBase = @import("org/allbinary/game/physics/velocity/VelocityBehaviorBase.zig").VelocityBehaviorBase;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const OpenGLSurfaceChangedInterface = @import("org/allbinary/image/opengles/OpenGLSurfaceChangedInterface.zig").OpenGLSurfaceChangedInterface;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const ScaleFactorFactory = @import("org/allbinary/logic/math/ScaleFactorFactory.zig").ScaleFactorFactory;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const FrameUtil = @import("org/allbinary/math/FrameUtil.zig").FrameUtil;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const ViewPosition = @import("org/allbinary/view/ViewPosition.zig").ViewPosition;
const ViewPositionBase = @import("org/allbinary/view/ViewPositionBase.zig").ViewPositionBase;
const TextInterface = @import("org/allbinary/animation/text/TextInterface.zig").TextInterface;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDThreedBehavior = @import("org/allbinary/game/layer/GDThreedBehavior.zig").GDThreedBehavior;
const GDTwodBehavior = @import("org/allbinary/game/layer/GDTwodBehavior.zig").GDTwodBehavior;
const ResetAnimationBehavior = @import("org/allbinary/game/layer/ResetAnimationBehavior.zig").ResetAnimationBehavior;
const ResetRotationAnimationBehavior = @import("org/allbinary/game/layer/ResetRotationAnimationBehavior.zig").ResetRotationAnimationBehavior;
const ScalableBaseProcessor = @import("org/allbinary/game/layer/ScalableBaseProcessor.zig").ScalableBaseProcessor;
const ScalableProcessor = @import("org/allbinary/game/layer/ScalableProcessor.zig").ScalableProcessor;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDGameLayer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDGameLayer";
    base: MultiPlayerGameLayer = undefined,
    stringUtil: ?*StringUtil = null,
    frameUtil: ?*FrameUtil = null,
    scaleFactorFactory: ?*ScaleFactorFactory = null,
    SCALE_FACTOR: i32 = 0,
    SCALE_FACTOR2: i32 = 0,
    quarterWidth: i32 = 0,
    quarterHeight: i32 = 0,
    combatBaseBehaviorP: ?*CombatBaseBehavior = null,
    initIndexedAnimationInterfaceArrayP: []?*IndexedAnimation = &.{},
    indexedAnimationInterfaceArrayP: []?*IndexedAnimation = &.{},
    resetAnimationBehavior: ?*ResetAnimationBehavior = null,
    velocityInterface: ?*VelocityProperties = null,
    realX: i64 = 0,
    realY: i64 = 0,
    dimensionalBehavior: ?*GDTwodBehavior = null,
    gameLayerList: ?*BasicArrayList = null,
    gameLayerDestroyedList: ?*BasicArrayList = null,
    behaviorList: ?*BasicArrayList = null,
    rectangleArrayOfArrays: [][]?*Rectangle = &.{},
    linkedGDGameLayerList: ?*BasicArrayList = null,
    gdObject: ?*GDObject = null,
    primitiveDrawing: ?*Animation = null,
    scalableProcessor: ?*ScalableBaseProcessor = null,
    moveProcessor: ?*Processor = null,
    processor: ?*Processor = null,
    velocityBehavior: ?*VelocityBehaviorBase = null,
    textChangeListener: ?*TextChangeListener = null,
    const HACK_ANIMATION_NAME: ?*String = String.literal("ttack");

    fn initFields(this: *Self) void {
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.frameUtil = Inheritance.upcast(?*FrameUtil, FrameUtil.getInstance());
        this.scaleFactorFactory = Inheritance.upcast(?*ScaleFactorFactory, ScaleFactorFactory.getInstance());
        this.SCALE_FACTOR = Inheritance.fieldPointer(this.scaleFactorFactory.?, "DEFAULT_SCALE_FACTOR").*;
        this.SCALE_FACTOR2 = this.SCALE_FACTOR * 2;
        this.quarterWidth = Inheritance.arithmetic(.subtract, (Inheritance.call(this, "getHalfWidth", .{  }) >> @intCast(1)), 1);
        this.quarterHeight = Inheritance.arithmetic(.subtract, (Inheritance.call(this, "getHalfHeight", .{  }) >> @intCast(1)), 1);
        
        
        this.indexedAnimationInterfaceArrayP = (jclinit_N67124: { Inheritance.clinit(NullIndexedAnimationFactory); break :jclinit_N67124 Inheritance.Declaring(NullIndexedAnimationFactory, "NULL_INDEXED_ANIMATION_ARRAY").NULL_INDEXED_ANIMATION_ARRAY; });
        this.resetAnimationBehavior = null;
        
        this.realX = 0;
        this.realY = 0;
        
        
        
        
        
        this.linkedGDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        
        
        this.scalableProcessor = Inheritance.upcast(?*ScalableBaseProcessor, ScalableBaseProcessor.getInstance());
        this.moveProcessor = Inheritance.upcast(?*Processor, Inheritance.createInner(MoveProcessor, "create1", .{ this }, this));
        this.processor = this.moveProcessor;
        this.velocityBehavior = Inheritance.upcast(?*VelocityBehaviorBase, (jclinit_N68194: { Inheritance.clinit(DragVelocityBehavior); break :jclinit_N68194 DragVelocityBehavior.instance; }));
        this.textChangeListener = Inheritance.upcast(?*TextChangeListener, Inheritance.createInner(GDTextChangeListener, "create1", .{ this }, this));
    }
    

    pub fn create16(primitiveDrawing: ?*Animation, gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, behaviorList: ?*BasicArrayList, velocityInterface: ?*VelocityProperties, remoteInfo: ?*RemoteInfo, groupInterface: []?*Group, gdName: ?*String, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, viewPosition: ?*ViewPosition, gdObject: ?*GDObject, animationBehavior: ?*GDAnimationBehaviorBase, rotationAdjustment: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit16(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment);
        return this;
    }

    pub fn jinit16(this: *Self, primitiveDrawing: ?*Animation, gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, behaviorList: ?*BasicArrayList, velocityInterface: ?*VelocityProperties, remoteInfo: ?*RemoteInfo, groupInterface: []?*Group, gdName: ?*String, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, viewPosition: ?*ViewPosition, gdObject: ?*GDObject, animationBehavior: ?*GDAnimationBehaviorBase, rotationAdjustment: bool) void {
        _ = &this;
        _ = proceduralAnimationInterfaceFactoryInterfaceArray;
        Inheritance.construct(&this.base, "create5", .{ remoteInfo, groupInterface, gdName, layerInfo, viewPosition });
        this.initFields();
        this.primitiveDrawing = primitiveDrawing;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.behaviorList = behaviorList;
        this.gdObject = gdObject;
        this.velocityInterface = velocityInterface;
        _ = Inheritance.call(this, "initPositionXYZ", .{ Inheritance.fieldPointer(this.gdObject.?, "xP").*, Inheritance.fieldPointer(this.gdObject.?, "yP").*, Inheritance.fieldPointer(this.gdObject.?, "zOrder").* });
        _ = Inheritance.call(this, "initPosition", .{  });
        const size: i32 = @as(i32, @intCast(animationInterfaceFactoryInterfaceArray.len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            const animationName: ?*String = Inheritance.upcast(?*String, Inheritance.call(this.gdObject.?, "getAnimationFromIndex", .{ index }));
            const scaleProperties: ?*ScaleProperties = ScaleProperties.create();
            Inheritance.fieldPointer(scaleProperties.?, "scaleX").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties.?, "scaleX").*), Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(this.gdObject.?, "initScaleX").*, Inheritance.fieldPointer(this.gdObject.?, "customScale").*));
            Inheritance.fieldPointer(scaleProperties.?, "scaleY").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties.?, "scaleY").*), Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(this.gdObject.?, "initScaleY").*, Inheritance.fieldPointer(this.gdObject.?, "customScale").*));
            Inheritance.fieldPointer(scaleProperties.?, "scaleWidth").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties.?, "scaleWidth").*), Inheritance.call(this.gdObject.?, "Width", .{ (jclinit_N69136: { Inheritance.clinit(NullGraphics); break :jclinit_N69136 Inheritance.Declaring(NullGraphics, "NULL_GRAPHICS").NULL_GRAPHICS; }) }));
            Inheritance.fieldPointer(scaleProperties.?, "scaleHeight").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties.?, "scaleHeight").*), Inheritance.call(this.gdObject.?, "Height", .{ (jclinit_N69199: { Inheritance.clinit(NullGraphics); break :jclinit_N69199 Inheritance.Declaring(NullGraphics, "NULL_GRAPHICS").NULL_GRAPHICS; }) }));
            if (!Object.same(animationName, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*) and Inheritance.arithmetic(.greater_equal, Inheritance.call(animationName.?, "indexOf", .{ GDGameLayer.HACK_ANIMATION_NAME }), 0)) {
                Inheritance.fieldPointer(scaleProperties.?, "shouldScale").* = true;
            }
            _ = Inheritance.call(animationInterfaceFactoryInterfaceArray[@intCast(index)].?, "setInitialScale", .{ scaleProperties });
            }
        }
        this.initIndexedAnimationInterfaceArrayP = Inheritance.upcast(@TypeOf(this.initIndexedAnimationInterfaceArrayP), Inheritance.call(animationBehavior.?, "init", .{ this.gdObject, animationInterfaceFactoryInterfaceArray }));
        _ = Inheritance.call(this, "setIndexedAnimationInterfaceArray", .{ this.initIndexedAnimationInterfaceArrayP });
        if (Inheritance.arithmetic(.greater_equal, Inheritance.call(this.initIndexedAnimationInterfaceArrayP[@intCast(0)].?, "getSize", .{  }), 90) and rotationAdjustment) {
            this.resetAnimationBehavior = Inheritance.upcast(@TypeOf(this.resetAnimationBehavior), ResetRotationAnimationBehavior.getInstance());
        } else {
            this.resetAnimationBehavior = Inheritance.upcast(@TypeOf(this.resetAnimationBehavior), ResetAnimationBehavior.getInstance());
        }
        _ = Inheritance.call(animationBehavior.?, "add", .{ this });
        var dimensionalBehavior: ?*GDTwodBehavior = null;
        if (@as(i32, @intCast(this.initIndexedAnimationInterfaceArrayP.len)) > 0 and Inheritance.call(this.initIndexedAnimationInterfaceArrayP[@intCast(0)].?, "isThreed", .{  })) {
            dimensionalBehavior = Inheritance.upcast(@TypeOf(dimensionalBehavior), Inheritance.callStatic(GDThreedBehavior, "create2", .{ animationBehavior, Inheritance.cast([]?*RotationAnimation, this.initIndexedAnimationInterfaceArrayP) }));
        } else {
            dimensionalBehavior = Inheritance.callStatic(GDTwodBehavior, "create1", .{ animationBehavior });
        }
        this.dimensionalBehavior = dimensionalBehavior;
        this.combatBaseBehaviorP = Inheritance.callStatic(CombatBaseBehavior, "create2", .{ DamageableBaseBehavior.getInstance(), Inheritance.callStatic(GDDestroyableSimpleBehavior, "create1", .{ this }) });
        _ = Inheritance.call(this.dimensionalBehavior.?, "reset", .{ this, gdObject });
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
        Inheritance.bindOverrides(this);
    }
    

    pub fn hasCollisionMask(self: *Self) bool {
        if (!Object.isNull(self.rectangleArrayOfArrays) and @as(i32, @intCast(self.rectangleArrayOfArrays.len)) > 0 and @as(i32, @intCast(self.rectangleArrayOfArrays[@intCast(0)].len)) > 0) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn setGDObject(self: *Self, gdObject: ?*GDObject) void {
        const size: i32 = @as(i32, @intCast(self.initIndexedAnimationInterfaceArrayP.len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(self.initIndexedAnimationInterfaceArrayP[@intCast(index)].?, "setFrame", .{ Inheritance.call(self.frameUtil.?, "getFrameForAngle", .{ Inheritance.number(i16, 0), 1 }) });
            }
        }
        Inheritance.fieldPointer(gdObject.?, "angleP").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(gdObject.?, "angleP").*), Inheritance.fieldPointer(self.gdObject.?, "angleP").*);
        _ = Inheritance.call(Inheritance.call(self.dimensionalBehavior.?, "getAnimationBehavior", .{  }).?, "setAnimationArray", .{ self.initIndexedAnimationInterfaceArrayP });
        _ = Inheritance.call(self, "setIndexedAnimationInterfaceArray", .{ self.initIndexedAnimationInterfaceArrayP });
        _ = Inheritance.call(self.dimensionalBehavior.?, "reset", .{ self, gdObject });
        self.gdObject = gdObject;
        _ = Inheritance.call(self, "initPositionXYZ", .{ Inheritance.fieldPointer(self.gdObject.?, "xP").*, Inheritance.fieldPointer(self.gdObject.?, "yP").*, Inheritance.fieldPointer(self.gdObject.?, "zOrder").* });
        _ = Inheritance.call(self, "initPosition", .{  });
        _ = Inheritance.call(self, "setDestroyed", .{ false });
    }
    

    // throws Exception
    pub fn set(self: *Self, gl: ?*GL) void {
        const size: i32 = @as(i32, @intCast(self.initIndexedAnimationInterfaceArrayP.len));
        var openGLSurfaceChangedInterface: ?*OpenGLSurfaceChangedInterface = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            openGLSurfaceChangedInterface = Inheritance.upcast(@TypeOf(openGLSurfaceChangedInterface), Inheritance.cast(?*OpenGLSurfaceChangedInterface, self.initIndexedAnimationInterfaceArrayP[@intCast(index)]));
            _ = Inheritance.call(openGLSurfaceChangedInterface.?, "set", .{ gl });
            }
        }
    }
    

    pub fn getVelocityProperties(self: *Self) ?*VelocityProperties {
        return Inheritance.upcast(?*VelocityProperties, self.velocityInterface);
    }
    

    pub fn setRotation(self: *Self, angleAdjustment: i16) void {
        _ = Inheritance.call(Inheritance.call(self.dimensionalBehavior.?, "getAnimationBehavior", .{  }).?, "setRotation", .{ self, angleAdjustment });
    }
    

    pub fn getInitIndexedAnimationInterfaceArray(self: *Self) []?*IndexedAnimation {
        return self.initIndexedAnimationInterfaceArrayP;
    }
    

    pub fn setIndexedAnimationInterfaceArray(self: *Self, animationInterface: []?*IndexedAnimation) void {
        self.indexedAnimationInterfaceArrayP = animationInterface;
    }
    

    pub fn getIndexedAnimationInterfaceArray(self: *Self) []?*IndexedAnimation {
        return self.indexedAnimationInterfaceArrayP;
    }
    

    pub fn getIndexedAnimationInterface(self: *Self) ?*IndexedAnimation {
        return Inheritance.upcast(?*IndexedAnimation, self.indexedAnimationInterfaceArrayP[@intCast(Inheritance.fieldPointer(self.gdObject.?, "animation").*)]);
    }
    

    pub fn getCombatBaseBehavior(self: *Self) ?*CombatBaseBehavior {
        return Inheritance.upcast(?*CombatBaseBehavior, self.combatBaseBehaviorP);
    }
    

    // throws Exception
    pub fn damage(self: *Self, damage_: i32, damageType: i32) void {
        _ = Inheritance.call(Inheritance.call(self.combatBaseBehaviorP.?, "getDamageableBaseBehavior", .{  }).?, "damage", .{ damage_, damageType });
    }
    

    // throws Exception
    pub fn getDamage(self: *Self, damageType: i32) i32 {
        return Inheritance.call(Inheritance.call(self.combatBaseBehaviorP.?, "getDamageableBaseBehavior", .{  }).?, "getDamage", .{ damageType });
    }
    

    // throws Exception
    pub fn isDestroyed(self: *Self) bool {
        return Inheritance.call(Inheritance.call(self.combatBaseBehaviorP.?, "getDestroyableBaseBehavior", .{  }).?, "isDestroyed", .{  });
    }
    

    // throws Exception
    pub fn setDestroyed(self: *Self, destroyed: bool) void {
        _ = Inheritance.call(self.gameLayerList.?, "remove", .{ self });
        _ = Inheritance.call(self.gameLayerDestroyedList.?, "add", .{ self });
        _ = Inheritance.call(Inheritance.call(self.combatBaseBehaviorP.?, "getDestroyableBaseBehavior", .{  }).?, "setDestroyed", .{ destroyed });
    }
    

    pub fn move(self: *Self) void {
        const velocityX: i64 = Inheritance.call(Inheritance.call(self.velocityInterface.?, "getVelocityXBasicDecimalP", .{  }).?, "getUnscaled", .{  });
        const velocityY: i64 = Inheritance.call(Inheritance.call(self.velocityInterface.?, "getVelocityYBasicDecimalP", .{  }).?, "getUnscaled", .{  });
        self.realX = self.realX + velocityX;
        self.realY = self.realY + velocityY;
        const scaleFactorValue: i32 = Inheritance.fieldPointer(self.scaleFactorFactory.?, "DEFAULT_SCALE_VALUE").*;
        const x: i32 = Inheritance.number(i32, (@divTrunc(self.realX, Inheritance.number(i64, scaleFactorValue))));
        const y: i32 = Inheritance.number(i32, (@divTrunc(self.realY, Inheritance.number(i64, scaleFactorValue))));
        _ = Inheritance.callSuper(&self.base, "setPosition", .{ x, y, Inheritance.fieldPointer(self, "z").* });
    }
    

    pub fn isMovingX(self: *Self) i32 {
        return Inheritance.number(i32, (Inheritance.divide(Inheritance.call(Inheritance.call(self.velocityInterface.?, "getVelocityXBasicDecimalP", .{  }).?, "getScaled", .{  }), self.SCALE_FACTOR)));
    }
    

    pub fn isMovingY(self: *Self) i32 {
        return Inheritance.number(i32, (Inheritance.divide(Inheritance.call(Inheritance.call(self.velocityInterface.?, "getVelocityYBasicDecimalP", .{  }).?, "getScaled", .{  }), self.SCALE_FACTOR)));
    }
    

    pub fn setPosition(self: *Self, x: i32, y: i32, z: i32) void {
        _ = Inheritance.callSuper(&self.base, "setPosition", .{ x, y, z });
        const scaleFactorValue: i32 = Inheritance.fieldPointer(ScaleFactorFactory.getInstance().?, "DEFAULT_SCALE_VALUE").*;
        self.realX = Inheritance.number(i64, x * scaleFactorValue);
        self.realY = Inheritance.number(i64, y * scaleFactorValue);
    }
    

    pub fn AddForceUsingPolarCoordinates(self: *Self, angle: f32, length: f32, clearing: f32) void {
        var adjustedAngle: i16 = @as(i16, @intFromFloat(angle));
        while (Inheritance.number(i32, adjustedAngle) > 359) {
            adjustedAngle = Inheritance.number(i16, adjustedAngle - 360);
        }
        while (Inheritance.number(i32, adjustedAngle) < 0) {
            adjustedAngle = Inheritance.number(i16, adjustedAngle + 360);
        }
        Inheritance.fieldPointer(self.gdObject.?, "forceAngle").* = Inheritance.number(i32, adjustedAngle);
        _ = Inheritance.call(self.velocityInterface.?, "setVelocityi", .{ @as(i64, @intFromFloat(length)) * Inheritance.number(i64, self.SCALE_FACTOR2), Inheritance.number(i32, adjustedAngle), 0 });
        if (clearing == 1.0) {
            if (Object.same(self.processor, self.moveProcessor)) {
                self.processor = Inheritance.upcast(@TypeOf(self.processor), Inheritance.createInner(MoveAndUpdateProcessor, "create1", .{ self }, self));
            }
        }
    }
    

    pub fn StopForce(self: *Self) void {
        _ = Inheritance.call(self.velocityInterface.?, "setVelocityi", .{ 0, 0, 0 });
    }
    

    pub fn AddForce(self: *Self, x: i32, y: i32) void {
        _ = Inheritance.call(Inheritance.call(self.velocityInterface.?, "getVelocityXBasicDecimalP", .{  }).?, "setint", .{ x * self.SCALE_FACTOR2 });
        _ = Inheritance.call(Inheritance.call(self.velocityInterface.?, "getVelocityYBasicDecimalP", .{  }).?, "setint", .{ y * self.SCALE_FACTOR2 });
    }
    

    pub fn updatePosition(self: *Self) void {
        _ = Inheritance.call(self, "setPosition", .{ Inheritance.fieldPointer(self.gdObject.?, "xP").*, Inheritance.fieldPointer(self.gdObject.?, "yP").*, Inheritance.fieldPointer(self.gdObject.?, "zOrder").* });
    }
    

    pub fn updateSize(self: *Self) void {
        _ = Inheritance.call(self, "setWidth", .{ Inheritance.fieldPointer(self.gdObject.?, "width").* });
        _ = Inheritance.call(self, "setHeight", .{ Inheritance.fieldPointer(self.gdObject.?, "height").* });
    }
    

    // throws Exception
    pub fn process(self: *Self, timeDelta: i64) void {
        _ = Inheritance.call(self.processor.?, "processt", .{ timeDelta });
    }
    

    pub fn updateGDObject(self: *Self, timeDelta: i64) void {
        _ = Inheritance.call(self.gdObject.?, "setX", .{ Inheritance.fieldPointer(self, "x").* });
        _ = Inheritance.call(self.gdObject.?, "setY", .{ Inheritance.fieldPointer(self, "y").* });
        _ = Inheritance.call(self, "updateRotation", .{ timeDelta });
        var opacity: i32 = Inheritance.number(i32, Inheritance.fieldPointer(self.gdObject.?, "opacity").*);
        if (opacity < 0) {
            opacity = 0;
        }
        const size: i32 = @as(i32, @intCast(self.initIndexedAnimationInterfaceArrayP.len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(self.initIndexedAnimationInterfaceArrayP[@intCast(index)].?, "setAlpha", .{ opacity });
            _ = Inheritance.call(self.scalableProcessor.?, "process", .{ self, self.initIndexedAnimationInterfaceArrayP[@intCast(index)] });
            if (!Object.same(Inheritance.fieldPointer(self.gdObject.?, "basicColor").*, Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "NULL_COLOR").*)) {
                _ = Inheritance.call(self.initIndexedAnimationInterfaceArrayP[@intCast(index)].?, "changeBasicColor", .{ Inheritance.fieldPointer(self.gdObject.?, "basicColor").* });
            }
            }
        }
    }
    

    pub fn resetAnimation(self: *Self) void {
        _ = Inheritance.call(self.resetAnimationBehavior.?, "resetAnimation", .{ self.indexedAnimationInterfaceArrayP, Inheritance.fieldPointer(self.gdObject.?, "animation").* });
    }
    

    // throws Exception
    pub fn animate(self: *Self, timeDelta: i64) void {
        _ = Inheritance.call(self.velocityBehavior.?, "reduce", .{ self.velocityInterface, 30, 100 });
        _ = Inheritance.call(Inheritance.call(self.dimensionalBehavior.?, "getAnimationBehavior", .{  }).?, "animate", .{ self.gdObject, self.initIndexedAnimationInterfaceArrayP, timeDelta });
        _ = Inheritance.call(self.primitiveDrawing.?, "nextFrame", .{  });
    }
    

    pub fn updateRotation(self: *Self, timeDelta: i64) void {
        _ = Inheritance.call(self.dimensionalBehavior.?, "updateRotation", .{ self, timeDelta });
    }
    

    pub fn setScalable(self: *Self) void {
        if (Object.same(self.scalableProcessor, ScalableBaseProcessor.getInstance())) {
            const size: i32 = @as(i32, @intCast(self.initIndexedAnimationInterfaceArrayP.len));
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                _ = Inheritance.call(self.initIndexedAnimationInterfaceArrayP[@intCast(index)].?, "setMaxScale", .{ 5.0, 5.0 });
                }
            }
        }
        self.scalableProcessor = Inheritance.upcast(@TypeOf(self.scalableProcessor), ScalableProcessor.getInstance());
    }
    

    // throws Exception
    pub fn isDestination(self: *Self, gdGameLayer: ?*GDGameLayer) bool {
        _ = gdGameLayer;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    // throws Exception
    pub fn AnimationFrameCount(self: *Self) i32 {
        return Inheritance.call(Inheritance.call(self, "getIndexedAnimationInterface", .{  }).?, "getSize", .{  });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        { // try
            _ = Inheritance.callSuper(&self.base, "paintFirst", .{ graphics });
            const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(self, "getViewPosition", .{  }));
            const x: i32 = Inheritance.call(viewPosition.?, "getX", .{  });
            const y: i32 = Inheritance.call(viewPosition.?, "getY", .{  });
            _ = Inheritance.call(self.indexedAnimationInterfaceArrayP[@intCast(Inheritance.fieldPointer(self.gdObject.?, "animation").*)].?, "paintXY", .{ graphics, x, y });
            _ = Inheritance.call(self.primitiveDrawing.?, "paintXY", .{ graphics, x, y });
            _ = Inheritance.call(self, "paintDebug", .{ graphics });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("paint"), e });
    }
    

    pub fn paintThreed(self: *Self, graphics: ?*Graphics) void {
        { // try
            const viewPosition: ?*ViewPositionBase = Inheritance.upcast(?*ViewPositionBase, Inheritance.call(self, "getViewPosition", .{  }));
            const x: i32 = Inheritance.call(viewPosition.?, "getX", .{  });
            const y: i32 = Inheritance.call(viewPosition.?, "getY", .{  });
            const z: i32 = Inheritance.call(viewPosition.?, "getZ", .{  });
            _ = Inheritance.call(self.indexedAnimationInterfaceArrayP[@intCast(Inheritance.fieldPointer(self.gdObject.?, "animation").*)].?, "paintThreedXYZ", .{ graphics, x, y, z });
            _ = Inheritance.call(self.primitiveDrawing.?, "paintThreedXYZ", .{ graphics, x, y, z });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("paintThreed"), e });
    }
    

    pub fn paintPoints(self: *Self, graphics: ?*Graphics) void {
        _ = graphics;
        _ = &self;
    }
    

    pub fn paintAngle(self: *Self, angle: i16, graphics: ?*Graphics) void {
        _ = graphics;
        _ = &self;
        const adjustedAngle: i32 = Inheritance.number(i32, angle); _ = adjustedAngle;
    }
    

    pub fn paintDebug(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.callSuper(&self.base, "paintDebug", .{ graphics });
        _ = Inheritance.call(Inheritance.call(self, "getCollidableInferface", .{  }).?, "paint", .{ self, graphics });
    }
    

    pub fn setBasicColor(self: *Self, basicColor: ?*BasicColor) void {
        _ = Inheritance.call(self.initIndexedAnimationInterfaceArrayP[@intCast(0)].?, "setBasicColorP", .{ basicColor });
    }
    

    pub fn setBackgroundBasicColor(self: *Self, basicColor: ?*BasicColor) void {
        _ = Inheritance.call(self.initIndexedAnimationInterfaceArrayP[@intCast(0)].?, "setBackgroundBasicColorP", .{ basicColor });
    }
    

    pub fn setText__int(self: *Self, value: i32) void {
        _ = Inheritance.call(self, "setText", .{ String.valueOf(value) });
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn setText__String(self: *Self, text: ?*String) void {
        const textInterface: ?*TextInterface = Inheritance.upcast(?*TextInterface, (Inheritance.cast(?*TextInterface, self.initIndexedAnimationInterfaceArrayP[@intCast(0)])));
        if (Object.isNull(text)) {
            _ = Inheritance.call(textInterface.?, "setTextWithOnMeasure", .{ Inheritance.fieldPointer(self.stringUtil.?, "EMPTY_STRING").*, self.textChangeListener });
        } else {
            _ = Inheritance.call(textInterface.?, "setTextWithOnMeasure", .{ text, self.textChangeListener });
        }
    }
    

    pub fn onMeasure(self: *Self) void {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn Text(self: *Self) ?*String {
        const textInterface: ?*TextInterface = Inheritance.upcast(?*TextInterface, (Inheritance.cast(?*TextInterface, self.initIndexedAnimationInterfaceArrayP[@intCast(0)])));
        return Inheritance.upcast(?*String, Inheritance.call(textInterface.?, "getText", .{  }));
    }
    

    pub fn getDimensionalBehavior(self: *Self) ?*GDTwodBehavior {
        return Inheritance.upcast(?*GDTwodBehavior, self.dimensionalBehavior);
    }
    

    pub fn setValue(self: *Self, value: i32) void {
        _ = value;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn Value(self: *Self) i32 {
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
    

    pub fn toStringAppend(self: *Self, stringBuffer: ?*StringMaker) void {
        _ = Inheritance.callSuper(&self.base, "toStringAppend", .{ stringBuffer });
        if (!Object.isNull(self.dimensionalBehavior)) {
            _ = Inheritance.call(Inheritance.call(self.dimensionalBehavior.?, "getAnimationBehavior", .{  }).?, "toString", .{ self.gdObject, stringBuffer });
        }
        _ = Inheritance.call(stringBuffer.?, "append", .{ Object.toString(Object.of(self.gdObject)) });
    }
    

    pub fn toString(self: *Self) ?*String {
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(self, "toStringAppend", .{ stringBuffer });
        return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
    }
    pub const MoveProcessor = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.MoveProcessor";
        base: Processor = undefined,
        jouter: ?*Self = null,
        gameLayer: ?*GDGameLayer = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(gameLayer: ?*GDGameLayer) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(gameLayer);
            return this;
        }

        pub fn jinit1(this: *Self1, gameLayer: ?*GDGameLayer) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.gameLayer = gameLayer;
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn processt(self: *Self1, timeDelta: i64) void {
            _ = timeDelta;
            _ = Inheritance.call(self.gameLayer.?, "move", .{  });
        }
    };
    pub const MoveAndUpdateProcessor = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.MoveAndUpdateProcessor";
        base: Processor = undefined,
        jouter: ?*Self = null,
        gameLayer: ?*GDGameLayer = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(gameLayer: ?*GDGameLayer) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(gameLayer);
            return this;
        }

        pub fn jinit1(this: *Self1, gameLayer: ?*GDGameLayer) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.gameLayer = gameLayer;
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn processt(self: *Self1, timeDelta: i64) void {
            _ = Inheritance.call(self.gameLayer.?, "move", .{  });
            _ = Inheritance.call(self.gameLayer.?, "updateGDObject", .{ timeDelta });
        }
    };
    //    private float lastScaleY = 1;
    pub const GDTextChangeListener = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.GDTextChangeListener";
        base: TextChangeListener = undefined,
        jouter: ?*Self = null,
        gameLayer: ?*GDGameLayer = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
    }
        

        pub fn create1(gameLayer: ?*GDGameLayer) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit1(gameLayer);
            return this;
        }

        pub fn jinit1(this: *Self1, gameLayer: ?*GDGameLayer) void {
            _ = &this;
        Inheritance.construct(&this.base, "create", .{});
            this.initFields();
            this.gameLayer = gameLayer;
            Inheritance.bindOverrides(this);
        }
        

        pub fn onMeasure(self: *Self1) void {
            _ = Inheritance.call(self.gameLayer.?, "onMeasure", .{  });
        }
    };
};

