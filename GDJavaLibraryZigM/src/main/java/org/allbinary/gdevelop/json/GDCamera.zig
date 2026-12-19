// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;

pub const GDCamera = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDCamera";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    defaultSize: bool = false,
    defaultViewport: bool = false,
    x1: f64 = 0.0,
    y1: f64 = 0.0,
    x2: f64 = 0.0,
    y2: f64 = 0.0,
    width: f64 = 0.0,
    height: f64 = 0.0,

    fn initFields(this: *Self) void {
        _ = this;
        
        
        
        
        
        
        
        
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
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        this.defaultSize = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "DEFAULT_SIZE").* });
        this.defaultViewport = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "DEFAULT_VIEWPORT").* });
        this.width = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "WIDTH").* });
        this.height = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "HEIGHT").* });
        this.x1 = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VIEWPORT_LEFT").* });
        this.y1 = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VIEWPORT_TOP").* });
        this.x2 = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VIEWPORT_RIGHT").* });
        this.y2 = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VIEWPORT_BOTTOM").* });
    }
};

