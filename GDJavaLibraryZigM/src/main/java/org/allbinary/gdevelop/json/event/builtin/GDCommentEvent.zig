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
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;

pub const GDCommentEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.builtin.GDCommentEvent";
    base: GDEvent = undefined,
    r: i32 = 0,
    g: i32 = 0,
    b: i32 = 0,
    textR: i32 = 0,
    textG: i32 = 0,
    textB: i32 = 0,
    comment1: ?*String = null,
    comment2: ?*String = null,

    fn initFields(this: *Self) void {
        
        
        
        
        
        
        
        this.comment2 = null;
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
        const colorJSONObject: ?*JSONObject = Inheritance.upcast(?*JSONObject, Inheritance.call(jsonObject.?, "getJSONObject", .{ Inheritance.fieldPointer(gdProjectStrings.?, "COLOR").* }));
        this.r = Inheritance.call(colorJSONObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "R").* });
        this.g = Inheritance.call(colorJSONObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "G").* });
        this.b = Inheritance.call(colorJSONObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "B").* });
        this.textR = Inheritance.call(colorJSONObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TEXT_R").* });
        this.textG = Inheritance.call(colorJSONObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TEXT_G").* });
        this.textB = Inheritance.call(colorJSONObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TEXT_B").* });
        this.comment1 = Inheritance.upcast(@TypeOf(this.comment1), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "COMMENT").* }));
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "COMMENT2").* })) {
            this.comment2 = Inheritance.upcast(@TypeOf(this.comment2), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "COMMENT2").* }));
        } else {
            this.comment2 = Inheritance.upcast(@TypeOf(this.comment2), Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*);
        }
        Inheritance.bindOverrides(this);
    }
};

