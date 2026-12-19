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
// package org.allbinary.game.layout

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const CallCountGDNodeStats = @import("org/allbinary/game/layout/CallCountGDNodeStats.zig").CallCountGDNodeStats;
const CallStackGDNodeStats = @import("org/allbinary/game/layout/CallStackGDNodeStats.zig").CallStackGDNodeStats;

pub const GDNodeStatsFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDNodeStatsFactory";
    base: BaseGDNodeStats = undefined,
    callCountGDNodeStats: ?*CallCountGDNodeStats = null,
    callStackGDNodeStats: ?*CallStackGDNodeStats = null,
    var instance: ?*BaseGDNodeStats = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = BaseGDNodeStats.create();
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
        Inheritance.clinit(BaseGDNodeStats);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.callCountGDNodeStats = CallCountGDNodeStats.create();
        this.callStackGDNodeStats = CallStackGDNodeStats.create();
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
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getInstance() ?*BaseGDNodeStats {
        Self.jclinit();
        return Inheritance.upcast(?*BaseGDNodeStats, Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.instance));
    }
    

    pub fn reset(self: *Self) void {
        _ = Inheritance.call(self.callCountGDNodeStats.?, "reset", .{  });
        _ = Inheritance.call(self.callStackGDNodeStats.?, "reset", .{  });
    }
    

    pub fn push(self: *Self, index: i32, name: i32) void {
        _ = Inheritance.call(self.callCountGDNodeStats.?, "push", .{ index, name });
        _ = Inheritance.call(self.callStackGDNodeStats.?, "push", .{ index, name });
    }
    

    pub fn log(self: *Self, stringBuilder: ?*StringMaker, anyType: ?Object) void {
        _ = Inheritance.call(self.callCountGDNodeStats.?, "log", .{ stringBuilder });
        _ = Inheritance.call(self.callStackGDNodeStats.?, "log", .{ stringBuilder, anyType });
    }
};

