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
        _ = this;
        
        
    }
    

    pub fn create2(animationBehavior: ?*GDAnimationBehaviorBase, rotationAnimationInterfaceArray: []?*RotationAnimation) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(animationBehavior, rotationAnimationInterfaceArray);
        return this;
    }

    pub fn jinit2(this: *Self, animationBehavior: ?*GDAnimationBehaviorBase, rotationAnimationInterfaceArray: []?*RotationAnimation) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ animationBehavior }); if (Inheritance.thrown()) return;
        this.initFields();
        JavaRc.store(&this.rotationAnimationInterfaceArray, rotationAnimationInterfaceArray);
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn reset(self: *Self, gameLayer: ?*GDGameLayer, gdObject: ?*GDObject) void {
        _ = (Inheritance.jx(self.base.reset(gameLayer, gdObject)) orelse return);
        self.rotationRemainderZ = @as(f32, @floatFromInt(@as(i32, 0)));
    }
    

    pub fn updateRotation(self: *Self, gameLayer: ?*GDGameLayer, timeDelta: i64) void {
        _ = (Inheritance.jx(self.base.updateRotation(gameLayer, timeDelta)) orelse return);
        const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, JavaRc.rd(Inheritance.fieldPointer((gameLayer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
        const newPortion: f32 = (((Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "rotationZP").* * @as(f32, @floatFromInt(timeDelta))) / @as(f32, 1000.0)));
        self.rotationRemainderZ = (self.rotationRemainderZ + newPortion);
        const angleAdjustment: i16 = Inheritance.number(i16, Inheritance.toInteger(i32, self.rotationRemainderZ));
        if ((@as(i32, angleAdjustment) != @as(i32, 0))) {
            Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "angleP").* = Inheritance.number(i16, ((@as(i32, Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "angleP").*) +% @as(i32, angleAdjustment))));
            _ = (Inheritance.jx(self.setRotationZ(gdObject, angleAdjustment)) orelse return);
            self.rotationRemainderZ = (self.rotationRemainderZ - @as(f32, @floatFromInt(angleAdjustment)));
        } else {
        }
    }
    

    pub fn setRotationZ(self: *Self, gdObject: ?*GDObject, angleAdjustment: i16) void {
        const rotationAnimation: ?*RotationAnimation = Inheritance.upcast(?*RotationAnimation, JavaRc.rd((Inheritance.at(self.rotationAnimationInterfaceArray, Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return; }), "animation").*) orelse return).*));
        if ((@as(i32, angleAdjustment) > @as(i32, 0))) {
            var value: i16 = angleAdjustment;
            while ((@as(i32, value) > @as(i32, 0))) {
                const jrcl_N66961 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66961);
                _ = (Inheritance.jx(Inheritance.call((rotationAnimation orelse { Inheritance.raiseNull(); return; }), "nextRotationZ", .{  })) orelse return);
                value -%= 1;
            }
        } else {
            var value: i16 = angleAdjustment;
            while ((@as(i32, value) < @as(i32, 0))) {
                const jrcl_N66836 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66836);
                _ = (Inheritance.jx(Inheritance.call((rotationAnimation orelse { Inheritance.raiseNull(); return; }), "previousRotationZ", .{  })) orelse return);
                value +%= 1;
            }
        }
    }
};

