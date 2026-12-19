// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const NullRotationAnimationFactory = @import("org/allbinary/animation/NullRotationAnimationFactory.zig").NullRotationAnimationFactory;
const RotationAnimation = @import("org/allbinary/animation/RotationAnimation.zig").RotationAnimation;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GraphicsStrings = @import("org/allbinary/graphics/GraphicsStrings.zig").GraphicsStrings;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const FrameUtil = @import("org/allbinary/math/FrameUtil.zig").FrameUtil;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDRotationBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDRotationBehavior";
    base: GDAnimationBehaviorBase = undefined,
    frameUtil: ?*FrameUtil = null,
    rotationAnimationInterfaceArrayP: []?*RotationAnimation = &.{},

    fn initFields(this: *Self) void {
        this.frameUtil = Inheritance.upcast(?*FrameUtil, FrameUtil.getInstance());
        this.rotationAnimationInterfaceArrayP = Inheritance.fieldPointer(NullRotationAnimationFactory.getFactoryInstance().?, "NULL_ROTATION_ANIMATION_ARRAY").*;
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn init(self: *Self, gdObject: ?*GDObject, animationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface) []?*IndexedAnimation {
        _ = &gdObject;
        const size: i32 = @as(i32, @intCast(animationInterfaceFactoryInterfaceArray.len));
        const initIndexedAnimationInterfaceArray: []?*RotationAnimation = array_N66014: { const array_N66014_array = Inheritance.allocateArray(?*RotationAnimation, @intCast(size)) catch unreachable; @memset(array_N66014_array, null); break :array_N66014 array_N66014_array; };
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            { // try
                initIndexedAnimationInterfaceArray[@intCast(index)] = Inheritance.upcast(@TypeOf(initIndexedAnimationInterfaceArray[@intCast(index)]), Inheritance.cast(?*RotationAnimation, Inheritance.call(animationInterfaceFactoryInterfaceArray[@intCast(index)].?, "getInstance", .{ 0 })));
            }
            // catch (Exception e):
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                 _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Object.toString(Object.of(animationInterfaceFactoryInterfaceArray[@intCast(index)])) }).?, "append", .{ String.literal(" index: ") }).?, "appendint", .{ index }))), self, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").*, e });
//                 _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Object.toString(Object.of(gdObject)), self, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").*, e });
            }
        }
        self.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray;
        return initIndexedAnimationInterfaceArray;
    }
    

    pub fn setAnimationArray(self: *Self, rotationAnimationInterfaceArray: []?*IndexedAnimation) void {
        self.rotationAnimationInterfaceArrayP = Inheritance.upcast(@TypeOf(self.rotationAnimationInterfaceArrayP), Inheritance.cast([]?*RotationAnimation, rotationAnimationInterfaceArray));
    }
    

    pub fn getRotationAnimationInterfaceArray(self: *Self) []?*RotationAnimation {
        return self.rotationAnimationInterfaceArrayP;
    }
    

    // throws Exception
    pub fn set(self: *Self, gameLayer: ?*GDGameLayer, gdObject: ?*GDObject) void {
        _ = gameLayer;
        _ = gdObject;
        const size: i32 = @as(i32, @intCast(self.rotationAnimationInterfaceArrayP.len));
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(self.rotationAnimationInterfaceArrayP[@intCast(index)].?, "setFrame", .{ Inheritance.call(self.frameUtil.?, "getFrameForAngle", .{ Inheritance.number(i16, 0), 1 }) });
            }
        }
    }
    

    pub fn setRotation(self: *Self, gameLayer: ?*GDGameLayer, angleAdjustment: i16) void {
        const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
        var rotationAnimation: ?*RotationAnimation = null;
        rotationAnimation = Inheritance.upcast(@TypeOf(rotationAnimation), self.rotationAnimationInterfaceArrayP[@intCast(Inheritance.fieldPointer(gdObject.?, "animation").*)]);
        if (Inheritance.number(i32, angleAdjustment) > 0) {
            var value: i16 = angleAdjustment;
            while (Inheritance.number(i32, value) > 0) {
                _ = Inheritance.call(rotationAnimation.?, "nextRotation", .{  });
                value -= 1;
            }
        } else {
            var value: i16 = angleAdjustment;
            while (Inheritance.number(i32, value) < 0) {
                _ = Inheritance.call(rotationAnimation.?, "previousRotation", .{  });
                value += 1;
            }
        }
    }
    

    pub fn toString(self: *Self, gdObject: ?*GDObject, stringBuffer: ?*StringMaker) void {
        const rotationAnimation: ?*RotationAnimation = Inheritance.upcast(?*RotationAnimation, self.rotationAnimationInterfaceArrayP[@intCast(Inheritance.fieldPointer(gdObject.?, "animation").*)]);
        _ = Inheritance.call(Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(GraphicsStrings.getInstance().?, "ANGLE").* }).?, "appendint", .{ Inheritance.number(i32, Inheritance.call(Inheritance.call(rotationAnimation.?, "getAngleInfoP", .{  }).?, "getAngle", .{  })) });
    }
};

