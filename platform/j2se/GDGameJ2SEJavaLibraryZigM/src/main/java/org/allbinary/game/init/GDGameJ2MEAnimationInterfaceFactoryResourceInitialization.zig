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
const GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.zig").GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
const FeaturedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.zig").FeaturedAnimationInterfaceFactoryInterfaceFactory;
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
        _ = (Inheritance.jx(jcall_N65869: { const jcall_N65869_jo = featuredAnimationInterfaceFactoryInterfaceFactory; const jcall_N65869_ja = .{ (Inheritance.jx(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.create1(JavaRc.rd(Inheritance.Declaring(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, "DEFAULT_IMAGE_ANIMATIONS").DEFAULT_IMAGE_ANIMATIONS))) orelse return) }; break :jcall_N65869 Inheritance.call((jcall_N65869_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N65869_ja); }) orelse return);
        _ = jcall_N65942: { const jcall_N65942_jo = featuredAnimationInterfaceFactoryInterfaceFactory; const jcall_N65942_ja = .{ (Inheritance.jx(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.create()) orelse return) }; break :jcall_N65942 Inheritance.call((jcall_N65942_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N65942_ja); };
    }
};

