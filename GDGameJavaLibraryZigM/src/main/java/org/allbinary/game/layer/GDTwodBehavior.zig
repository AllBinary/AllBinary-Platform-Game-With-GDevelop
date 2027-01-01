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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    animationBehavior: ?*GDAnimationBehaviorBase = null,
    rotationRemainder: f32 = 0.0,

    fn initFields(this: *Self) void {
        _ = this;
        
        
    }
    

    pub fn create1(animationBehavior: ?*GDAnimationBehaviorBase) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1(animationBehavior);
        return this;
    }

    pub fn jinit1(this: *Self, animationBehavior: ?*GDAnimationBehaviorBase) void {
        _ = &this;
        this.initFields();
        JavaRc.store(&this.animationBehavior, animationBehavior);
    }
    

    pub fn process(self: *Self, gdObject: ?*GDObject, rotationAnimation: ?*RotationAnimation) void {
        _ = gdObject;
        _ = rotationAnimation;
        _ = &self;
    }
    

    // throws Exception
    pub fn reset(self: *Self, gameLayer: ?*GDGameLayer, gdObject: ?*GDObject) void {
        self.rotationRemainder = @as(f32, @floatFromInt(@as(i32, 0)));
        _ = Inheritance.call((JavaRc.rd(self.animationBehavior) orelse { Inheritance.raiseNull(); return; }), "set", .{ gameLayer, gdObject });
    }
    

    pub fn updateRotation(self: *Self, gameLayer: ?*GDGameLayer, timeDelta: i64) void {
        const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((gameLayer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
        const newPortion: f32 = (((Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "rotationP").* * @as(f32, @floatFromInt(timeDelta))) / @as(f32, 1000.0)));
        self.rotationRemainder = (self.rotationRemainder + newPortion);
        const angleAdjustment: i16 = Inheritance.number(i16, Inheritance.toInteger(i32, self.rotationRemainder));
        if ((@as(i32, angleAdjustment) != @as(i32, 0))) {
            var adjustedAngle2: i32 = (@as(i32, Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "angleP").*) +% @as(i32, angleAdjustment));
            while ((adjustedAngle2 > @as(i32, 359))) {
                adjustedAngle2 = (adjustedAngle2 -% @as(i32, 360));
            }
            while ((adjustedAngle2 < @as(i32, 0))) {
                adjustedAngle2 = (adjustedAngle2 +% @as(i32, 360));
            }
            _ = (Inheritance.jx((gdObject orelse { Inheritance.raiseNull(); return; }).setAngle(Inheritance.number(i16, adjustedAngle2))) orelse return);
            Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "angleP").* = Inheritance.number(i16, adjustedAngle2);
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(self.getAnimationBehavior()) orelse return) orelse { Inheritance.raiseNull(); return; }), "setRotation", .{ gameLayer, angleAdjustment })) orelse return);
            self.rotationRemainder = (self.rotationRemainder - @as(f32, @floatFromInt(angleAdjustment)));
        } else {
        }
    }
    

    pub fn getAnimationBehavior(self: *Self) ?*GDAnimationBehaviorBase {
        return Inheritance.upcast(?*GDAnimationBehaviorBase, JavaRc.rd(self.animationBehavior));
    }
};

