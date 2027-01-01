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
// package org.allbinary.game.combat.destroy

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;

pub const GDDestroyableSimpleBehavior = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior";
    base: DestroyableSimpleBehavior = undefined,
    logUtil: ?*LogUtil = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
    }
    

    pub fn create1(ownerLayer: ?*CollidableCompositeLayer) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1(ownerLayer);
        return this;
    }

    pub fn jinit1(this: *Self, ownerLayer: ?*CollidableCompositeLayer) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ ownerLayer }); if (Inheritance.thrown()) return;
        this.initFields(); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    pub fn setDestroyed(self: *Self, destroyed: bool) void {
        _ = self.base.setDestroyed(destroyed);
    }
};

