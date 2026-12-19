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
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;

pub const GDResourceFolder = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDResourceFolder";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    name: ?*String = null,
    resourceList: ?*BasicArrayList = null,
    const RESOURCES: ?*String = String.literal("Resources: ");

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        this.resourceList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        this.name = Inheritance.upcast(@TypeOf(this.name), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }));
        const jsonArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "RESOURCES").* }));
        const size: i32 = Inheritance.call(jsonArray.?, "length", .{  });
        var nextJSONObject: ?*JSONObject = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(jsonArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(this.resourceList.?, "add", .{ Inheritance.call(nextJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }) });
            }
        }
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.plus(GDResourceFolder.RESOURCES, Inheritance.call(this.resourceList.?, "size", .{  })), this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").* });
    }
};

