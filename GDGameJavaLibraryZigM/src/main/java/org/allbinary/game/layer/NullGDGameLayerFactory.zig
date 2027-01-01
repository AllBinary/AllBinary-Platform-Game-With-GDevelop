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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
        JavaRc.store(&NULL_GD_GAME_LAYER_FACTORY, (Inheritance.jx(NullGDGameLayerFactory.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.NullGDGameLayerFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.NullGDGameLayerFactory");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(GDGameLayerFactory)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }
    

    pub fn create() *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create10", .{ (Inheritance.jx(((Inheritance.jx(BasicArrayListUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getImmutableInstance()) orelse return), (Inheritance.jx(((Inheritance.jx(BasicArrayListUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getImmutableInstance()) orelse return), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GroupFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "NULL_GROUP_ARRAY").*), (Inheritance.jx(((Inheritance.jx(BasicArrayListUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).getImmutableInstance()) orelse return), Inheritance.arrayDupe(?*AnimationInterfaceFactoryInterface, &[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, (Inheritance.jx(NullRotationAnimationFactory.getFactoryInstance()) orelse return)) }), Inheritance.arrayDupe(?*BasicAnimationInterfaceFactoryInterface, &[_]?*BasicAnimationInterfaceFactoryInterface{ Inheritance.upcast(?*BasicAnimationInterfaceFactoryInterface, (Inheritance.jx(NullRotationAnimationFactory.getFactoryInstance()) orelse return)) }), JavaRc.rd((jclinit_N66114: { if (Inheritance.initialize(RectangleFactory)) return; break :jclinit_N66114 Inheritance.Declaring(RectangleFactory, "SINGLETON").SINGLETON; })), JavaRc.rd((jclinit_N66133: { if (Inheritance.initialize(RectangleFactory)) return; break :jclinit_N66133 Inheritance.Declaring(RectangleFactory, "ARRAY_OF_ARRAYS").ARRAY_OF_ARRAYS; })), (Inheritance.jx(GDRotationBehaviorFactory.getInstance()) orelse return), false }); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    pub fn create_Method(self: *Self, gdObject: ?*GDObject) ?*GDGameLayer {
        _ = gdObject;
        _ = &self;
        const JReturn_2 = ?*GDGameLayer;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_2))); return Inheritance.none(JReturn_2); }
    }
};

