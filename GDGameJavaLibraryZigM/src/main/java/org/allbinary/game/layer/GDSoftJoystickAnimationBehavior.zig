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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Animation = @import("org/allbinary/animation/Animation.zig").Animation;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const SimultaneousCompoundIndexedAnimation = @import("org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.zig").SimultaneousCompoundIndexedAnimation;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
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
        JavaRc.store(&this.touchMotionGestureFactory, Inheritance.upcast(?*TouchMotionGestureFactory, (Inheritance.jx(TouchMotionGestureFactory.getInstance()) orelse return)));
        
        
    }

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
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
        const JReturn_1 = []?*IndexedAnimation;
        const indexedAnimationArray: []?*IndexedAnimation = (Inheritance.jx(self.base.init(gdObject, animationInterfaceFactoryInterfaceArray)) orelse return Inheritance.none(JReturn_1));
        const simultaneousCompoundIndexedAnimation: ?*SimultaneousCompoundIndexedAnimation = Inheritance.upcast(?*SimultaneousCompoundIndexedAnimation, (Inheritance.jx(Inheritance.cast(?*SimultaneousCompoundIndexedAnimation, JavaRc.rd((Inheritance.at(indexedAnimationArray, 0) orelse return Inheritance.none(JReturn_1)).*))) orelse return Inheritance.none(JReturn_1)));
        const animation: ?*Animation = Inheritance.upcast(?*Animation, JavaRc.rd((Inheritance.at((Inheritance.jx((simultaneousCompoundIndexedAnimation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).getAnimationInterfaceArray()) orelse return Inheritance.none(JReturn_1)), 1) orelse return Inheritance.none(JReturn_1)).*));
        if ((Inheritance.jx(((Inheritance.jx(GDConfig.getInstance()) orelse return Inheritance.none(JReturn_1)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }).isFingerControls()) orelse return Inheritance.none(JReturn_1))) {
            _ = (Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "setDx", .{ (Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "width").* >> 2) })) orelse return Inheritance.none(JReturn_1));
            _ = (Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "setDy", .{ (Inheritance.fieldPointer((gdObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "height").* >> 2) })) orelse return Inheritance.none(JReturn_1));
        }
        self.initialX = (Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "getDx", .{  })) orelse return Inheritance.none(JReturn_1));
        self.initialY = (Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "getDy", .{  })) orelse return Inheritance.none(JReturn_1));
        return indexedAnimationArray;
    }
    

    // throws Exception
    pub fn set(self: *Self, gameLayer: ?*GDGameLayer, gdObject: ?*GDObject) void {
        const simultaneousCompoundIndexedAnimation: ?*SimultaneousCompoundIndexedAnimation = Inheritance.upcast(?*SimultaneousCompoundIndexedAnimation, (Inheritance.jx(Inheritance.cast(?*SimultaneousCompoundIndexedAnimation, JavaRc.rd((Inheritance.at((Inheritance.jx((gameLayer orelse { Inheritance.raiseNull(); return; }).getIndexedAnimationInterfaceArray()) orelse return), 0) orelse return).*))) orelse return));
        const animation: ?*Animation = Inheritance.upcast(?*Animation, JavaRc.rd((Inheritance.at((Inheritance.jx((simultaneousCompoundIndexedAnimation orelse { Inheritance.raiseNull(); return; }).getAnimationInterfaceArray()) orelse return), 1) orelse return).*));
        const softJoystickInterface: ?*SoftJoystickInterface = Inheritance.upcast(?*SoftJoystickInterface, (Inheritance.jx(Inheritance.cast(?*SoftJoystickInterface, gdObject)) orelse return));
        const point: ?*GPoint = Inheritance.upcast(?*GPoint, (Inheritance.jx(Inheritance.call((softJoystickInterface orelse { Inheritance.raiseNull(); return; }), "getPoint", .{  })) orelse return));
        if (Object.same(point, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(PointFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "ZERO_ZERO").*))) {
            _ = (Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return; }), "setDx", .{ self.initialX })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((animation orelse { Inheritance.raiseNull(); return; }), "setDy", .{ self.initialY })) orelse return);
        } else {
            _ = (Inheritance.jx(jcall_N66955: { const jcall_N66955_jo = animation; const jcall_N66955_ja = .{ (((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((gameLayer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)) -% (((Inheritance.jx(Inheritance.call((gameLayer orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return) >> 2))) }; break :jcall_N66955 Inheritance.call((jcall_N66955_jo orelse { Inheritance.raiseNull(); return; }), "setDx", jcall_N66955_ja); }) orelse return);
            _ = (Inheritance.jx(jcall_N67087: { const jcall_N67087_jo = animation; const jcall_N67087_ja = .{ (((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((gameLayer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)) -% (((Inheritance.jx(Inheritance.call((gameLayer orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return) >> 2))) }; break :jcall_N67087 Inheritance.call((jcall_N67087_jo orelse { Inheritance.raiseNull(); return; }), "setDy", jcall_N67087_ja); }) orelse return);
        }
    }
};

