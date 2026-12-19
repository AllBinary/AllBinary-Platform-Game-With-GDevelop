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
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDStandardEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.zig").GDStandardEvent;

pub const GDRepeatEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.builtin.GDRepeatEvent";
    base: GDStandardEvent = undefined,
    repeatNumberExpression: ?*GDExpression = null,
    repeatNumberExpressionSelected: bool = false,

    fn initFields(this: *Self) void {
        
        this.repeatNumberExpressionSelected = false;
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
        this.repeatNumberExpression = Inheritance.callStatic(GDExpression, "create1", .{ Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "REPEAT_EXPRESSION").* }) });
        Inheritance.bindOverrides(this);
    }
};

