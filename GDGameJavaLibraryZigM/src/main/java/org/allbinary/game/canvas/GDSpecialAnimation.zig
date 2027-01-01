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
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GDSceneGlobals = @import("org/allbinary/game/canvas/GDSceneGlobals.zig").GDSceneGlobals;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDSpecialAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDSpecialAnimation";
    base: SpecialAnimation = undefined,
    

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
        Inheritance.construct(&this.base, "create1", .{ (Inheritance.jx(AnimationBehavior.getInstance()) orelse return) }); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    pub fn getGlobals(self: *Self) ?*GDSceneGlobals {
        _ = &self;
        const JReturn_2 = ?*GDSceneGlobals;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_2))); return Inheritance.none(JReturn_2); }
    }
};

