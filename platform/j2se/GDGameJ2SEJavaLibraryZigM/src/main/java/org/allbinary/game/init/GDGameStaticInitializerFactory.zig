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
const ResourceInitialization = @import("org/allbinary/game/resource/ResourceInitialization.zig").ResourceInitialization;
const GDGameJ2MEEarlyResourceInitialization = @import("org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.zig").GDGameJ2MEEarlyResourceInitialization;
const GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization = @import("org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.zig").GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization;
const GDGameJ2MEAnimationInterfaceFactoryResourceInitialization = @import("org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.zig").GDGameJ2MEAnimationInterfaceFactoryResourceInitialization;
const GDGameResourceInitialization = @import("org/allbinary/game/init/GDGameResourceInitialization.zig").GDGameResourceInitialization;
const J2MEGDGameStaticInitializer = @import("org/allbinary/game/init/J2MEGDGameStaticInitializer.zig").J2MEGDGameStaticInitializer;

pub const GDGameStaticInitializerFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.init.GDGameStaticInitializerFactory";
    base: BasicBuildGameInitializerFactory = undefined,
    var STATIC: ?*GameInitializationInterface = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        STATIC = Inheritance.upcast(?*GameInitializationInterface, Inheritance.callStatic(J2MEGDGameStaticInitializer, "create2", .{ (allocator.dupe(?*ResourceInitialization, &[_]?*ResourceInitialization{ Inheritance.upcast(?*ResourceInitialization, GDGameJ2MEEarlyResourceInitialization.create()), Inheritance.upcast(?*ResourceInitialization, GDGameResourceInitialization.create()), Inheritance.upcast(?*ResourceInitialization, GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.create()), Inheritance.upcast(?*ResourceInitialization, GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.create()) }) catch unreachable), 15 }));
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
        Inheritance.clinit(BasicBuildGameInitializerFactory);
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
    

    pub fn getInstance(self: *Self) ?*GameInitializationInterface {
        _ = &self;
        return Inheritance.upcast(?*GameInitializationInterface, Inheritance.upcast(?*GameInitializationInterface, GDGameStaticInitializerFactory.STATIC));
    }
};

