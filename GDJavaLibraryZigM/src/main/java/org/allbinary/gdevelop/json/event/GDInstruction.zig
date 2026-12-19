// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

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
const GDExpression = @import("org/allbinary/gdevelop/json/event/GDExpression.zig").GDExpression;

pub const GDInstruction = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.GDInstruction";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    typeValue: ?*String = null,
    parametersExpressionList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        
        this.parametersExpressionList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        const typeJSONObject: ?*JSONObject = Inheritance.upcast(?*JSONObject, Inheritance.call(jsonObject.?, "getJSONObject", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TYPE").* }));
        this.typeValue = Inheritance.upcast(@TypeOf(this.typeValue), Inheritance.call(typeJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VALUE").* }));
        const expressionJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "PARAMETERS").* }));
        const size: i32 = Inheritance.call(expressionJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(this.parametersExpressionList.?, "add", .{ Inheritance.callStatic(GDExpression, "create1", .{ Inheritance.call(expressionJSONArray.?, "getString", .{ index }) }) });
            }
        }
    }
};

