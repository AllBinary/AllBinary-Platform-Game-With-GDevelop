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
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDBehavior = @import("org/allbinary/gdevelop/json/GDBehavior.zig").GDBehavior;
const GDEffect = @import("org/allbinary/gdevelop/json/GDEffect.zig").GDEffect;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const GDVariable = @import("org/allbinary/gdevelop/json/GDVariable.zig").GDVariable;

pub const GDObject = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDObject";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    jsonObject: ?*JSONObject = null,
    @"type": ?*String = null,
    name: ?*String = null,
    tags: ?*String = null,
    variableList: ?*BasicArrayList = null,
    effectsList: ?*BasicArrayList = null,
    behaviorContentList: ?*BasicArrayList = null,

    fn initFields(this: *Self) void {
        
        
        
        
        JavaRc.store(&this.variableList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.effectsList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
        JavaRc.store(&this.behaviorContentList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
    }
    

    pub fn create2(@"type": ?*String, jsonObject: ?*JSONObject) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit2(@"type", jsonObject);
        return this;
    }

    pub fn jinit2(this: *Self, @"type": ?*String, jsonObject: ?*JSONObject) void {
        _ = &this;
        this.initFields(); if (Inheritance.thrown()) return;
        JavaRc.store(&this.jsonObject, jsonObject);
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, (Inheritance.jx(GDProjectStrings.getInstance()) orelse return));
        JavaRc.store(&this.@"type", @"type");
        JavaRc.store(&this.name, Inheritance.upcast(@TypeOf(this.name), (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "NAME").*))) orelse return)));
        if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "TAGS").*))) orelse return)) {
            JavaRc.store(&this.tags, Inheritance.upcast(@TypeOf(this.tags), (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "TAGS").*))) orelse return)));
        } else {
            JavaRc.store(&this.tags, Inheritance.upcast(@TypeOf(this.tags), Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "EMPTY_STRING").*));
        }
        const variableJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "VARIABLES").*))) orelse return)) Inheritance.toObject((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "VARIABLES").*))) orelse return)) else Inheritance.toObject((Inheritance.jx(JSONArray.create()) orelse return))));
        var size: i32 = (Inheritance.jx((variableJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N66632 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66632);
            _ = (Inheritance.jx(jcall_N66644: { const jcall_N66644_jo = JavaRc.rd(this.variableList); const jcall_N66644_ja = .{ (Inheritance.jx(GDVariable.create1((Inheritance.jx((variableJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return))) orelse return) }; break :jcall_N66644 Inheritance.call((jcall_N66644_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N66644_ja); }) orelse return);
            }
        }
        if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "EFFECTS").*))) orelse return)) {
            const effectsJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "EFFECTS").*))) orelse return));
            size = (Inheritance.jx((effectsJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
            {
                var index: i32 = 0;
                while ((index < size)) : (index +%= 1) {
                const jrcl_N67007 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67007);
                _ = (Inheritance.jx(jcall_N67019: { const jcall_N67019_jo = JavaRc.rd(this.effectsList); const jcall_N67019_ja = .{ (Inheritance.jx(GDEffect.create1((Inheritance.jx((effectsJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return))) orelse return) }; break :jcall_N67019 Inheritance.call((jcall_N67019_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N67019_ja); }) orelse return);
                }
            }
        }
        const behaviorsJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (if ((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).has(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "BEHAVIORS").*))) orelse return)) Inheritance.toObject((Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "BEHAVIORS").*))) orelse return)) else Inheritance.toObject((Inheritance.jx(JSONArray.create()) orelse return))));
        size = (Inheritance.jx((behaviorsJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N67400 = JavaRc.enter(); defer JavaRc.leave(jrcl_N67400);
            _ = (Inheritance.jx(jcall_N67412: { const jcall_N67412_jo = JavaRc.rd(this.behaviorContentList); const jcall_N67412_ja = .{ (Inheritance.jx(GDBehavior.create1((Inheritance.jx((behaviorsJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return))) orelse return) }; break :jcall_N67412 Inheritance.call((jcall_N67412_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N67412_ja); }) orelse return);
            }
        }
    }
};

