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
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDAnimationBehaviorBaseFactory = @import("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.zig").GDAnimationBehaviorBaseFactory;
const GDSoftJoystickAnimationBehavior = @import("org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.zig").GDSoftJoystickAnimationBehavior;

pub const GDSoftJoystickAnimationBehaviorBaseFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory";
    base: GDAnimationBehaviorBaseFactory = undefined,
    var instance: ?*GDSoftJoystickAnimationBehaviorBaseFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDSoftJoystickAnimationBehaviorBaseFactory.create();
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
        Inheritance.clinit(GDAnimationBehaviorBaseFactory);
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
        Inheritance.construct(&this.base, "create", .{});
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*GDAnimationBehaviorBaseFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDAnimationBehaviorBaseFactory, Inheritance.upcast(?*GDAnimationBehaviorBaseFactory, GDSoftJoystickAnimationBehaviorBaseFactory.instance));
    }
    

    pub fn create_Method(self: *Self) ?*GDAnimationBehaviorBase {
        _ = &self;
        return Inheritance.upcast(?*GDAnimationBehaviorBase, GDSoftJoystickAnimationBehavior.create());
    }
};

