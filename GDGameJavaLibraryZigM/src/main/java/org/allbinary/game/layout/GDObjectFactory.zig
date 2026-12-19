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
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDObjectFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDObjectFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn get(self: *Self, width: i32, height: i32, name: ?*String) ?*GDObject {
        _ = width;
        _ = height;
        _ = name;
        _ = &self;
        std.debug.panic("{any}", .{error.RuntimeException});
    }
};

