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
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const GDTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDTypeFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    STRING: ?*String = null,
    NUMBER: ?*String = null,
    BOOLEAN: ?*String = null,
    STRUCTURE: ?*String = null,
    ARRAY: ?*String = null,
    var instance: ?*GDTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDTypeFactory.create();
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
        this.STRING = String.literal("String");
        this.NUMBER = String.literal("Number");
        this.BOOLEAN = String.literal("Boolean");
        this.STRUCTURE = String.literal("Structure");
        this.ARRAY = String.literal("Array");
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
    

    pub fn getInstance() ?*GDTypeFactory {
        Self.jclinit();
        return Inheritance.upcast(?*GDTypeFactory, Inheritance.upcast(?*GDTypeFactory, GDTypeFactory.instance));
    }
    

    pub fn get(self: *Self, @"type": ?*String) ?*String {
        if (Inheritance.call(self.STRING.?, "compareTo", .{ @"type" }) == 0) {
            return Inheritance.upcast(?*String, self.STRING);
        } else if (Inheritance.call(self.NUMBER.?, "compareTo", .{ @"type" }) == 0) {
            return Inheritance.upcast(?*String, self.NUMBER);
        } else if (Inheritance.call(self.BOOLEAN.?, "compareTo", .{ @"type" }) == 0) {
            return Inheritance.upcast(?*String, self.BOOLEAN);
        } else if (Inheritance.call(self.STRUCTURE.?, "compareTo", .{ @"type" }) == 0) {
            return Inheritance.upcast(?*String, self.STRUCTURE);
        } else if (Inheritance.call(self.ARRAY.?, "compareTo", .{ @"type" }) == 0) {
            return Inheritance.upcast(?*String, self.ARRAY);
        }
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "NULL_STRING").*));
    }
    

    pub fn isPrimitive(self: *Self, @"type": ?*String) bool {
        if (Object.same(self.STRING, @"type")) {
            return true;
        } else if (Object.same(self.NUMBER, @"type")) {
            return true;
        } else if (Object.same(self.BOOLEAN, @"type")) {
            return true;
        }
        return false;
    }
};

