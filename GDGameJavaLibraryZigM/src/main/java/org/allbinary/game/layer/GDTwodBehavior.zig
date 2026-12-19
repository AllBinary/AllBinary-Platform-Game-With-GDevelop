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
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDTwodBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDTwodBehavior";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    animationBehavior: ?*GDAnimationBehaviorBase = null,
    rotationRemainder: f32 = 0.0,

    fn initFields(this: *Self) void {
        
        this.rotationRemainder = 0.0;
    }
    

    pub fn create1(animationBehavior: ?*GDAnimationBehaviorBase) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(animationBehavior);
        return this;
    }

    pub fn jinit1(this: *Self, animationBehavior: ?*GDAnimationBehaviorBase) void {
        _ = &this;
        this.initFields();
        this.animationBehavior = animationBehavior;
    }
    

    pub fn process(self: *Self, gdObject: ?*GDObject, rotationAnimation: ?*RotationAnimation) void {
        _ = gdObject;
        _ = rotationAnimation;
        _ = &self;
    }
    

    // throws Exception
    pub fn reset(self: *Self, gameLayer: ?*GDGameLayer, gdObject: ?*GDObject) void {
        self.rotationRemainder = 0.0;
        _ = Inheritance.call(self.animationBehavior.?, "set", .{ gameLayer, gdObject });
    }
    

    pub fn updateRotation(self: *Self, gameLayer: ?*GDGameLayer, timeDelta: i64) void {
        const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
        const newPortion: f32 = (Inheritance.divide(Inheritance.number(f32, Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(gdObject.?, "rotationP").*, timeDelta)), 1000.0));
        self.rotationRemainder = self.rotationRemainder + newPortion;
        const angleAdjustment: i16 = @as(i16, @intFromFloat(self.rotationRemainder));
        if (Inheritance.number(i32, angleAdjustment) != 0) {
            var adjustedAngle2: i32 = Inheritance.plus(Inheritance.fieldPointer(gdObject.?, "angleP").*, angleAdjustment);
            while (adjustedAngle2 > 359) {
                adjustedAngle2 -= 360;
            }
            while (adjustedAngle2 < 0) {
                adjustedAngle2 += 360;
            }
            _ = Inheritance.call(gdObject.?, "setAngle", .{ Inheritance.number(i16, adjustedAngle2) });
            Inheritance.fieldPointer(gdObject.?, "angleP").* = Inheritance.number(i16, adjustedAngle2);
            _ = Inheritance.call(Inheritance.call(self, "getAnimationBehavior", .{  }).?, "setRotation", .{ gameLayer, angleAdjustment });
            self.rotationRemainder -= @as(f32, @floatFromInt(angleAdjustment));
        } else {
        }
    }
    

    pub fn getAnimationBehavior(self: *Self) ?*GDAnimationBehaviorBase {
        return Inheritance.upcast(?*GDAnimationBehaviorBase, self.animationBehavior);
    }
};

