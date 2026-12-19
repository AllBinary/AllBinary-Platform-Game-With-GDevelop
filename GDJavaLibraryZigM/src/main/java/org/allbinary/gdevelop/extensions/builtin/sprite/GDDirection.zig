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
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDSprite = @import("org/allbinary/gdevelop/extensions/builtin/sprite/GDSprite.zig").GDSprite;

pub const GDDirection = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    looping: bool = false,
    timeBetweenFrames: i32 = 0,
    spriteList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
        this.spriteList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        const projectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        this.looping = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(projectStrings.?, "LOOPING").* });
        this.timeBetweenFrames = Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(projectStrings.?, "TIME_BETWEEN_FRAMES").* });
        const jsonArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(projectStrings.?, "SPRITES").* }));
        const size: i32 = Inheritance.call(jsonArray.?, "length", .{  });
        {
            var index: i32 = 0;
            while (index < size) : (index += 1) {
            _ = Inheritance.call(this.spriteList.?, "add", .{ Inheritance.callStatic(GDSprite, "create1", .{ Inheritance.call(jsonArray.?, "getJSONObject", .{ index }) }) });
            }
        }
    }
};

