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
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDAnimationBehaviorBaseFactory = @import("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.zig").GDAnimationBehaviorBaseFactory;
const GDSoftJoystickAnimationBehavior = @import("org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.zig").GDSoftJoystickAnimationBehavior;

pub const GDSoftJoystickAnimationBehaviorBaseFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory";
    base: GDAnimationBehaviorBaseFactory = undefined,
    pub var instance: ?*GDSoftJoystickAnimationBehaviorBaseFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDSoftJoystickAnimationBehaviorBaseFactory.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(GDAnimationBehaviorBaseFactory)) return true;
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*GDAnimationBehaviorBaseFactory {
        if (Self.jclinit()) return Inheritance.none(?*GDAnimationBehaviorBaseFactory);
        return Inheritance.upcast(?*GDAnimationBehaviorBaseFactory, Inheritance.upcast(?*GDAnimationBehaviorBaseFactory, JavaRc.rd(GDSoftJoystickAnimationBehaviorBaseFactory.instance)));
    }
    

    pub fn create_Method(self: *Self) ?*GDAnimationBehaviorBase {
        _ = &self;
        return Inheritance.upcast(?*GDAnimationBehaviorBase, GDSoftJoystickAnimationBehavior.create());
    }
};

