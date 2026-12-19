// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;

pub const GDPoint = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    name: ?*String = null,
    automatic: bool = false,
    x: i32 = 0,
    y: i32 = 0,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
        
        
    }
    

    pub fn create1(jsonObject: ?*JSONObject) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(jsonObject);
        return this;
    }

    pub fn jinit1(this: *Self, jsonObject: ?*JSONObject) void {
        _ = &this;
        this.initFields();
        const projectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        this.name = Inheritance.upcast(@TypeOf(this.name), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(projectStrings.?, "NAME").* }));
        var automatic: bool = false;
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(projectStrings.?, "AUTOMATIC").* })) {
            automatic = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(projectStrings.?, "AUTOMATIC").* });
        }
        this.automatic = automatic;
        this.x = Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(projectStrings.?, "X").* });
        this.y = Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(projectStrings.?, "Y").* });
    }
};

