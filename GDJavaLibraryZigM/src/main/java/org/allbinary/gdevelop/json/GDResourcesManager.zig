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
const GDResourceFactory = @import("org/allbinary/gdevelop/json/resource/GDResourceFactory.zig").GDResourceFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const JSONArray = @import("org/json/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;

pub const GDResourcesManager = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDResourcesManager";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    logUtil: ?*LogUtil = null,
    RESOURCES: ?*String = null,
    resourceList: ?*BasicArrayList = null,
    pub var NULL_GDRESOURCEMANAGER: ?*GDResourcesManager = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&NULL_GDRESOURCEMANAGER, (Inheritance.jx(GDResourcesManager.create1((jclinit_N65817: { if (Inheritance.initialize(JSONObject)) return; break :jclinit_N65817 Inheritance.Declaring(JSONObject, "NULL_JSONOBJECT").NULL_JSONOBJECT; }))) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.gdevelop.json.GDResourcesManager");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.gdevelop.json.GDResourcesManager");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.logUtil, Inheritance.upcast(?*LogUtil, (Inheritance.jx(LogUtil.getInstance()) orelse return)));
        JavaRc.store(&this.RESOURCES, String.literal("GDResources: "));
        JavaRc.store(&this.resourceList, Inheritance.upcast(?*BasicArrayList, (Inheritance.jx(BasicArrayListD.create()) orelse return)));
    }
    

    pub fn create1(jsonObject: ?*JSONObject) *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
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
        if (Object.same(jsonObject, JavaRc.rd((jclinit_N66036: { if (Inheritance.initialize(JSONObject)) return; break :jclinit_N66036 Inheritance.Declaring(JSONObject, "NULL_JSONOBJECT").NULL_JSONOBJECT; })))) {
        } else {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, (Inheritance.jx(CommonStrings.getInstance()) orelse return));
            const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, (Inheritance.jx(GDProjectStrings.getInstance()) orelse return));
            const resourceFactory: ?*GDResourceFactory = Inheritance.upcast(?*GDResourceFactory, (Inheritance.jx(GDResourceFactory.getInstance()) orelse return));
            const conditionJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return; }).getJSONArray(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return; }), "RESOURCES").*))) orelse return));
            const size: i32 = (Inheritance.jx((conditionJSONArray orelse { Inheritance.raiseNull(); return; }).length()) orelse return);
            var nextJSONObject: ?*JSONObject = null;
            {
                var index: i32 = 0;
                while ((index < size)) : (index +%= 1) {
                const jrcl_N66404 = JavaRc.enter(); defer JavaRc.leave(jrcl_N66404);
                nextJSONObject = JavaRc.hold(jrcl_N66404 - 1, Inheritance.upcast(@TypeOf(nextJSONObject), (Inheritance.jx((conditionJSONArray orelse { Inheritance.raiseNull(); return; }).getJSONObject(index)) orelse return)));
                _ = (Inheritance.jx(jcall_N66476: { const jcall_N66476_jo = JavaRc.rd(this.resourceList); const jcall_N66476_ja = .{ (Inheritance.jx(Inheritance.call((resourceFactory orelse { Inheritance.raiseNull(); return; }), "create_Method", .{ nextJSONObject })) orelse return) }; break :jcall_N66476 Inheritance.call((jcall_N66476_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N66476_ja); }) orelse return);
                }
            }
            _ = (Inheritance.jx(jcall_N66627: { const jcall_N66627_jo = JavaRc.rd(this.logUtil); const jcall_N66627_ja = .{ String.plus(JavaRc.rd(this.RESOURCES), (Inheritance.jx((JavaRc.rd(this.resourceList) orelse { Inheritance.raiseNull(); return; }).size()) orelse return)), this, JavaRc.rd(Inheritance.fieldPointer((commonStrings orelse { Inheritance.raiseNull(); return; }), "CONSTRUCTOR").*) }; break :jcall_N66627 Inheritance.call((jcall_N66627_jo orelse { Inheritance.raiseNull(); return; }), "putF", jcall_N66627_ja); }) orelse return);
        }
    }
};

