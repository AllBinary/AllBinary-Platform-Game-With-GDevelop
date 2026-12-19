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
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const NullRotationAnimationFactory = @import("org/allbinary/animation/NullRotationAnimationFactory.zig").NullRotationAnimationFactory;
const GroupFactory = @import("org/allbinary/game/identification/GroupFactory.zig").GroupFactory;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const RectangleFactory = @import("org/allbinary/graphics/RectangleFactory.zig").RectangleFactory;
const BasicArrayListUtil = @import("org/allbinary/util/BasicArrayListUtil.zig").BasicArrayListUtil;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDRotationBehaviorFactory = @import("org/allbinary/game/layer/GDRotationBehaviorFactory.zig").GDRotationBehaviorFactory;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const NullGDGameLayerFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.NullGDGameLayerFactory";
    base: GDGameLayerFactory = undefined,
    pub var NULL_GD_GAME_LAYER_FACTORY: ?*NullGDGameLayerFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_GD_GAME_LAYER_FACTORY = NullGDGameLayerFactory.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        Inheritance.clinit(GDGameLayerFactory);
        staticInit();
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create10", .{ Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }), Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }), Inheritance.fieldPointer(GroupFactory.getInstance().?, "NULL_GROUP_ARRAY").*, Inheritance.call(BasicArrayListUtil.getInstance().?, "getImmutableInstance", .{  }), (allocator.dupe(?*AnimationInterfaceFactoryInterface, &[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, NullRotationAnimationFactory.getFactoryInstance()) }) catch unreachable), (allocator.dupe(?*BasicAnimationInterfaceFactoryInterface, &[_]?*BasicAnimationInterfaceFactoryInterface{ Inheritance.upcast(?*BasicAnimationInterfaceFactoryInterface, NullRotationAnimationFactory.getFactoryInstance()) }) catch unreachable), (jclinit_N66025: { Inheritance.clinit(RectangleFactory); break :jclinit_N66025 Inheritance.Declaring(RectangleFactory, "SINGLETON").SINGLETON; }), (jclinit_N66041: { Inheritance.clinit(RectangleFactory); break :jclinit_N66041 Inheritance.Declaring(RectangleFactory, "ARRAY_OF_ARRAYS").ARRAY_OF_ARRAYS; }), GDRotationBehaviorFactory.getInstance(), false });
        Inheritance.bindOverrides(this);
    }
    

    pub fn create_Method(self: *Self, gdObject: ?*GDObject) ?*GDGameLayer {
        _ = gdObject;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

