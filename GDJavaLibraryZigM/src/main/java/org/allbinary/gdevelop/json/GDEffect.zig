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
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const Double = @import("java/lang/Double.zig").Double;
const Boolean = @import("java/lang/Boolean.zig").Boolean;

pub const GDEffect = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDEffect";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    name: ?*String = null,
    effectType: ?*String = null,
    doubleParameterMap: ?*ABHashMap = null,
    stringParameterMap: ?*ABHashMap = null,
    booleanParameterMap: ?*ABHashMap = null,

    fn initFields(this: *Self) void {
        
        
        this.doubleParameterMap = ABHashMap.create();
        this.stringParameterMap = ABHashMap.create();
        this.booleanParameterMap = ABHashMap.create();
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
        this.effectType = Inheritance.upcast(@TypeOf(this.effectType), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EFFECT_TYPE").* }));
    }
};

