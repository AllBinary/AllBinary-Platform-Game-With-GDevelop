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
// package org.allbinary.game.init

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.zig").GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
const GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.zig").GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
const FeaturedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.zig").FeaturedAnimationInterfaceFactoryInterfaceFactory;
const ResourceInitialization = @import("org/allbinary/game/resource/ResourceInitialization.zig").ResourceInitialization;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization";
    base: ResourceInitialization = undefined,
    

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
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self) void {
        _ = &self;
        const featuredAnimationInterfaceFactoryInterfaceFactory: ?*FeaturedAnimationInterfaceFactoryInterfaceFactory = Inheritance.upcast(?*FeaturedAnimationInterfaceFactoryInterfaceFactory, FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance());
        _ = Inheritance.call(featuredAnimationInterfaceFactoryInterfaceFactory.?, "add", .{ Inheritance.callStatic(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "create1", .{ (jclinit_N65811: { Inheritance.clinit(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory); break :jclinit_N65811 Inheritance.Declaring(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "DEFAULT_EARLY_IMAGE_ANIMATIONS").DEFAULT_EARLY_IMAGE_ANIMATIONS; }) }) });
        _ = Inheritance.call(featuredAnimationInterfaceFactoryInterfaceFactory.?, "add", .{ GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.create() });
    }
};

