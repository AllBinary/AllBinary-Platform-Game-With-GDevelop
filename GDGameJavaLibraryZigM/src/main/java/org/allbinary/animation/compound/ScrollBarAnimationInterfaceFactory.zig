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
// package org.allbinary.animation.compound

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationBehaviorFactory = @import("org/allbinary/animation/AnimationBehaviorFactory.zig").AnimationBehaviorFactory;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const ScrollBarAnimation = @import("org/allbinary/animation/compound/ScrollBarAnimation.zig").ScrollBarAnimation;

pub const ScrollBarAnimationInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory";
    base: CompoundAnimationInterfaceFactory = undefined,
    width: i32 = 0,
    height: i32 = 0,
    scaleProperties: ?*ScaleProperties = null,

    fn initFields(this: *Self) void {
        
        
        this.scaleProperties = Inheritance.upcast(?*ScaleProperties, (jclinit_N65786: { Inheritance.clinit(ScaleProperties); break :jclinit_N65786 ScaleProperties.instance; }));
    }
    

    pub fn create4(basicAnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, width: i32, height: i32, animationBehaviorFactory: ?*AnimationBehaviorFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4(basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory);
        return this;
    }

    pub fn jinit4(this: *Self, basicAnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, width: i32, height: i32, animationBehaviorFactory: ?*AnimationBehaviorFactory) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory });
        this.initFields();
        this.width = width;
        this.height = height;
        Inheritance.bindOverrides(this);
    }
    

    pub fn createArray(self: *Self, size: i32) []?*Animation {
        _ = &self;
        return array_N66030: { const array_N66030_array = Inheritance.allocateArray(?*Animation, @intCast(size)) catch unreachable; @memset(array_N66030_array, null); break :array_N66030 array_N66030_array; };
    }
    

    pub fn createAnimation(self: *Self, animationInterfaceArray: []?*Animation) ?*Animation {
        return Inheritance.upcast(?*Animation, Inheritance.callStatic(ScrollBarAnimation, "create4", .{ Inheritance.cast([]?*IndexedAnimation, animationInterfaceArray), Inheritance.fieldPointer(self.scaleProperties.?, "scaleWidth").*, Inheritance.fieldPointer(self.scaleProperties.?, "scaleHeight").*, Inheritance.call(Inheritance.fieldPointer(self, "animationBehaviorFactory").*.?, "getOrCreateInstance", .{  }) }));
    }
    

    pub fn setInitialScale(self: *Self, scaleProperties: ?*ScaleProperties) void {
        self.scaleProperties = scaleProperties;
    }
};

