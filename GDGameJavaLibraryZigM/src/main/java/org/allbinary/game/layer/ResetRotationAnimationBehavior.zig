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
const IndexedAnimation = @import("org/allbinary/animation/IndexedAnimation.zig").IndexedAnimation;
const FrameUtil = @import("org/allbinary/math/FrameUtil.zig").FrameUtil;
const ResetAnimationBehavior = @import("org/allbinary/game/layer/ResetAnimationBehavior.zig").ResetAnimationBehavior;

pub const ResetRotationAnimationBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.ResetRotationAnimationBehavior";
    base: ResetAnimationBehavior = undefined,
    frameUtil: ?*FrameUtil = null,
    var instance: ?*ResetRotationAnimationBehavior = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = ResetRotationAnimationBehavior.create();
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
        Inheritance.clinit(ResetAnimationBehavior);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.frameUtil = Inheritance.upcast(?*FrameUtil, FrameUtil.getInstance());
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
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*ResetRotationAnimationBehavior {
        Self.jclinit();
        return Inheritance.upcast(?*ResetRotationAnimationBehavior, Inheritance.upcast(?*ResetRotationAnimationBehavior, ResetRotationAnimationBehavior.instance));
    }
    

    pub fn resetAnimation(self: *Self, indexedAnimationInterfaceArray: []?*IndexedAnimation, animationIndex: i32) void {
        _ = Inheritance.call(indexedAnimationInterfaceArray[@intCast(animationIndex)].?, "setFrame", .{ Inheritance.call(self.frameUtil.?, "getFrameForAngle", .{ Inheritance.number(i16, 0), 1 }) });
    }
};

