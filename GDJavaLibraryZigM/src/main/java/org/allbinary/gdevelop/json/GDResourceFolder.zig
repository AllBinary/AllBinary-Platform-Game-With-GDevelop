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
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;

pub const GDResourceFolder = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDResourceFolder";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    name: ?*String = null,
    resourceList: ?*BasicArrayList = null,
    pub const RESOURCES: ?*String = String.literal("Resources: ");

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        
        JavaRc.store(&this.resourceList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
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
        const jsonArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "RESOURCES").*))) orelse return));
        const size: i32 = (Inheritance.jx((jsonArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
        var nextJSONObject: ?*JSONObject = null;
        {
            var index: i32 = 0;
            while ((index < size)) : (index +%= 1) {
            const jrcl_N66245 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66245);
            nextJSONObject = JavaRc.hold(jrcl_N66245 - 1, Inheritance.upcast(@TypeOf(nextJSONObject), (Inheritance.jx((jsonArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return)));
            _ = (Inheritance.jx(jcall_N66317: { const jcall_N66317_jo = JavaRc.rd(this.resourceList); const jcall_N66317_ja = .{ (Inheritance.jx((nextJSONObject orelse { Inheritance.raiseNull(); return; }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "NAME").*))) orelse return) }; break :jcall_N66317 Inheritance.call((jcall_N66317_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N66317_ja); }) orelse return);
            }
        }
        const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return));
        _ = jcall_N66541: { const jcall_N66541_jo = JavaRc.rd(this.logUtil); const jcall_N66541_ja = .{ String.plus(JavaRc.rd(GDResourceFolder.RESOURCES), (Inheritance.jx((JavaRc.rd(this.resourceList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return)), this, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return; }), "CONSTRUCTOR").*) }; break :jcall_N66541 Inheritance.call((jcall_N66541_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N66541_ja); };
    }
};

