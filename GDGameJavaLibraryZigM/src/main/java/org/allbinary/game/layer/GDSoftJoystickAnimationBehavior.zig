// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const SimultaneousCompoundIndexedAnimation = @import("org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.zig").SimultaneousCompoundIndexedAnimation;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const SoftJoystickInterface = @import("org/allbinary/game/layer/SoftJoystickInterface.zig").SoftJoystickInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDSoftJoystickAnimationBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior";
    base: GDAnimationBehaviorBase = undefined,
    touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
    initialX: i32 = 0,
    initialY: i32 = 0,

    fn initFields(this: *Self) void {
        this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
        this.initialX = 0;
        this.initialY = 0;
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
        const indexedAnimationArray: []?*IndexedAnimation = Inheritance.callSuper(&self.base, "init", .{ gdObject, animationInterfaceFactoryInterfaceArray });
        const simultaneousCompoundIndexedAnimation: ?*SimultaneousCompoundIndexedAnimation = Inheritance.upcast(?*SimultaneousCompoundIndexedAnimation, Inheritance.cast(?*SimultaneousCompoundIndexedAnimation, indexedAnimationArray[@intCast(0)]));
        const animation: ?*Animation = Inheritance.upcast(?*Animation, Inheritance.call(simultaneousCompoundIndexedAnimation.?, "getAnimationInterfaceArray", .{  })[@intCast(1)]);
        self.initialX = Inheritance.call(animation.?, "getDx", .{  });
        self.initialY = Inheritance.call(animation.?, "getDy", .{  });
        return indexedAnimationArray;
    }
    

    // throws Exception
    pub fn set(self: *Self, gameLayer: ?*GDGameLayer, gdObject: ?*GDObject) void {
        const simultaneousCompoundIndexedAnimation: ?*SimultaneousCompoundIndexedAnimation = Inheritance.upcast(?*SimultaneousCompoundIndexedAnimation, Inheritance.cast(?*SimultaneousCompoundIndexedAnimation, Inheritance.call(gameLayer.?, "getIndexedAnimationInterfaceArray", .{  })[@intCast(0)]));
        const animation: ?*Animation = Inheritance.upcast(?*Animation, Inheritance.call(simultaneousCompoundIndexedAnimation.?, "getAnimationInterfaceArray", .{  })[@intCast(1)]);
        const softJoystickInterface: ?*SoftJoystickInterface = Inheritance.upcast(?*SoftJoystickInterface, Inheritance.cast(?*SoftJoystickInterface, gdObject));
        const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(softJoystickInterface.?, "getPoint", .{  }));
        if (Object.same(point, Inheritance.fieldPointer(PointFactory.getInstance().?, "ZERO_ZERO").*)) {
            _ = Inheritance.call(animation.?, "setDx", .{ self.initialX });
            _ = Inheritance.call(animation.?, "setDy", .{ self.initialY });
        } else {
            _ = Inheritance.call(animation.?, "setDx", .{ Inheritance.arithmetic(.subtract, Inheritance.arithmetic(.subtract, Inheritance.call(point.?, "getX", .{  }), Inheritance.call(gameLayer.?, "getXP", .{  })), (Inheritance.call(gameLayer.?, "getWidth", .{  }) >> @intCast(2))) });
            _ = Inheritance.call(animation.?, "setDy", .{ Inheritance.arithmetic(.subtract, Inheritance.arithmetic(.subtract, Inheritance.call(point.?, "getY", .{  }), Inheritance.call(gameLayer.?, "getYP", .{  })), (Inheritance.call(gameLayer.?, "getHeight", .{  }) >> @intCast(2))) });
        }
    }
};

