// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDObject = @import("org/allbinary/gdevelop/json/GDObject.zig").GDObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDContent = @import("org/allbinary/gdevelop/extensions/builtin/sprite/GDContent.zig").GDContent;

pub const GDTileMapObject = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject";
    base: GDObject = undefined,
    content: ?*GDContent = null,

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
        const projectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        const contentJSONObject: ?*JSONObject = Inheritance.upcast(?*JSONObject, Inheritance.call(jsonObject.?, "getJSONObject", .{ Inheritance.fieldPointer(projectStrings.?, "CONTENT").* }));
        this.content = Inheritance.callStatic(GDContent, "create1", .{ contentJSONObject });
        Inheritance.bindOverrides(this);
    }
};

