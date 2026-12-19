// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDProjectStrings = @import("org/allbinary/gdevelop/json/GDProjectStrings.zig").GDProjectStrings;
const GDEvent = @import("org/allbinary/gdevelop/json/event/GDEvent.zig").GDEvent;
const JSONObject = @import("org/json/JSONObject.zig").JSONObject;
const GDCommentEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDCommentEvent.zig").GDCommentEvent;
const GDEventTypeFactory = @import("org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory.zig").GDEventTypeFactory;
const GDForEachChildVariableEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent.zig").GDForEachChildVariableEvent;
const GDForEachEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDForEachEvent.zig").GDForEachEvent;
const GDGroupEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDGroupEvent.zig").GDGroupEvent;
const GDLinkEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDLinkEvent.zig").GDLinkEvent;
const GDRepeatEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDRepeatEvent.zig").GDRepeatEvent;
const GDStandardEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDStandardEvent.zig").GDStandardEvent;
const GDWhileEvent = @import("org/allbinary/gdevelop/json/event/builtin/GDWhileEvent.zig").GDWhileEvent;

pub const GDEventFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.builtin.GDEventFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*GDEventFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDEventFactory.create();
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

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn getInstance() ?*GDEventFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDEventFactory, Inheritance.upcast(?*GDEventFactory, GDEventFactory.instance));
    }
    

    pub fn create_Method(self: *Self, jsonObject: ?*JSONObject) ?*GDEvent {
        _ = &self;
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, GDProjectStrings.getInstance());
        const eventTypeFactory: ?*GDEventTypeFactory = Inheritance.upcast(?*GDEventTypeFactory, GDEventTypeFactory.getInstance());
        var @"type": ?*String = Inheritance.upcast(?*String, Inheritance.call(jsonObject.?, "getString", .{ Inheritance.fieldPointer(gdProjectStrings.?, "TYPE").* }));
        @"type" = Inheritance.upcast(@TypeOf(@"type"), Inheritance.call(eventTypeFactory.?, "get", .{ @"type" }));
        if (Object.same(@"type", Inheritance.fieldPointer(eventTypeFactory.?, "COMMENT").*)) {
            return Inheritance.upcast(?*GDEvent, Inheritance.callStatic(GDCommentEvent, "create2", .{ @"type", jsonObject }));
        } else if (Object.same(@"type", Inheritance.fieldPointer(eventTypeFactory.?, "FOR_EACH").*)) {
            return Inheritance.upcast(?*GDEvent, Inheritance.callStatic(GDForEachEvent, "create2", .{ @"type", jsonObject }));
        } else if (Object.same(@"type", Inheritance.fieldPointer(eventTypeFactory.?, "FOR_EACH_CHILD").*)) {
            return Inheritance.upcast(?*GDEvent, Inheritance.callStatic(GDForEachChildVariableEvent, "create2", .{ @"type", jsonObject }));
        } else if (Object.same(@"type", Inheritance.fieldPointer(eventTypeFactory.?, "GROUP").*)) {
            return Inheritance.upcast(?*GDEvent, Inheritance.callStatic(GDGroupEvent, "create2", .{ @"type", jsonObject }));
        } else if (Object.same(@"type", Inheritance.fieldPointer(eventTypeFactory.?, "LINK").*)) {
            return Inheritance.upcast(?*GDEvent, Inheritance.callStatic(GDLinkEvent, "create2", .{ @"type", jsonObject }));
        } else if (Object.same(@"type", Inheritance.fieldPointer(eventTypeFactory.?, "REPEAT").*)) {
            return Inheritance.upcast(?*GDEvent, Inheritance.callStatic(GDRepeatEvent, "create2", .{ @"type", jsonObject }));
        } else if (Object.same(@"type", Inheritance.fieldPointer(eventTypeFactory.?, "STANDARD").*)) {
            return Inheritance.upcast(?*GDEvent, Inheritance.callStatic(GDStandardEvent, "create2", .{ @"type", jsonObject }));
        } else if (Object.same(@"type", Inheritance.fieldPointer(eventTypeFactory.?, "WHILE").*)) {
            return Inheritance.upcast(?*GDEvent, Inheritance.callStatic(GDWhileEvent, "create2", .{ @"type", jsonObject }));
        }
        return Inheritance.upcast(?*GDEvent, Inheritance.upcast(?*GDEvent, (jclinit_N66607: { Inheritance.clinit(GDEvent); break :jclinit_N66607 Inheritance.Declaring(GDEvent, "NULL_GDEVENT").NULL_GDEVENT; })));
    }
};

