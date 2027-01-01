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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self) void {
        _ = &self;
        const featuredAnimationInterfaceFactoryInterfaceFactory: ?*FeaturedAnimationInterfaceFactoryInterfaceFactory = Inheritance.upcast(?*FeaturedAnimationInterfaceFactoryInterfaceFactory, (Inheritance.jx(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()) orelse return));
        _ = (Inheritance.jx(jcall_N65795: { const jcall_N65795_jo = featuredAnimationInterfaceFactoryInterfaceFactory; const jcall_N65795_ja = .{ (Inheritance.jx(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.create1(JavaRc.rd(Inheritance.Declaring(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "DEFAULT_EARLY_IMAGE_ANIMATIONS").DEFAULT_EARLY_IMAGE_ANIMATIONS))) orelse return) }; break :jcall_N65795 Inheritance.call((jcall_N65795_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N65795_ja); }) orelse return);
        _ = jcall_N65868: { const jcall_N65868_jo = featuredAnimationInterfaceFactoryInterfaceFactory; const jcall_N65868_ja = .{ (Inheritance.jx(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.create()) orelse return) }; break :jcall_N65868 Inheritance.call((jcall_N65868_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N65868_ja); };
    }
};

