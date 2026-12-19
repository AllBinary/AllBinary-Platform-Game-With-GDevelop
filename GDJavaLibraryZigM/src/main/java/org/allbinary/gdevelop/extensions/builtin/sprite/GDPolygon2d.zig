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
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;

pub const GDPolygon2d = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    pointList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        this.pointList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }
    

    pub fn create1(jsonArray: ?*JSONArray) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(jsonArray);
        return this;
    }

    pub fn jinit1(this: *Self, jsonArray: ?*JSONArray) void {
        _ = &this;
        this.initFields();
        const pointFactory: ?*PointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        const projectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        const size: i32 = Inheritance.call(jsonArray.?, "length", .{  });
        var jsonObject: ?*JSONObject = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            jsonObject = Inheritance.upcast(@TypeOf(jsonObject), Inheritance.call(jsonArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(this.pointList.?, "add", .{ Inheritance.call(pointFactory.?, "createXY", .{ Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(projectStrings.?, "X").* }), Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(projectStrings.?, "Y").* }) }) });
            }
        }
    }
};

