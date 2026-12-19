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
const RotationAnimation = @import("org/allbinary/animation/RotationAnimation.zig").RotationAnimation;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDTwodBehavior = @import("org/allbinary/game/layer/GDTwodBehavior.zig").GDTwodBehavior;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDThreedBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDThreedBehavior";
    base: GDTwodBehavior = undefined,
    rotationAnimationInterfaceArray: []?*RotationAnimation = &.{},
    rotationRemainderZ: f32 = 0.0,

    fn initFields(this: *Self) void {
        
        this.rotationRemainderZ = 0.0;
    }
    

    pub fn create2(animationBehavior: ?*GDAnimationBehaviorBase, rotationAnimationInterfaceArray: []?*RotationAnimation) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(animationBehavior, rotationAnimationInterfaceArray);
        return this;
    }

    pub fn jinit2(this: *Self, animationBehavior: ?*GDAnimationBehaviorBase, rotationAnimationInterfaceArray: []?*RotationAnimation) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ animationBehavior });
        this.initFields();
        this.rotationAnimationInterfaceArray = rotationAnimationInterfaceArray;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn reset(self: *Self, gameLayer: ?*GDGameLayer, gdObject: ?*GDObject) void {
        _ = Inheritance.callSuper(&self.base, "reset", .{ gameLayer, gdObject });
        self.rotationRemainderZ = 0.0;
    }
    

    pub fn updateRotation(self: *Self, gameLayer: ?*GDGameLayer, timeDelta: i64) void {
        _ = Inheritance.callSuper(&self.base, "updateRotation", .{ gameLayer, timeDelta });
        const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
        const newPortion: f32 = (Inheritance.divide(Inheritance.number(f32, Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(gdObject.?, "rotationZP").*, timeDelta)), 1000.0));
        self.rotationRemainderZ = self.rotationRemainderZ + newPortion;
        const angleAdjustment: i16 = @as(i16, @intFromFloat(self.rotationRemainderZ));
        if (Inheritance.number(i32, angleAdjustment) != 0) {
            Inheritance.fieldPointer(gdObject.?, "angleP").* = Inheritance.number(i16, (Inheritance.plus(Inheritance.fieldPointer(gdObject.?, "angleP").*, angleAdjustment)));
            _ = Inheritance.call(self, "setRotationZ", .{ gdObject, angleAdjustment });
            self.rotationRemainderZ -= @as(f32, @floatFromInt(angleAdjustment));
        } else {
        }
    }
    

    pub fn setRotationZ(self: *Self, gdObject: ?*GDObject, angleAdjustment: i16) void {
        const rotationAnimation: ?*RotationAnimation = Inheritance.upcast(?*RotationAnimation, self.rotationAnimationInterfaceArray[@intCast(Inheritance.fieldPointer(gdObject.?, "animation").*)]);
        if (Inheritance.number(i32, angleAdjustment) > 0) {
            var value: i16 = angleAdjustment;
            while (Inheritance.number(i32, value) > 0) {
                _ = Inheritance.call(rotationAnimation.?, "nextRotationZ", .{  });
                value -= 1;
            }
        } else {
            var value: i16 = angleAdjustment;
            while (Inheritance.number(i32, value) < 0) {
                _ = Inheritance.call(rotationAnimation.?, "previousRotationZ", .{  });
                value += 1;
            }
        }
    }
};

