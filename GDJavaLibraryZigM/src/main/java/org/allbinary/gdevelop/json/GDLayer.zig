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
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorFactory = @import("org/allbinary/graphics/color/BasicColorFactory.zig").BasicColorFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const Integer = @import("java/lang/Integer.zig").Integer;

pub const GDLayer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDLayer";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    name: ?*String = null,
    isVisible: bool = false,
    isLightingLayer: bool = false,
    followBaseLayerCamera: bool = false,
    ambientLightBasicColor: ?*BasicColor = null,
    cameraList: ?*BasicArrayList = null,
    effectsList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        
        
        
        
        
        this.cameraList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.effectsList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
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
        var name: ?*String = null;
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* })) {
            name = Inheritance.upcast(@TypeOf(name), Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "NAME").* }));
        } else {
            name = Inheritance.upcast(@TypeOf(name), String.fromBytes(std.fmt.allocPrint(allocator, "{x}", .{@as(u32, @bitCast(@as(i32, Object.hashCode(Object.of(this)))))}) catch unreachable));
        }
        this.name = name;
        var isVisible: bool = false;
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VISIBILITY").* })) {
            isVisible = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VISIBILITY").* });
        } else {
            isVisible = false;
        }
        this.isVisible = isVisible;
        var isLightingLayer: bool = false;
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "VISIBILITY").* })) {
            isLightingLayer = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "IS_LIGHTING_LAYER").* });
        } else {
            isLightingLayer = false;
        }
        this.isLightingLayer = isLightingLayer;
        var followBaseLayerCamera: bool = false;
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "FOLLOW_BASE_LAYER_CAMERA").* })) {
            followBaseLayerCamera = Inheritance.call(jsonObject.?, "getBoolean", .{ Inheritance.fieldPointer(gdProjectStrings.?, "FOLLOW_BASE_LAYER_CAMERA").* });
        } else {
            followBaseLayerCamera = false;
        }
        this.followBaseLayerCamera = followBaseLayerCamera;
        var ambientLightBasicColor: ?*BasicColor = null;
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "AMBIENT_LIGHT_COLOR_R").* })) {
            ambientLightBasicColor = Inheritance.upcast(@TypeOf(ambientLightBasicColor), Inheritance.call(BasicColorFactory.getInstance().?, "createInstanceARGB", .{ Inheritance.fieldPointer(BasicColorUtil.getInstance().?, "ALPHA").*, Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "AMBIENT_LIGHT_COLOR_R").* }), Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "AMBIENT_LIGHT_COLOR_G").* }), Inheritance.call(jsonObject.?, "getInt", .{ Inheritance.fieldPointer(gdProjectStrings.?, "AMBIENT_LIGHT_COLOR_B").* }), this.name }));
        } else {
            ambientLightBasicColor = Inheritance.upcast(@TypeOf(ambientLightBasicColor), Inheritance.fieldPointer(BasicColorFactory.getInstance().?, "BLACK").*);
        }
        this.ambientLightBasicColor = ambientLightBasicColor;
        if (Inheritance.call(jsonObject.?, "has", .{ Inheritance.fieldPointer(gdProjectStrings.?, "CAMERAS").* })) {
            const camerasJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "CAMERAS").* }));
            const size: i32 = Inheritance.call(camerasJSONArray.?, "length", .{  });
            var nextJSONObject: ?*JSONObject = null;
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(camerasJSONArray.?, "getJSONObject", .{ index }));
                _ = Inheritance.call(this.cameraList.?, "add", .{ Inheritance.callStatic(GDLayer, "create1", .{ nextJSONObject }) });
                }
            }
        }
    }
};

