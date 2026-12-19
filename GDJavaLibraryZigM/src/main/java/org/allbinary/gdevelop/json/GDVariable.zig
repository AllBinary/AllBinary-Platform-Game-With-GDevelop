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
const ABHashMap = @import("org/allbinary/util/ABHashMap.zig").ABHashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const GDTypeFactory = @import("org/allbinary/gdevelop/json/GDTypeFactory.zig").GDTypeFactory;

pub const GDVariable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDVariable";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    @"type": ?*String = null,
    string: ?*String = null,
    value: f64 = 0.0,
    boolValue: bool = false,
    childVariableMap: ?*ABHashMap = null,
    childVariableList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        
        
        
        
        this.childVariableMap = ABHashMap.create();
        this.childVariableList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        const typeFactory: ?*GDTypeFactory = Inheritance.upcast(?*GDTypeFactory, GDTypeFactory.getInstance());
        this.@"type" = Inheritance.upcast(@TypeOf(this.@"type"), Inheritance.call(typeFactory.?, "get", .{ Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TYPE").* }) }));
        var string: ?*String = null;
        var value: f64 = 0.0;
        var boolValue: bool = false;
        if (Inheritance.call(typeFactory.?, "isPrimitive", .{ this.@"type" })) {
            if (Object.same(this.@"type", Inheritance.fieldPointer(typeFactory.?, "STRING").*)) {
                string = Inheritance.upcast(@TypeOf(string), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VALUE").* }));
                value = 0.0;
                boolValue = false;
            } else if (Object.same(this.@"type", Inheritance.fieldPointer(typeFactory.?, "NUMBER").*)) {
                string = Inheritance.upcast(@TypeOf(string), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
                value = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VALUE").* });
                boolValue = false;
            } else if (Object.same(this.@"type", Inheritance.fieldPointer(typeFactory.?, "BOOLEAN").*)) {
                string = Inheritance.upcast(@TypeOf(string), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
                value = 0.0;
                boolValue = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VALUE").* });
            } else {
                string = Inheritance.upcast(@TypeOf(string), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
                value = 0.0;
                boolValue = false;
            }
        } else {
            string = Inheritance.upcast(@TypeOf(string), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*);
            value = 0.0;
            boolValue = false;
            if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "CHILDREN").* })) {
                const variableJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "CHILDREN").* }));
                const size: i32 = Inheritance.call(variableJSONArray.?, "length", .{  });
                var childJSONObject: ?*JSONObject = null;
                {
                    var index: i32 = 0;
                    while (index < size) : (index += 1) {
                    childJSONObject = Inheritance.upcast(@TypeOf(childJSONObject), Inheritance.call(variableJSONArray.?, "getJSONObject", .{ index }));
                    if (Object.same(this.@"type", Inheritance.fieldPointer(typeFactory.?, "STRUCTURE").*)) {
                        _ = Inheritance.call(this.childVariableMap.?, "put", .{ Inheritance.call(childJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }), Inheritance.callStatic(GDVariable, "create1", .{ childJSONObject }) });
                    } else if (Object.same(this.@"type", Inheritance.fieldPointer(typeFactory.?, "ARRAY").*)) {
                        _ = Inheritance.call(this.childVariableList.?, "add", .{ Inheritance.callStatic(GDVariable, "create1", .{ childJSONObject }) });
                    }
                    }
                }
            }
        }
        this.string = string;
        this.value = value;
        this.boolValue = boolValue;
    }
};

