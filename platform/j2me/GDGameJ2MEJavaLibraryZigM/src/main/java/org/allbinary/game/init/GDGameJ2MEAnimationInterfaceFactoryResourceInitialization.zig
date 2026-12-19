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
const GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.zig").GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
const GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.zig").GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
const FeaturedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.zig").FeaturedAnimationInterfaceFactoryInterfaceFactory;
const GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.zig").GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
const ResourceInitialization = @import("org/allbinary/game/resource/ResourceInitialization.zig").ResourceInitialization;
const TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.zig").TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory;
const TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.zig").TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameJ2MEAnimationInterfaceFactoryResourceInitialization = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization";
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
        _ = Inheritance.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().?, "add", .{ TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.createFactory() });
        _ = Inheritance.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().?, "add", .{ Inheritance.callStatic(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, "create1", .{ (jclinit_N65931: { Inheritance.clinit(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory); break :jclinit_N65931 Inheritance.Declaring(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "DEFAULT_EARLY_IMAGE_ANIMATIONS").DEFAULT_EARLY_IMAGE_ANIMATIONS; }) }) });
        _ = Inheritance.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().?, "add", .{ TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.create() });
        _ = Inheritance.call(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().?, "add", .{ GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.create() });
    }
};

