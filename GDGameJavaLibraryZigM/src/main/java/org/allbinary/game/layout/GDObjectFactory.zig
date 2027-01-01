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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDObjectFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDObjectFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},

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
    }
    

    pub fn get(self: *Self, width: i32, height: i32, name: ?*String) ?*GDObject {
        _ = width;
        _ = height;
        _ = name;
        _ = &self;
        const JReturn_1 = ?*GDObject;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_1))); return Inheritance.none(JReturn_1); }
    }
};

