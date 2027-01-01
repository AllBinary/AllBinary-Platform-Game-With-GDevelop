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
const ABHashMap = @import("org/allbinary/util/ABHashMap.zig").ABHashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const GDVariable = @import("org/allbinary/gdevelop/json/GDVariable.zig").GDVariable;
const Double = @import("java/lang/Double.zig").Double;

pub const GDInitialInstance = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDInitialInstance";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    numberPropertiesMap: ?*ABHashMap = null,
    stringPropertiesMap: ?*ABHashMap = null,
    name: ?*String = null,
    x: f64 = 0.0,
    y: f64 = 0.0,
    angle: f64 = 0.0,
    zOrder: i32 = 0,
    layer: ?*String = null,
    personalizedSize: bool = false,
    width: f64 = 0.0,
    height: f64 = 0.0,
    initialVariableList: ?*BasicArrayList = null,
    persistentUuid: ?*String = null,

    fn initFields(this: *Self) void {
        JavaRc.store(&this.numberPropertiesMap, (Inheritance.jx(ABHashMap.create()) orelse return));
        JavaRc.store(&this.stringPropertiesMap, (Inheritance.jx(ABHashMap.create()) orelse return));
        
        
        
        
        
        
        
        
        
        JavaRc.store(&this.initialVariableList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        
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
        JavaRc.store(&this.name, Inheritance.upcast(@TypeOf(this.name), (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "NAME").*))) orelse return)));
        this.x = (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getDouble(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "X").*))) orelse return);
        this.y = (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getDouble(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "Y").*))) orelse return);
        this.angle = (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getDouble(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "ANGLE").*))) orelse return);
        this.zOrder = (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getInt(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "Z_ORDER").*))) orelse return);
        this.personalizedSize = (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getBoolean(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "CUSTOM_SIZE").*))) orelse return);
        JavaRc.store(&this.layer, Inheritance.upcast(@TypeOf(this.layer), (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "LAYER").*))) orelse return)));
        this.width = (if ((this.personalizedSize or (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "WIDTH").*))) orelse return))) (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getDouble(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "WIDTH").*))) orelse return) else @as(f64, @floatFromInt(@as(i32, 0))));
        this.height = (if ((this.personalizedSize or (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "HEIGHT").*))) orelse return))) (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getDouble(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "HEIGHT").*))) orelse return) else @as(f64, @floatFromInt(@as(i32, 0))));
        JavaRc.store(&this.persistentUuid, Inheritance.upcast(@TypeOf(this.persistentUuid), (if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PERSISTED_UUID").*))) orelse return)) (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "PERSISTED_UUID").*))) orelse return) else String.literal(""))));
        const numberPropertiesJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "NUMBER_PROPERTIES").*))) orelse return));
        var size: i32 = (Inheritance.jx((numberPropertiesJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
        var nextJSONObject: ?*JSONObject = null;
        var name: ?*String = null;
        var valueAsDouble: ?*Double = null;
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N67541 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67541);
            nextJSONObject = JavaRc.hold(jrcl_N67541 - 1, Inheritance.upcast(@TypeOf(nextJSONObject), (Inheritance.jx((numberPropertiesJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return)));
            name = JavaRc.hold(jrcl_N67541 - 1, Inheritance.upcast(@TypeOf(name), (Inheritance.jx((nextJSONObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "NAME").*))) orelse return)));
            valueAsDouble = JavaRc.hold(jrcl_N67541 - 1, Inheritance.upcast(@TypeOf(valueAsDouble), Inheritance.box(@as(f64, (Inheritance.jx((nextJSONObject orelse { Inheritance.raiseNull(); return; }).getDouble(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "VALUE").*))) orelse return)))));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(this.numberPropertiesMap) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, valueAsDouble })) orelse return);
            }
        }
        const stringPropertiesJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "STRING_PROPERTIES").*))) orelse return));
        size = (Inheritance.jx((stringPropertiesJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
        var value: ?*String = null;
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N68051 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68051);
            nextJSONObject = JavaRc.hold(jrcl_N68051 - 1, Inheritance.upcast(@TypeOf(nextJSONObject), (Inheritance.jx((stringPropertiesJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return)));
            name = JavaRc.hold(jrcl_N68051 - 1, Inheritance.upcast(@TypeOf(name), (Inheritance.jx((nextJSONObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "NAME").*))) orelse return)));
            value = JavaRc.hold(jrcl_N68051 - 1, Inheritance.upcast(@TypeOf(value), (Inheritance.jx((nextJSONObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "VALUE").*))) orelse return)));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(this.stringPropertiesMap) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, value })) orelse return);
            }
        }
        const variableJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "INITIAL_VARIABLE").*))) orelse return));
        size = (Inheritance.jx((variableJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N68530 = JavaRc.enter(); defer JavaRc.leave(jrcl_N68530);
            _ = (Inheritance.jx(jcall_N68542: { const jcall_N68542_jo = JavaRc.rd(this.initialVariableList); const jcall_N68542_ja = .{ (Inheritance.jx(GDVariable.create1((Inheritance.jx((variableJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return))) orelse return) }; break :jcall_N68542 Inheritance.call((jcall_N68542_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N68542_ja); }) orelse return);
            }
        }
    }
};

