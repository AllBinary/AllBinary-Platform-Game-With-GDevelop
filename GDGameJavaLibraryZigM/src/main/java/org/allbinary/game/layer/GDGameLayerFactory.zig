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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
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
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        
        
        
        
        
        
        
        
        
        
    }
    

    pub fn create10(gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, groupInterface: []?*Group, behaviorList: ?*BasicArrayList, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, animationBehaviorFactory: ?*GDAnimationBehaviorBaseFactory, resetAnimationBehavior: bool) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit10(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior);
        return this;
    }

    pub fn jinit10(this: *Self, gameLayerList: ?*BasicArrayList, gameLayerDestroyedList: ?*BasicArrayList, groupInterface: []?*Group, behaviorList: ?*BasicArrayList, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface, layerInfo: ?*Rectangle, rectangleArrayOfArrays: [][]?*Rectangle, animationBehaviorFactory: ?*GDAnimationBehaviorBaseFactory, resetAnimationBehavior: bool) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.groupInterface, groupInterface);
        JavaRc.store(&this.behaviorList, behaviorList);
        JavaRc.store(&this.animationInterfaceFactoryInterfaceArray, animationInterfaceFactoryInterfaceArray);
        JavaRc.store(&this.proceduralAnimationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray);
        JavaRc.store(&this.layerInfo, layerInfo);
        JavaRc.store(&this.rectangleArrayOfArrays, rectangleArrayOfArrays);
        JavaRc.store(&this.animationBehaviorFactory, animationBehaviorFactory);
        JavaRc.store(&this.gameLayerList, gameLayerList);
        JavaRc.store(&this.gameLayerDestroyedList, gameLayerDestroyedList);
        this.resetAnimationBehavior = resetAnimationBehavior;
    }
    

    // throws Exception
    pub fn create_Method(self: *Self, layoutIndex: i32, name: ?*String, gdObject: ?*GDObject, scaleX: f32, scaleY: f32, collidableBehavior: ?*GDConditionWithGroupActions) ?*GDGameLayer {
        _ = layoutIndex;
        _ = collidableBehavior;
        const JReturn_2 = ?*GDGameLayer;
        if (!(Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "startsWith", .{ JavaRc.rd(Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "name").*) })) orelse return Inheritance.none(JReturn_2))) {
            const animationName: ?*String = Inheritance.upcast(?*String, (if (((Inheritance.arrayLength(self.animationInterfaceFactoryInterfaceArray) orelse return Inheritance.none(JReturn_2)) > @as(i32, 0))) (Inheritance.jx(Object.toString(Object.of(JavaRc.rd((Inheritance.at(self.animationInterfaceFactoryInterfaceArray, 0) orelse return Inheritance.none(JReturn_2)).*)))) orelse return Inheritance.none(JReturn_2)) else String.literal("empty")));
            _ = (Inheritance.jx(jcall_N67291: { const jcall_N67291_jo = JavaRc.rd(self.logUtil); const jcall_N67291_ja = .{ (Inheritance.jx(Object.toString(Object.of((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx(((Inheritance.jx((Inheritance.jx(StringMaker.create()) orelse return Inheritance.none(JReturn_2)).append(name)) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).append(String.literal(" GDObject name: "))) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).append(JavaRc.rd(Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "name").*))) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).append(String.literal(" animationInterfaceFactoryInterfaceArray size: "))) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).appendint((Inheritance.arrayLength(self.animationInterfaceFactoryInterfaceArray) orelse return Inheritance.none(JReturn_2)))) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).append(String.literal(" animationInterfaceFactoryInterfaceArray[0]: "))) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).append(animationName)) orelse return Inheritance.none(JReturn_2))))) orelse return Inheritance.none(JReturn_2)), self, String.literal("create"), (Inheritance.jx(Exception.create()) orelse return Inheritance.none(JReturn_2)) }; break :jcall_N67291 Inheritance.call((jcall_N67291_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "put", jcall_N67291_ja); }) orelse return Inheritance.none(JReturn_2));
        }
        const rectangle: ?*Rectangle = (Inheritance.jx(Rectangle.create3(JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(PointFactory.getInstance()) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "ZERO_ZERO").*), Inheritance.toInteger(i32, ((@as(f32, @floatFromInt((Inheritance.jx((JavaRc.rd(self.layerInfo) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).getWidth()) orelse return Inheritance.none(JReturn_2)))) * scaleX))), Inheritance.toInteger(i32, ((@as(f32, @floatFromInt((Inheritance.jx((JavaRc.rd(self.layerInfo) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).getHeight()) orelse return Inheritance.none(JReturn_2)))) * scaleY))))) orelse return Inheritance.none(JReturn_2));
        _ = (Inheritance.jx((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).updateScale(scaleX, scaleY)) orelse return Inheritance.none(JReturn_2));
        const gameLayer: ?*GDGameLayer = (Inheritance.jx(GDGameLayer.create16((Inheritance.jx(((Inheritance.jx(NullAnimationFactory.getFactoryInstance()) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).getInstance(0)) orelse return Inheritance.none(JReturn_2)), JavaRc.rd(self.gameLayerList), JavaRc.rd(self.gameLayerDestroyedList), JavaRc.rd(self.behaviorList), (Inheritance.jx(VelocityProperties.create2(9600, 9600)) orelse return Inheritance.none(JReturn_2)), JavaRc.rd((jclinit_N68040: { if (Inheritance.initialize(RemoteInfo)) return Inheritance.none(JReturn_2); break :jclinit_N68040 Inheritance.Declaring(RemoteInfo, "REMOTE_INFO").REMOTE_INFO; })), JavaRc.rd(self.groupInterface), name, JavaRc.rd(self.animationInterfaceFactoryInterfaceArray), JavaRc.rd(self.proceduralAnimationInterfaceFactoryInterfaceArray), rectangle, JavaRc.rd(self.rectangleArrayOfArrays), (Inheritance.jx(ViewPosition.getInstanceD()) orelse return Inheritance.none(JReturn_2)), gdObject, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.animationBehaviorFactory) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "create_Method", .{  })) orelse return Inheritance.none(JReturn_2)), self.resetAnimationBehavior)) orelse return Inheritance.none(JReturn_2));
        return Inheritance.upcast(?*GDGameLayer, gameLayer);
    }
};

