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
    pub var STATIC: ?*GameInitializationInterface = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&STATIC, Inheritance.upcast(?*GameInitializationInterface, (Inheritance.jx(J2MEGDGameStaticInitializer.create2(Inheritance.arrayDupe(?*ResourceInitialization, &[_]?*ResourceInitialization{ Inheritance.upcast(?*ResourceInitialization, (Inheritance.jx(GDGameJ2MEEarlyResourceInitialization.create()) orelse return)), Inheritance.upcast(?*ResourceInitialization, (Inheritance.jx(GDGameResourceInitialization.create()) orelse return)), Inheritance.upcast(?*ResourceInitialization, (Inheritance.jx(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.create()) orelse return)), Inheritance.upcast(?*ResourceInitialization, (Inheritance.jx(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.create()) orelse return)) }), 15)) orelse return)));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.init.GDGameStaticInitializerFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.init.GDGameStaticInitializerFactory");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        if (Inheritance.initialize(BasicBuildGameInitializerFactory)) return true;
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    pub fn create() *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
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
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance(self: *Self) ?*GameInitializationInterface {
        _ = &self;
        return Inheritance.upcast(?*GameInitializationInterface, Inheritance.upcast(?*GameInitializationInterface, JavaRc.rd(GDGameStaticInitializerFactory.STATIC)));
    }
};

