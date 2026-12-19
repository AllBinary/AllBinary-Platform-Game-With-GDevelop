// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;

pub const GDResource = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.resource.GDResource";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    kind: ?*String = null,
    name: ?*String = null,
    metadata: ?*String = null,
    originName: ?*String = null,
    originIdentifier: ?*String = null,
    userAdded: bool = false,
    fileAsString: ?*String = null,

    fn initFields(this: *Self) void {
        
        
        
        this.originName = null;
        this.originIdentifier = null;
        
        
    }
    

    pub fn create2(kind: ?*String, jsonObject: ?*JSONObject) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(kind, jsonObject);
        return this;
    }

    pub fn jinit2(this: *Self, kind: ?*String, jsonObject: ?*JSONObject) void {
        _ = &this;
        this.initFields();
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        this.kind = kind;
        this.name = Inheritance.upcast(@TypeOf(this.name), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }));
        this.metadata = Inheritance.upcast(@TypeOf(this.metadata), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "METADATA").* }));
        this.userAdded = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "USER_ADDED").* });
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "ORIGIN").* })) {
            const originJSONObject: ?*JSONObject = Inheritance.upcast(?*JSONObject, Inheritance.call(jsonObject.?, "getJSONObject", .{ Inheritance.fieldPointer(gdProjectStrings.?, "ORIGIN").* }));
            this.originName = Inheritance.upcast(@TypeOf(this.originName), Inheritance.call(originJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }));
            this.originIdentifier = Inheritance.upcast(@TypeOf(this.originIdentifier), Inheritance.call(originJSONObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "IDENTIFIER").* }));
        } else {
            this.originName = Inheritance.upcast(@TypeOf(this.originName), Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*);
            this.originIdentifier = Inheritance.upcast(@TypeOf(this.originIdentifier), Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*);
        }
        this.fileAsString = Inheritance.upcast(@TypeOf(this.fileAsString), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "FILE").* }));
    }
};

