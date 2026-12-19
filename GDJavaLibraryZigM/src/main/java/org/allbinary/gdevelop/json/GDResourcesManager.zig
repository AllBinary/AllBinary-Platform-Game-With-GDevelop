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
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    RESOURCES: ?*String = null,
    resourceList: ?*BasicArrayList = null,
    pub var NULL_GDRESOURCEMANAGER: ?*GDResourcesManager = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_GDRESOURCEMANAGER = Inheritance.callStatic(GDResourcesManager, "create1", .{ (jclinit_N65808: { Inheritance.clinit(JSONObject); break :jclinit_N65808 Inheritance.Declaring(JSONObject, "NULL_JSONOBJECT").NULL_JSONOBJECT; }) });
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.RESOURCES = String.literal("GDResources: ");
        this.resourceList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
    }
    

    pub fn create1(jsonObject: ?*JSONObject) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(jsonObject);
        return this;
    }

    pub fn jinit1(this: *Self, jsonObject: ?*JSONObject) void {
        _ = &this;
        this.initFields();
        if (Object.same(jsonObject, (jclinit_N66002: { Inheritance.clinit(JSONObject); break :jclinit_N66002 Inheritance.Declaring(JSONObject, "NULL_JSONOBJECT").NULL_JSONOBJECT; }))) {
        } else {
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
            const resourceFactory: ?*GDResourceFactory = Inheritance.upcast(?*GDResourceFactory, GDResourceFactory.getInstance());
            const conditionJSONArray: ?*JSONArray = Inheritance.upcast(?*JSONArray, Inheritance.call(jsonObject.?, "getJSONArray", .{ Inheritance.fieldPointer(gdProjectStrings.?, "RESOURCES").* }));
            const size: i32 = Inheritance.call(conditionJSONArray.?, "length", .{  });
            var nextJSONObject: ?*JSONObject = null;
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                nextJSONObject = Inheritance.upcast(@TypeOf(nextJSONObject), Inheritance.call(conditionJSONArray.?, "getJSONObject", .{ index }));
                _ = Inheritance.call(this.resourceList.?, "add", .{ Inheritance.call(resourceFactory.?, "create_Method", .{ nextJSONObject }) });
                }
            }
            _ = Inheritance.call(this.logUtil.?, "putF", .{ String.plus(this.RESOURCES, Inheritance.call(this.resourceList.?, "size", .{  })), this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").* });
        }
    }
};

