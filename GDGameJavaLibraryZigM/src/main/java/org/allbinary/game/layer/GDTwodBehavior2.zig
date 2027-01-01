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
// package org.allbinary.game.layer

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDTwodBehavior = @import("org/allbinary/game/layer/GDTwodBehavior.zig").GDTwodBehavior;

pub const GDTwodBehavior2 = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.GDTwodBehavior2";
    base: GDTwodBehavior = undefined,
    rotationRemainder: f32 = 0.0,

    fn initFields(this: *Self) void {
        _ = this;
        
    }
    

    pub fn create1(animationBehavior: ?*GDAnimationBehaviorBase) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1(animationBehavior);
        return this;
    }

    pub fn jinit1(this: *Self, animationBehavior: ?*GDAnimationBehaviorBase) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ animationBehavior }); if (Inheritance.thrown()) return;
        this.initFields();
        Inheritance.bindOverrides(this);
    }
};

