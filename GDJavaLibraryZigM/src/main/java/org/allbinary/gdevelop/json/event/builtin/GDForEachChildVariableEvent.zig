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
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDStandardEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.zig").GDStandardEvent;

pub const GDForEachChildVariableEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.builtin.GDForEachChildVariableEvent";
    base: GDStandardEvent = undefined,
    valueIteratorVariableName: ?*String = null,
    keyIteratorVariableName: ?*String = null,
    iterableVariableName: ?*String = null,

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
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        this.valueIteratorVariableName = Inheritance.upcast(@TypeOf(this.valueIteratorVariableName), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VALUE_ITERATOR_VARIABLE_NAME").* }));
        this.keyIteratorVariableName = Inheritance.upcast(@TypeOf(this.keyIteratorVariableName), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "KEY_ITERATOR_VARIABLE_NAME").* }));
        this.iterableVariableName = Inheritance.upcast(@TypeOf(this.iterableVariableName), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "ITERABLE_VARIABLE_NAME").* }));
        Inheritance.bindOverrides(this);
    }
};

