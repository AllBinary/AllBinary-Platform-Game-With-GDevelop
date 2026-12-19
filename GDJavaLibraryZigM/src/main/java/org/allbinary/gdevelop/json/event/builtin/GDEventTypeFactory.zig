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
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const GDEventTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    COMMENT: ?*String = null,
    FOR_EACH: ?*String = null,
    FOR_EACH_CHILD: ?*String = null,
    GROUP: ?*String = null,
    LINK: ?*String = null,
    REPEAT: ?*String = null,
    STANDARD: ?*String = null,
    WHILE: ?*String = null,
    var instance: ?*GDEventTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDEventTypeFactory.create();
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
        this.COMMENT = String.literal("BuiltinCommonInstructions::Comment");
        this.FOR_EACH = String.literal("BuiltinCommonInstructions::ForEach");
        this.FOR_EACH_CHILD = String.literal("BuiltinCommonInstructions::ForEachChild");
        this.GROUP = String.literal("BuiltinCommonInstructions::Group");
        this.LINK = String.literal("BuiltinCommonInstructions::Link");
        this.REPEAT = String.literal("BuiltinCommonInstructions::Repeat");
        this.STANDARD = String.literal("BuiltinCommonInstructions::Standard");
        this.WHILE = String.literal("BuiltinCommonInstructions::While");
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
        this.initFields();
    }
    

    pub fn getInstance() ?*GDEventTypeFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDEventTypeFactory, Inheritance.upcast(?*GDEventTypeFactory, GDEventTypeFactory.instance));
    }
    

    pub fn get(self: *Self, @"type": ?*String) ?*String {
        if (Inheritance.call(@"type".?, "compareTo", .{ self.COMMENT }) == 0) {
            return Inheritance.upcast(?*String, self.COMMENT);
        } else if (Inheritance.call(@"type".?, "compareTo", .{ self.FOR_EACH }) == 0) {
            return Inheritance.upcast(?*String, self.FOR_EACH);
        } else if (Inheritance.call(@"type".?, "compareTo", .{ self.FOR_EACH_CHILD }) == 0) {
            return Inheritance.upcast(?*String, self.FOR_EACH_CHILD);
        } else if (Inheritance.call(@"type".?, "compareTo", .{ self.GROUP }) == 0) {
            return Inheritance.upcast(?*String, self.GROUP);
        } else if (Inheritance.call(@"type".?, "compareTo", .{ self.LINK }) == 0) {
            return Inheritance.upcast(?*String, self.LINK);
        } else if (Inheritance.call(@"type".?, "compareTo", .{ self.REPEAT }) == 0) {
            return Inheritance.upcast(?*String, self.REPEAT);
        } else if (Inheritance.call(@"type".?, "compareTo", .{ self.STANDARD }) == 0) {
            return Inheritance.upcast(?*String, self.STANDARD);
        } else if (Inheritance.call(@"type".?, "compareTo", .{ self.WHILE }) == 0) {
            return Inheritance.upcast(?*String, self.WHILE);
        }
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*));
    }
};

