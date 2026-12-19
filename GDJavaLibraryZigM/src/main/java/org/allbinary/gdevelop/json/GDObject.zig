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
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDBehavior = @import("org/allbinary/gdevelop/json/GDBehavior.zig").GDBehavior;
const GDEffect = @import("org/allbinary/gdevelop/json/GDEffect.zig").GDEffect;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const GDVariable = @import("org/allbinary/gdevelop/json/GDVariable.zig").GDVariable;

pub const GDObject = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDObject";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    jsonObject: ?*JSONObject = null,
    @"type": ?*String = null,
    name: ?*String = null,
    tags: ?*String = null,
    variableList: ?*BasicArrayList = null,
    effectsList: ?*BasicArrayList = null,
    behaviorContentList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        
        
        
        this.tags = null;
        this.variableList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.effectsList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.behaviorContentList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }
    

    pub fn create2(@"type": ?*String, jsonObject: ?*JSONObject) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(@"type", jsonObject);
        return this;
    }

    pub fn jinit2(this: *Self, @"type": ?*String, jsonObject: ?*JSONObject) void {
        _ = &this;
        this.initFields();
        this.jsonObject = jsonObject;
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        this.@"type" = @"type";
        this.name = Inheritance.upcast(@TypeOf(this.name), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }));
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TAGS").* })) {
            this.tags = Inheritance.upcast(@TypeOf(this.tags), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TAGS").* }));
        } else {
            this.tags = Inheritance.upcast(@TypeOf(this.tags), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
        }
        const variableJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VARIABLES").* }));
        var size: i32 = Inheritance.call(variableJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(this.variableList.?, "add", .{ Inheritance.callStatic(GDVariable, "create1", .{ Inheritance.call(variableJSONArray.?, "getJSONObject", .{ index }) }) });
            }
        }
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EFFECTS").* })) {
            const effectsJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EFFECTS").* }));
            size = Inheritance.call(effectsJSONArray.?, "length", .{  });
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                _ = Inheritance.call(this.effectsList.?, "add", .{ Inheritance.callStatic(GDEffect, "create1", .{ Inheritance.call(effectsJSONArray.?, "getJSONObject", .{ index }) }) });
                }
            }
        }
        const behaviorsJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "BEHAVIORS").* }));
        size = Inheritance.call(behaviorsJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(this.behaviorContentList.?, "add", .{ Inheritance.callStatic(GDBehavior, "create1", .{ Inheritance.call(behaviorsJSONArray.?, "getJSONObject", .{ index }) }) });
            }
        }
    }
};

