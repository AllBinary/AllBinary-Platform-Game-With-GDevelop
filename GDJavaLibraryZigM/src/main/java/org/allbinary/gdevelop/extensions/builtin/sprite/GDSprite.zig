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
const GDPoint = @import("org/allbinary/gdevelop/extensions/builtin/sprite/GDPoint.zig").GDPoint;
const GDPolygon2d = @import("org/allbinary/gdevelop/extensions/builtin/sprite/GDPolygon2d.zig").GDPolygon2d;

pub const GDSprite = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    hasCustomCollisionMask: bool = false,
    imageAsString: ?*String = null,
    pointList: ?*BasicArrayList = null,
    originPoint: ?*GDPoint = null,
    centerPoint: ?*GDPoint = null,
    polygon2dList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        
        
        this.pointList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        
        
        this.polygon2dList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        this.hasCustomCollisionMask = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(projectStrings.?, "HAS_CUSTOM_COLLISION_MASK").* });
        this.imageAsString = Inheritance.upcast(@TypeOf(this.imageAsString), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(projectStrings.?, "IMAGE").* }));
        const jsonArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(projectStrings.?, "POINTS").* }));
        const size: i32 = Inheritance.call(jsonArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(this.pointList.?, "add", .{ Inheritance.callStatic(GDPoint, "create1", .{ Inheritance.call(jsonArray.?, "getJSONObject", .{ index }) }) });
            }
        }
        this.originPoint = Inheritance.callStatic(GDPoint, "create1", .{ Inheritance.call(jsonObject.?, "getJSONObject", .{ Inheritance.fieldPointer(projectStrings.?, "ORIGIN_POINTS").* }) });
        this.centerPoint = Inheritance.callStatic(GDPoint, "create1", .{ Inheritance.call(jsonObject.?, "getJSONObject", .{ Inheritance.fieldPointer(projectStrings.?, "CENTER_POINTS").* }) });
        const polygon2dJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(projectStrings.?, "CUSTOM_COLLISION_MASK").* }));
        const size2: i32 = Inheritance.call(polygon2dJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size2) : (index += 1) {
            _ = Inheritance.call(this.polygon2dList.?, "add", .{ Inheritance.callStatic(GDPolygon2d, "create1", .{ Inheritance.call(polygon2dJSONArray.?, "getJSONArray", .{ index }) }) });
            }
        }
    }
};

