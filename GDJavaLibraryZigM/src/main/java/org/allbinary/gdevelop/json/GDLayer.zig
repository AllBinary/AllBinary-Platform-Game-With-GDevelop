// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    name: ?*String = null,
    isVisible: bool = false,
    isLightingLayer: bool = false,
    followBaseLayerCamera: bool = false,
    ambientLightBasicColor: ?*BasicColor = null,
    cameraList: ?*BasicArrayList = null,
    effectsList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        
        
        
        
        
        JavaRc.store(&this.cameraList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.effectsList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
    }
    

    pub fn create1(jsonObject: ?*JSONObject) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit1(jsonObject);
        return this;
    }

    pub fn jinit1(this: *Self, jsonObject: ?*JSONObject) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, (Inheritance.jx(GDProjectStrings.getInstance()) orelse return));
        var name: ?*String = null;
        if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "NAME").*))) orelse return)) {
            name = Inheritance.upcast(@TypeOf(name), (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "NAME").*))) orelse return));
        } else {
            name = Inheritance.upcast(@TypeOf(name), (Inheritance.jx(String.fromBytes(std.fmt.allocPrint(allocator, "{x}", .{@as(u32, @bitCast(@as(i32, (Inheritance.jx(Object.hashCode(Object.of(this))) orelse return))))}) catch unreachable)) orelse return));
        }
        JavaRc.store(&this.name, name);
        var isVisible: bool = false;
        if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "VISIBILITY").*))) orelse return)) {
            isVisible = (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getBoolean(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "VISIBILITY").*))) orelse return);
        } else {
            isVisible = false;
        }
        this.isVisible = isVisible;
        var isLightingLayer: bool = false;
        if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "IS_LIGHTING_LAYER").*))) orelse return)) {
            isLightingLayer = (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getBoolean(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "IS_LIGHTING_LAYER").*))) orelse return);
        } else {
            isLightingLayer = false;
        }
        this.isLightingLayer = isLightingLayer;
        var followBaseLayerCamera: bool = false;
        if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "FOLLOW_BASE_LAYER_CAMERA").*))) orelse return)) {
            followBaseLayerCamera = (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getBoolean(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "FOLLOW_BASE_LAYER_CAMERA").*))) orelse return);
        } else {
            followBaseLayerCamera = false;
        }
        this.followBaseLayerCamera = followBaseLayerCamera;
        var ambientLightBasicColor: ?*BasicColor = null;
        if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "AMBIENT_LIGHT_COLOR_R").*))) orelse return)) {
            ambientLightBasicColor = Inheritance.upcast(@TypeOf(ambientLightBasicColor), (Inheritance.jx(jcall_N67221: { const jcall_N67221_jo = (Inheritance.jx(BasicColorFactory.getInstance()) orelse return); const jcall_N67221_ja = .{ Inheritance.fieldPointer(((Inheritance.jx(BasicColorUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "ALPHA").*, (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "AMBIENT_LIGHT_COLOR_R").*))) orelse return), (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "AMBIENT_LIGHT_COLOR_G").*))) orelse return), (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "AMBIENT_LIGHT_COLOR_B").*))) orelse return), JavaRc.rd(this.name) }; break :jcall_N67221 (jcall_N67221_jo orelse { Inheritance.raiseNull(); return; }).createInstanceARGB(jcall_N67221_ja[0], jcall_N67221_ja[1], jcall_N67221_ja[2], jcall_N67221_ja[3], jcall_N67221_ja[4]); }) orelse return));
        } else {
            ambientLightBasicColor = Inheritance.upcast(@TypeOf(ambientLightBasicColor), JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(BasicColorFactory.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "BLACK").*));
        }
        JavaRc.store(&this.ambientLightBasicColor, ambientLightBasicColor);
        if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "CAMERAS").*))) orelse return)) {
            const camerasJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "CAMERAS").*))) orelse return));
            const size: i32 = (Inheritance.jx((camerasJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
            var nextJSONObject: ?*JSONObject = null;
            {
                var index: i32 = 0;
                while ((index < size)) : (index +%= 1) {
                const jrcl_N67727 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67727);
                nextJSONObject = JavaRc.hold(jrcl_N67727 - 1, Inheritance.upcast(@TypeOf(nextJSONObject), (Inheritance.jx((camerasJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return)));
                _ = (Inheritance.jx(jcall_N67799: { const jcall_N67799_jo = JavaRc.rd(this.cameraList); const jcall_N67799_ja = .{ (Inheritance.jx(GDLayer.create1(nextJSONObject)) orelse return) }; break :jcall_N67799 Inheritance.call((jcall_N67799_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N67799_ja); }) orelse return);
                }
            }
        }
    }
};

