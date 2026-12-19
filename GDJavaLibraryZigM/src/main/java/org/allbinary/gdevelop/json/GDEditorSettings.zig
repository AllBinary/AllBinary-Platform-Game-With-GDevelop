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
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;

pub const GDEditorSettings = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDEditorSettings";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    

    pub fn create1(jsonObject: ?*JSONObject) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(jsonObject);
        return this;
    }

    pub fn jinit1(this: *Self, jsonObject: ?*JSONObject) void {
        _ = &this;
        _ = jsonObject;
    }
};

