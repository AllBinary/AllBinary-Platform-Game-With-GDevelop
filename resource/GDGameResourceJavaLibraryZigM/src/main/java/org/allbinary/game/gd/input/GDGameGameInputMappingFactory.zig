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
// package org.allbinary.game.gd.input

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GameKeyFactory = @import("org/allbinary/game/input/GameKeyFactory.zig").GameKeyFactory;
const GameInputMapping = @import("org/allbinary/game/input/mapping/GameInputMapping.zig").GameInputMapping;

pub const GDGameGameInputMappingFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.gd.input.GDGameGameInputMappingFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    gameInputMappingArray: []?*GameInputMapping = &.{},
    var SINGLETON: ?*GDGameGameInputMappingFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        SINGLETON = GDGameGameInputMappingFactory.create();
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
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.gameInputMappingArray = array_N65772: { const array_N65772_array = Inheritance.allocateArray(?*GameInputMapping, @intCast(7)) catch unreachable; @memset(array_N65772_array, null); break :array_N65772 array_N65772_array; };
    }
    

    pub fn getInstance() ?*GDGameGameInputMappingFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDGameGameInputMappingFactory, Inheritance.upcast(?*GDGameGameInputMappingFactory, GDGameGameInputMappingFactory.SINGLETON));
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
        this.initFields();
        const gameKeyFactory: ?*GameKeyFactory = Inheritance.upcast(?*GameKeyFactory, GameKeyFactory.getInstance());
        this.gameInputMappingArray[@intCast(0)] = Inheritance.upcast(@TypeOf(this.gameInputMappingArray[@intCast(0)]), Inheritance.callStatic(GameInputMapping, "create2", .{ String.literal("Fire"), Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM1").* }));
        this.gameInputMappingArray[@intCast(1)] = Inheritance.upcast(@TypeOf(this.gameInputMappingArray[@intCast(1)]), Inheritance.callStatic(GameInputMapping, "create2", .{ String.literal("Up"), Inheritance.fieldPointer(gameKeyFactory.?, "UP").* }));
        this.gameInputMappingArray[@intCast(2)] = Inheritance.upcast(@TypeOf(this.gameInputMappingArray[@intCast(2)]), Inheritance.callStatic(GameInputMapping, "create2", .{ String.literal("Left"), Inheritance.fieldPointer(gameKeyFactory.?, "LEFT").* }));
        this.gameInputMappingArray[@intCast(3)] = Inheritance.upcast(@TypeOf(this.gameInputMappingArray[@intCast(3)]), Inheritance.callStatic(GameInputMapping, "create2", .{ String.literal("Right"), Inheritance.fieldPointer(gameKeyFactory.?, "RIGHT").* }));
        this.gameInputMappingArray[@intCast(4)] = Inheritance.upcast(@TypeOf(this.gameInputMappingArray[@intCast(4)]), Inheritance.callStatic(GameInputMapping, "create2", .{ String.literal("Down"), Inheritance.fieldPointer(gameKeyFactory.?, "DOWN").* }));
        this.gameInputMappingArray[@intCast(5)] = Inheritance.upcast(@TypeOf(this.gameInputMappingArray[@intCast(5)]), Inheritance.callStatic(GameInputMapping, "create2", .{ String.literal("Zoom Out"), Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM3").* }));
        this.gameInputMappingArray[@intCast(6)] = Inheritance.upcast(@TypeOf(this.gameInputMappingArray[@intCast(6)]), Inheritance.callStatic(GameInputMapping, "create2", .{ String.literal("Zoom In"), Inheritance.fieldPointer(gameKeyFactory.?, "KEY_NUM0").* }));
    }
    

    pub fn get(self: *Self) []?*GameInputMapping {
        return self.gameInputMappingArray;
    }
};

