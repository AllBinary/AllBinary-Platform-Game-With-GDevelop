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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
        
        
        JavaRc.store(&this.scaleProperties, Inheritance.upcast(?*ScaleProperties, (jclinit_N65789: { if (Inheritance.initialize(ScaleProperties)) return; break :jclinit_N65789 ScaleProperties.instance; })));
    }
    

    pub fn create4(basicAnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, width: i32, height: i32, animationBehaviorFactory: ?*AnimationBehaviorFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit4(basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory);
        return this;
    }

    pub fn jinit4(this: *Self, basicAnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface, width: i32, height: i32, animationBehaviorFactory: ?*AnimationBehaviorFactory) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory }); if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        this.width = width;
        this.height = height;
        Inheritance.bindOverrides(this);
    }
    

    pub fn createArray(self: *Self, size: i32) []?*Animation {
        _ = &self;
        const JReturn_2 = []?*Animation;
        return array_N66064: { const array_N66064_array = Inheritance.allocateArray(?*Animation, (Inheritance.arraySize(size) orelse return Inheritance.none(JReturn_2))) catch unreachable; @memset(array_N66064_array, null); break :array_N66064 array_N66064_array; };
    }
    

    pub fn createAnimation(self: *Self, animationInterfaceArray: []?*Animation) ?*Animation {
        const JReturn_3 = ?*Animation;
        return Inheritance.upcast(?*Animation, ScrollBarAnimation.create4((Inheritance.jx(Inheritance.cast([]?*IndexedAnimation, animationInterfaceArray)) orelse return Inheritance.none(JReturn_3)), Inheritance.fieldPointer((self.scaleProperties orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "scaleWidth").*, Inheritance.fieldPointer((self.scaleProperties orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "scaleHeight").*, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.base.animationBehaviorFactory) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "getOrCreateInstance", .{  })) orelse return Inheritance.none(JReturn_3))));
    }
    

    pub fn setInitialScale(self: *Self, scaleProperties: ?*ScaleProperties) void {
        JavaRc.store(&self.scaleProperties, scaleProperties);
    }
};

