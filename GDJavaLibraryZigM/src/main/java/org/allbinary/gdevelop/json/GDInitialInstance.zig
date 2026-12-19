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
const ABHashMap = @import("org/allbinary/util/ABHashMap.zig").ABHashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const GDVariable = @import("org/allbinary/gdevelop/json/GDVariable.zig").GDVariable;
const Double = @import("java/lang/Double.zig").Double;

pub const GDInitialInstance = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDInitialInstance";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    numberPropertiesMap: ?*ABHashMap = null,
    stringPropertiesMap: ?*ABHashMap = null,
    name: ?*String = null,
    x: f64 = 0.0,
    y: f64 = 0.0,
    angle: f64 = 0.0,
    zOrder: i32 = 0,
    layer: ?*String = null,
    personalizedSize: bool = false,
    width: f64 = 0.0,
    height: f64 = 0.0,
    initialVariableList: ?*BasicArrayList = null,
    persistentUuid: ?*String = null,

    fn initFields(this: *Self) void {
        this.numberPropertiesMap = ABHashMap.create();
        this.stringPropertiesMap = ABHashMap.create();
        
        
        
        
        
        
        
        
        
        this.initialVariableList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        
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
        this.x = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "X").* });
        this.y = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "Y").* });
        this.angle = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "ANGLE").* });
        this.zOrder = Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "Z_ORDER").* });
        this.personalizedSize = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "CUSTOM_SIZE").* });
        this.layer = Inheritance.upcast(@TypeOf(this.layer), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "LAYER").* }));
        this.width = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "WIDTH").* });
        this.height = Inheritance.call(jsonObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "HEIGHT").* });
        this.persistentUuid = Inheritance.upcast(@TypeOf(this.persistentUuid), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "PERSISTED_UUID").* }));
        const numberPropertiesJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NUMBER_PROPERTIES").* }));
        var size: i32 = Inheritance.call(numberPropertiesJSONArray.?, "length", .{  });
        var nextJSONObject: ?*JSONObject = null;
        var name: ?*String = null;
        var valueAsDouble: ?*Double = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(numberPropertiesJSONArray.?, "getJSONObject", .{ index }));
            name = Inheritance.upcast(@TypeOf(name), Inheritance.call(nextJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }));
            valueAsDouble = Inheritance.upcast(@TypeOf(valueAsDouble), Inheritance.call(nextJSONObject.?, "getDouble", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VALUE").* }));
            _ = Inheritance.call(this.numberPropertiesMap.?, "put", .{ name, valueAsDouble });
            }
        }
        const stringPropertiesJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "STRING_PROPERTIES").* }));
        size = Inheritance.call(stringPropertiesJSONArray.?, "length", .{  });
        var value: ?*String = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(stringPropertiesJSONArray.?, "getJSONObject", .{ index }));
            name = Inheritance.upcast(@TypeOf(name), Inheritance.call(nextJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }));
            value = Inheritance.upcast(@TypeOf(value), Inheritance.call(nextJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VALUE").* }));
            _ = Inheritance.call(this.stringPropertiesMap.?, "put", .{ name, value });
            }
        }
        const variableJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "INITIAL_VARIABLE").* }));
        size = Inheritance.call(variableJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(this.initialVariableList.?, "add", .{ Inheritance.callStatic(GDVariable, "create1", .{ Inheritance.call(variableJSONArray.?, "getJSONObject", .{ index }) }) });
            }
        }
    }
};

