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
// package org.allbinary.game.layer.special

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const TempMovementBehavior = @import("org/allbinary/game/layer/special/TempMovementBehavior.zig").TempMovementBehavior;

pub const TempMovementBehaviorFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.special.TempMovementBehaviorFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    movementBehavior: ?*TempMovementBehavior = null,
    var instance: ?*TempMovementBehaviorFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TempMovementBehaviorFactory.create();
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
        this.movementBehavior = Inheritance.upcast(?*TempMovementBehavior, (jclinit_N65712: { Inheritance.clinit(TempMovementBehavior); break :jclinit_N65712 Inheritance.Declaring(TempMovementBehavior, "NULL_TEMP_MOVEMENT_BEHAVIOR").NULL_TEMP_MOVEMENT_BEHAVIOR; }));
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
    }
    

    pub fn getInstance() ?*TempMovementBehaviorFactory {
        Self.jclinit();
        return Inheritance.upcast(?*TempMovementBehaviorFactory, Inheritance.upcast(?*TempMovementBehaviorFactory, TempMovementBehaviorFactory.instance));
    }
};

