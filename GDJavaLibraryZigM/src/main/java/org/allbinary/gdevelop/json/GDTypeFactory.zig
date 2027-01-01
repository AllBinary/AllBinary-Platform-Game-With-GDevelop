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

pub const GDTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.GDTypeFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    STRING: ?*String = null,
    NUMBER: ?*String = null,
    BOOLEAN: ?*String = null,
    STRUCTURE: ?*String = null,
    ARRAY: ?*String = null,
    pub var instance: ?*GDTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDTypeFactory.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.gdevelop.json.GDTypeFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.gdevelop.json.GDTypeFactory");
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
        JavaRc.store(&this.STRING, String.literal("String"));
        JavaRc.store(&this.NUMBER, String.literal("Number"));
        JavaRc.store(&this.BOOLEAN, String.literal("Boolean"));
        JavaRc.store(&this.STRUCTURE, String.literal("Structure"));
        JavaRc.store(&this.ARRAY, String.literal("Array"));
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
        this.initFields();
    }
    

    pub fn getInstance() ?*GDTypeFactory {
        if (Self.jclinit()) return Inheritance.none(?*GDTypeFactory);
        return Inheritance.upcast(?*GDTypeFactory, Inheritance.upcast(?*GDTypeFactory, JavaRc.rd(GDTypeFactory.instance)));
    }
    

    pub fn get(self: *Self, @"type": ?*String) ?*String {
        const JReturn_2 = ?*String;
        if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.STRING) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ @"type" })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.STRING));
        } else if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.NUMBER) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ @"type" })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.NUMBER));
        } else if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.BOOLEAN) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ @"type" })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.BOOLEAN));
        } else if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.STRUCTURE) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ @"type" })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.STRUCTURE));
        } else if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.ARRAY) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ @"type" })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.ARRAY));
        }
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "NULL_STRING").*)));
    }
    

    pub fn isPrimitive(self: *Self, @"type": ?*String) bool {
        if (Object.same(JavaRc.rd(self.STRING), @"type")) {
            return true;
        } else if (Object.same(JavaRc.rd(self.NUMBER), @"type")) {
            return true;
        } else if (Object.same(JavaRc.rd(self.BOOLEAN), @"type")) {
            return true;
        }
        return false;
    }
};

