// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const GDEvent = @import("org/allbinary/gdevelop/json/event/GDEvent.zig").GDEvent;
const GDExpression = @import("org/allbinary/gdevelop/json/event/GDExpression.zig").GDExpression;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDEventFactory = @import("org/allbinary/gdevelop/json/event/builtin/GDEventFactory.zig").GDEventFactory;

pub const GDGroupEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.builtin.GDGroupEvent";
    base: GDEvent = undefined,
    name: ?*String = null,
    source: ?*String = null,
    creationTime: i32 = 0,
    colorR: i32 = 0,
    colorG: i32 = 0,
    colorB: i32 = 0,
    parametersExpressionList: ?*BasicArrayList = null,
    eventList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        
        
        
        
        
        
        this.parametersExpressionList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.eventList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        Inheritance.construct(&this.base, "create2", .{ @"type", jsonObject });
        this.initFields();
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        const eventFactory: ?*GDEventFactory = Inheritance.upcast(?*GDEventFactory, GDEventFactory.getInstance());
        this.name = Inheritance.upcast(@TypeOf(this.name), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }));
        this.source = Inheritance.upcast(@TypeOf(this.source), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "SOURCE").* }));
        this.creationTime = Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "CREATION_TIME").* });
        this.colorR = Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "COLOR_R").* });
        this.colorG = Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "COLOR_G").* });
        this.colorB = Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "COLOR_B").* });
        const expressionJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "PARAMETERS").* }));
        var size: i32 = Inheritance.call(expressionJSONArray.?, "length", .{  });
        var nextJSONObject: ?*JSONObject = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(this.parametersExpressionList.?, "add", .{ Inheritance.callStatic(GDExpression, "create1", .{ Inheritance.call(expressionJSONArray.?, "getString", .{ index }) }) });
            }
        }
        const eventJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EVENTS").* }));
        size = Inheritance.call(eventJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(eventJSONArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(this.eventList.?, "add", .{ Inheritance.call(eventFactory.?, "create_Method", .{ nextJSONObject }) });
            }
        }
        Inheritance.bindOverrides(this);
    }
};

