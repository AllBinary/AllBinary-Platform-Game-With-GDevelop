// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDEditorSettings = @import("org/allbinary/gdevelop/json/GDEditorSettings.zig").GDEditorSettings;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;

pub const GDIdeLayout = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDIdeLayout";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    editorSettings: ?*GDEditorSettings = null,
    objectsGroups: ?*JSONArray = null,

    fn initFields(this: *Self) void {
        _ = this;
        
        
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
        this.editorSettings = Inheritance.callStatic(GDEditorSettings, "create1", .{ Inheritance.call(jsonObject.?, "getJSONObject", .{ Inheritance.fieldPointer(gdProjectStrings.?, "EDITOR_SETTINGS").* }) });
        this.objectsGroups = Inheritance.upcast(@TypeOf(this.objectsGroups), Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "OBJECT_GROUPS").* }));
    }
};

