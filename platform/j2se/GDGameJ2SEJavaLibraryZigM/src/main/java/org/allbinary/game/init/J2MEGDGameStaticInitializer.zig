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
const GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.zig").GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
const FeaturedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.zig").FeaturedAnimationInterfaceFactoryInterfaceFactory;
const ResourceInitialization = @import("org/allbinary/game/resource/ResourceInitialization.zig").ResourceInitialization;
const GDGameStaticInitializer = @import("org/allbinary/game/init/GDGameStaticInitializer.zig").GDGameStaticInitializer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const J2MEGDGameStaticInitializer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.J2MEGDGameStaticInitializer";
    base: GDGameStaticInitializer = undefined,
    

    pub fn create2(resourceInitializationArray: []?*ResourceInitialization, portion: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(resourceInitializationArray, portion);
        return this;
    }

    pub fn jinit2(this: *Self, resourceInitializationArray: []?*ResourceInitialization, portion: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ resourceInitializationArray, portion }); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn initFeatureResources(self: *Self) void {
        _ = &self;
        _ = jcall_N65817: { const jcall_N65817_jo = (Inheritance.jx(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()) orelse return); const jcall_N65817_ja = .{ (Inheritance.jx(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.create1(JavaRc.rd(Inheritance.Declaring(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, "DEFAULT_IMAGE_ANIMATIONS").DEFAULT_IMAGE_ANIMATIONS))) orelse return) }; break :jcall_N65817 Inheritance.call((jcall_N65817_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N65817_ja); };
    }
};

