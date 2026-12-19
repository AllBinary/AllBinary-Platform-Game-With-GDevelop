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
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDDirection = @import("org/allbinary/gdevelop/extensions/builtin/sprite/GDDirection.zig").GDDirection;

pub const GDAnimation = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.sprite.GDAnimation";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    name: ?*String = null,
    useMultipleDirections: bool = false,
    directionList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        
        
        this.directionList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        this.useMultipleDirections = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(projectStrings.?, "USE_MULTIPLE_DIRECTIONS").* });
        const jsonArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(projectStrings.?, "DIRECTIONS").* }));
        const size: i32 = Inheritance.call(jsonArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(this.directionList.?, "add", .{ Inheritance.callStatic(GDDirection, "create1", .{ Inheritance.call(jsonArray.?, "getJSONObject", .{ index }) }) });
            }
        }
    }
};

