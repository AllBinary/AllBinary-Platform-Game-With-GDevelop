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
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;

pub const TempGameLayerUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.special.TempGameLayerUtil";
    pub const java_numeric_methods = .{ .{ "clear2", "clear2" }, };
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    gameLayerArray: []?*CollidableCompositeLayer = &.{},
    var instance: ?*TempGameLayerUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = TempGameLayerUtil.create();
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
        this.gameLayerArray = array_N65749: { const array_N65749_array = Inheritance.allocateArray(?*CollidableCompositeLayer, @intCast(5)) catch unreachable; @memset(array_N65749_array, null); break :array_N65749 array_N65749_array; };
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
    

    pub fn getInstance() ?*TempGameLayerUtil {
        Self.jclinit();
        return Inheritance.upcast(?*TempGameLayerUtil, Inheritance.upcast(?*TempGameLayerUtil, TempGameLayerUtil.instance));
    }
    

    pub fn clear(self: *Self) void {
        {
            var index: i32 = 0;
            while (index < 5) : (index += 1) {
            self.gameLayerArray[@intCast(index)] = Inheritance.upcast(@TypeOf(self.gameLayerArray[@intCast(index)]), null);
            }
        }
    }
    

    pub fn clear2(self: *Self) void {
        _ = Inheritance.call(self, "clear", .{  });
    }
};

