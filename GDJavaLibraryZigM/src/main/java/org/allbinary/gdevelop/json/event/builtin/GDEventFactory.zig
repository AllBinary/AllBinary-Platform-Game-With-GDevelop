// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pub var instance: ?*GDEventFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDEventFactory.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.gdevelop.json.event.builtin.GDEventFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.gdevelop.json.event.builtin.GDEventFactory");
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

    pub fn create() *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn getInstance() ?*GDEventFactory {
        if (Self.jclinit()) return Inheritance.none(?*GDEventFactory);
        return Inheritance.upcast(?*GDEventFactory, Inheritance.upcast(?*GDEventFactory, JavaRc.rd(GDEventFactory.instance)));
    }
    

    pub fn create_Method(self: *Self, jsonObject: ?*JSONObject) ?*GDEvent {
        _ = &self;
        const JReturn_2 = ?*GDEvent;
        const gdProjectStrings: ?*GDProjectStrings = Inheritance.upcast(?*GDProjectStrings, (Inheritance.jx(GDProjectStrings.getInstance()) orelse return Inheritance.none(JReturn_2)));
        const eventTypeFactory: ?*GDEventTypeFactory = Inheritance.upcast(?*GDEventTypeFactory, (Inheritance.jx(GDEventTypeFactory.getInstance()) orelse return Inheritance.none(JReturn_2)));
        var @"type": ?*String = Inheritance.upcast(?*String, (Inheritance.jx((jsonObject orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).getString(JavaRc.rd(Inheritance.fieldPointer((gdProjectStrings orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "TYPE").*))) orelse return Inheritance.none(JReturn_2)));
        if ((Inheritance.jx(Inheritance.call(String.literal("BuiltinCommonInstructions::JsCode").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_2))) {
            return GDEvent.create2(@"type", jsonObject);
        }
        @"type" = Inheritance.upcast(@TypeOf(@"type"), (Inheritance.jx((eventTypeFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }).get(@"type")) orelse return Inheritance.none(JReturn_2)));
        if (Object.same(@"type", JavaRc.rd(Inheritance.fieldPointer((eventTypeFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "COMMENT").*))) {
            return Inheritance.upcast(?*GDEvent, GDCommentEvent.create2(@"type", jsonObject));
        } else if (Object.same(@"type", JavaRc.rd(Inheritance.fieldPointer((eventTypeFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "FOR_EACH").*))) {
            return Inheritance.upcast(?*GDEvent, GDForEachEvent.create2(@"type", jsonObject));
        } else if (Object.same(@"type", JavaRc.rd(Inheritance.fieldPointer((eventTypeFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "FOR_EACH_CHILD").*))) {
            return Inheritance.upcast(?*GDEvent, GDForEachChildVariableEvent.create2(@"type", jsonObject));
        } else if (Object.same(@"type", JavaRc.rd(Inheritance.fieldPointer((eventTypeFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "GROUP").*))) {
            return Inheritance.upcast(?*GDEvent, GDGroupEvent.create2(@"type", jsonObject));
        } else if (Object.same(@"type", JavaRc.rd(Inheritance.fieldPointer((eventTypeFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "LINK").*))) {
            return Inheritance.upcast(?*GDEvent, GDLinkEvent.create2(@"type", jsonObject));
        } else if (Object.same(@"type", JavaRc.rd(Inheritance.fieldPointer((eventTypeFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "REPEAT").*))) {
            return Inheritance.upcast(?*GDEvent, GDRepeatEvent.create2(@"type", jsonObject));
        } else if (Object.same(@"type", JavaRc.rd(Inheritance.fieldPointer((eventTypeFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "STANDARD").*))) {
            return Inheritance.upcast(?*GDEvent, GDStandardEvent.create2(@"type", jsonObject));
        } else if (Object.same(@"type", JavaRc.rd(Inheritance.fieldPointer((eventTypeFactory orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "WHILE").*))) {
            return Inheritance.upcast(?*GDEvent, GDWhileEvent.create2(@"type", jsonObject));
        }
        return Inheritance.upcast(?*GDEvent, Inheritance.upcast(?*GDEvent, JavaRc.rd((jclinit_N66922: { if (Inheritance.initialize(GDEvent)) return Inheritance.none(JReturn_2); break :jclinit_N66922 Inheritance.Declaring(GDEvent, "NULL_GDEVENT").NULL_GDEVENT; }))));
    }
};

