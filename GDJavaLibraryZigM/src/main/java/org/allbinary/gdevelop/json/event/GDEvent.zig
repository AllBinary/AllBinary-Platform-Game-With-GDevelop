// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;

pub const GDEvent = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.GDEvent";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    @"type": ?*String = null,
    pub var NULL_GDEVENT: ?*GDEvent = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        NULL_GDEVENT = Inheritance.callStatic(GDEvent, "create2", .{ Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*, (jclinit_N65732: { Inheritance.clinit(JSONObject); break :jclinit_N65732 Inheritance.Declaring(JSONObject, "NULL_JSONOBJECT").NULL_JSONOBJECT; }) });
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
        _ = this;
        
    }
    

    pub fn create2(@"type": ?*String, jsonObject: ?*JSONObject) *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(@"type", jsonObject);
        return this;
    }

    pub fn jinit2(this: *Self, @"type": ?*String, jsonObject: ?*JSONObject) void {
        _ = &this;
        _ = jsonObject;
        this.initFields();
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance()); _ = gdProjectStrings;
        this.@"type" = @"type";
    }
};

