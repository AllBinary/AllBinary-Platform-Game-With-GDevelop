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
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDIncludeConfigFactory = @import("org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory.zig").GDIncludeConfigFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDLinkEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.builtin.GDLinkEvent";
    base: GDEvent = undefined,
    logUtil: ?*LogUtil = null,
    target: ?*String = null,
    includeConfig: i32 = 0,
    eventsGroupName: ?*String = null,
    includeStart: i32 = 0,
    includeEnd: i32 = 0,
    linkWasInvalid: bool = false,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
        this.eventsGroupName = null;
        
        
        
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
        const includeConfigFactory: ?*GDIncludeConfigFactory = Inheritance.upcast(?*GDIncludeConfigFactory, GDIncludeConfigFactory.getInstance());
        const includeJSONObject: ?*JSONObject = Inheritance.upcast(?*JSONObject, Inheritance.call(jsonObject.?, "getJSONObject", .{ Inheritance.fieldPointer(gdProjectStrings.?, "INCLUDE").* }));
        this.includeConfig = Inheritance.call(includeJSONObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "INCLUDE_CONFIG").* });
        this.target = Inheritance.upcast(@TypeOf(this.target), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TARGET").* }));
        if (this.includeConfig == Inheritance.fieldPointer(includeConfigFactory.?, "INCLUDE_ALL").*) {
            this.eventsGroupName = Inheritance.upcast(@TypeOf(this.eventsGroupName), Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*);
        } else if (this.includeConfig == Inheritance.fieldPointer(includeConfigFactory.?, "INCLUDE_EVENTS_GROUP").*) {
            this.eventsGroupName = Inheritance.upcast(@TypeOf(this.eventsGroupName), Inheritance.call(includeJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EVENTS_GROUP").* }));
        } else {
            this.eventsGroupName = Inheritance.upcast(@TypeOf(this.eventsGroupName), Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*);
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").*, error.Exception });
        }
        this.includeStart = 0;
        this.includeEnd = 0;
        this.linkWasInvalid = false;
        Inheritance.bindOverrides(this);
    }
};

