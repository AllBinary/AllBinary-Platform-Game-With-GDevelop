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
const GDExpression = @import("org/allbinary/gdevelop/json/event/GDExpression.zig").GDExpression;
const GDInstruction = @import("org/allbinary/gdevelop/json/event/GDInstruction.zig").GDInstruction;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const GDStandardEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.zig").GDStandardEvent;

pub const GDWhileEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.builtin.GDWhileEvent";
    base: GDStandardEvent = undefined,
    whileConditionInstructionList: ?*BasicArrayList = null,
    infiniteLoopWarning: bool = false,
    justCreatedByTheUser: bool = false,

    fn initFields(this: *Self) void {
        this.whileConditionInstructionList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        
        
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
        this.justCreatedByTheUser = false;
        this.infiniteLoopWarning = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "INFINITE_LOOP_WARNING").* });
        const whileConditionJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "WHILE_CONDITIONS").* }));
        const size: i32 = Inheritance.call(whileConditionJSONArray.?, "length", .{  });
        var nextJSONObject: ?*JSONObject = null;
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(whileConditionJSONArray.?, "getJSONObject", .{ index }));
            _ = Inheritance.call(this.whileConditionInstructionList.?, "add", .{ Inheritance.callStatic(GDInstruction, "create1", .{ nextJSONObject }) });
            }
        }
        Inheritance.bindOverrides(this);
    }
};

