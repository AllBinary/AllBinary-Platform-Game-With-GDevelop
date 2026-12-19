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
const GDExpression = @import("org/allbinary/gdevelop/json/event/GDExpression.zig").GDExpression;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDStandardEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.zig").GDStandardEvent;

pub const GDForEachEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.builtin.GDForEachEvent";
    base: GDStandardEvent = undefined,
    objectsToPickExpression: ?*GDExpression = null,
    objectsToPickSelected: bool = false,

    fn initFields(this: *Self) void {
        _ = this;
        
        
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
        this.objectsToPickExpression = Inheritance.callStatic(GDExpression, "create1", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
        this.objectsToPickSelected = false;
        Inheritance.bindOverrides(this);
    }
};

