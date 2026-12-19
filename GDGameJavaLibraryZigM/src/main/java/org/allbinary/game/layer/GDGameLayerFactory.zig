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
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const NullAnimationFactory = @import("org/allbinary/animation/NullAnimationFactory.zig").NullAnimationFactory;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const RemoteInfo = @import("org/allbinary/game/multiplayer/layer/RemoteInfo.zig").RemoteInfo;
const VelocityProperties = @import("org/allbinary/game/physics/velocity/VelocityProperties.zig").VelocityProperties;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const ViewPosition = @import("org/allbinary/view/ViewPosition.zig").ViewPosition;
const GDAnimationBehaviorBaseFactory = @import("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.zig").GDAnimationBehaviorBaseFactory;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameLayerFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDGameLayerFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    behaviorList: ?*BasicArrayList = null,
    groupInterface: []?*Group = &.{},
    animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &.{},
    proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &.{},
    layerInfo: ?*Rectangle = null,
    rectangleArrayOfArrays: [][]?*Rectangle = &.{},
    animationBehaviorFactory: ?*GDAnimationBehaviorBaseFactory = null,
    gameLayerList: ?*BasicArrayList = null,
    gameLayerDestroyedList: ?*BasicArrayList = null,
    resetAnimationBehavior: bool = false,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
        
        
        
        
        
        
        
        
    }
    

    pub fn create10(gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, groupInterface: []?*Group, behaviorList: ?*BasicArrayList, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, animationBehaviorFactory: ?*GDAnimationBehaviorBaseFactory, resetAnimationBehavior: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit10(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior);
        return this;
    }

    pub fn jinit10(this: *Self, gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, groupInterface: []?*Group, behaviorList: ?*BasicArrayList, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, animationBehaviorFactory: ?*GDAnimationBehaviorBaseFactory, resetAnimationBehavior: bool) void {
        _ = &this;
        this.initFields();
        this.groupInterface = groupInterface;
        this.behaviorList = behaviorList;
        this.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray;
        this.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray;
        this.layerInfo = layerInfo;
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.resetAnimationBehavior = resetAnimationBehavior;
    }
    

    // throws Exception
    pub fn create_Method(self: *Self, layoutIndex: i32, name: ?*String, gdObject: ?*GDObject, scaleX: f32, scaleY: f32, collidableBehavior: ?*GDConditionWithGroupActions) ?*GDGameLayer {
        _ = layoutIndex;
        _ = collidableBehavior;
        if (!Inheritance.call(name.?, "startsWith", .{ Inheritance.fieldPointer(gdObject.?, "name").* })) {
            const animationName: ?*String = Inheritance.upcast(?*String, (if (@as(i32, @intCast(self.animationInterfaceFactoryInterfaceArray.len)) > 0) Object.toString(Object.of(self.animationInterfaceFactoryInterfaceArray[@intCast(0)])) else String.literal("empty")));
            _ = Inheritance.call(self.logUtil.?, "put", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ name }).?, "append", .{ String.literal(" GDObject name: ") }).?, "append", .{ Inheritance.fieldPointer(gdObject.?, "name").* }).?, "append", .{ String.literal(" animationInterfaceFactoryInterfaceArray size: ") }).?, "appendint", .{ @as(i32, @intCast(self.animationInterfaceFactoryInterfaceArray.len)) }).?, "append", .{ String.literal(" animationInterfaceFactoryInterfaceArray[0]: ") }).?, "append", .{ animationName }))), self, String.literal("create"), error.Exception });
        }
        const rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*, Inheritance.number(i32, (Inheritance.number(f32, Inheritance.call(self.layerInfo.?, "getWidth", .{  })) * scaleX)), Inheritance.number(i32, (Inheritance.number(f32, Inheritance.call(self.layerInfo.?, "getHeight", .{  })) * scaleY)) });
        _ = Inheritance.call(gdObject.?, "updateScale", .{ scaleX, scaleY });
        const gameLayer: ?*GDGameLayer = Inheritance.callStatic(GDGameLayer, "create16", .{ Inheritance.call(NullAnimationFactory.getFactoryInstance().?, "getInstance", .{ 0 }), self.gameLayerList, self.gameLayerDestroyedList, self.behaviorList, Inheritance.callStatic(VelocityProperties, "create2", .{ 9600, 9600 }), (jclinit_N67677: { Inheritance.clinit(RemoteInfo); break :jclinit_N67677 Inheritance.Declaring(RemoteInfo, "REMOTE_INFO").REMOTE_INFO; }), self.groupInterface, name, self.animationInterfaceFactoryInterfaceArray, self.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, self.rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, Inheritance.call(self.animationBehaviorFactory.?, "create_Method", .{  }), self.resetAnimationBehavior });
        return Inheritance.upcast(?*GDGameLayer, gameLayer);
    }
};

