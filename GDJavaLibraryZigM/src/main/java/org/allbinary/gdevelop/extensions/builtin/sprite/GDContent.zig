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
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const Number = @import("java/lang/Number.zig").Number;

pub const GDContent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    tilemapJsonFile: ?*String = null,
    tilesetJsonFile: ?*String = null,
    tilemapAtlasImage: ?*String = null,
    displayMode: ?*String = null,
    layerIndex: i32 = 0,
    levelIndex: i32 = 0,
    animationSpeedScale: ?*Number = null,
    animationFps: ?*Number = null,
    directionList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        
        
        
        
        
        
        
        
        this.directionList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        this.tilemapJsonFile = Inheritance.upcast(@TypeOf(this.tilemapJsonFile), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(projectStrings.?, "TILEMAP_JSON_FILE").* }));
        this.tilesetJsonFile = Inheritance.upcast(@TypeOf(this.tilesetJsonFile), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(projectStrings.?, "TILESET_JSON_FILE").* }));
        this.tilemapAtlasImage = Inheritance.upcast(@TypeOf(this.tilemapAtlasImage), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(projectStrings.?, "TILEMAP_ATLAS_IMAGE").* }));
        this.displayMode = Inheritance.upcast(@TypeOf(this.displayMode), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(projectStrings.?, "DISPLAY_MODE").* }));
        this.layerIndex = Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(projectStrings.?, "LAYER_INDEX").* });
        const levelIndex: i32 = 0;
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(projectStrings.?, "LEVEL_INDEX").* })) {
            _ = Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(projectStrings.?, "LEVEL_INDEX").* });
        }
        this.levelIndex = levelIndex;
        this.animationSpeedScale = Inheritance.upcast(@TypeOf(this.animationSpeedScale), Inheritance.call(jsonObject.?, "getNumber", .{ Inheritance.fieldPointer(projectStrings.?, "ANIMATION_SPEED_SCALE").* }));
        this.animationFps = Inheritance.upcast(@TypeOf(this.animationFps), Inheritance.call(jsonObject.?, "getNumber", .{ Inheritance.fieldPointer(projectStrings.?, "ANIMATION_FPS").* }));
    }
};

