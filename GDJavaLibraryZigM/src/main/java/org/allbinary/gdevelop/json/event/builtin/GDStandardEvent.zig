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
const GDInstruction = @import("org/allbinary/gdevelop/json/event/GDInstruction.zig").GDInstruction;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDEventFactory = @import("org/allbinary/gdevelop/json/event/builtin/GDEventFactory.zig").GDEventFactory;

pub const GDStandardEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.builtin.GDStandardEvent";
    base: GDEvent = undefined,
    conditionList: ?*BasicArrayList = null,
    actionList: ?*BasicArrayList = null,
    eventList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        this.conditionList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.actionList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        const conditionJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "CONDITIIONS").* }));
        var size: i32 = Inheritance.call(conditionJSONArray.?, "length", .{  });
        var nextJSONObject: ?*JSONObject = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(conditionJSONArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(this.conditionList.?, "add", .{ Inheritance.callStatic(GDInstruction, "create1", .{ nextJSONObject }) });
            }
        }
        const actionJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "ACTIONS").* }));
        size = Inheritance.call(actionJSONArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(actionJSONArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(this.actionList.?, "add", .{ Inheritance.callStatic(GDInstruction, "create1", .{ nextJSONObject }) });
            }
        }
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EVENTS").* })) {
            const eventJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EVENTS").* }));
            size = Inheritance.call(eventJSONArray.?, "length", .{  });
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(eventJSONArray.?, "getJSONObject", .{ index }));
                _ = Inheritance.call(this.eventList.?, "add", .{ Inheritance.call(eventFactory.?, "create_Method", .{ nextJSONObject }) });
                }
            }
        }
        Inheritance.bindOverrides(this);
    }
};

