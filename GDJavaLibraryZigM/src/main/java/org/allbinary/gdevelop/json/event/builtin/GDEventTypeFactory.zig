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
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;

pub const GDEventTypeFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    COMMENT: ?*String = null,
    FOR_EACH: ?*String = null,
    FOR_EACH_CHILD: ?*String = null,
    GROUP: ?*String = null,
    LINK: ?*String = null,
    REPEAT: ?*String = null,
    STANDARD: ?*String = null,
    WHILE: ?*String = null,
    pub var instance: ?*GDEventTypeFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDEventTypeFactory.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory");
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
        JavaRc.store(&this.COMMENT, String.literal("BuiltinCommonInstructions::Comment"));
        JavaRc.store(&this.FOR_EACH, String.literal("BuiltinCommonInstructions::ForEach"));
        JavaRc.store(&this.FOR_EACH_CHILD, String.literal("BuiltinCommonInstructions::ForEachChild"));
        JavaRc.store(&this.GROUP, String.literal("BuiltinCommonInstructions::Group"));
        JavaRc.store(&this.LINK, String.literal("BuiltinCommonInstructions::Link"));
        JavaRc.store(&this.REPEAT, String.literal("BuiltinCommonInstructions::Repeat"));
        JavaRc.store(&this.STANDARD, String.literal("BuiltinCommonInstructions::Standard"));
        JavaRc.store(&this.WHILE, String.literal("BuiltinCommonInstructions::While"));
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
    

    pub fn getInstance() ?*GDEventTypeFactory {
        if (Self.jclinit()) return Inheritance.none(?*GDEventTypeFactory);
        return Inheritance.upcast(?*GDEventTypeFactory, Inheritance.upcast(?*GDEventTypeFactory, JavaRc.rd(GDEventTypeFactory.instance)));
    }
    

    pub fn get(self: *Self, @"type": ?*String) ?*String {
        const JReturn_2 = ?*String;
        if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.COMMENT) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.COMMENT));
        } else if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.FOR_EACH) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.FOR_EACH));
        } else if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.FOR_EACH_CHILD) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_2)) or (Inheritance.jx(Inheritance.call(String.literal("BuiltinCommonInstructions::ForEachChildVariable").?, "equals", .{ @"type" })) orelse return Inheritance.none(JReturn_2)))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.FOR_EACH_CHILD));
        } else if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.GROUP) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.GROUP));
        } else if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.LINK) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.LINK));
        } else if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.REPEAT) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.REPEAT));
        } else if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.STANDARD) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.STANDARD));
        } else if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "compareTo", .{ JavaRc.rd(self.WHILE) })) orelse return Inheritance.none(JReturn_2)) == @as(i32, 0))) {
            return Inheritance.upcast(?*String, JavaRc.rd(self.WHILE));
        }
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(StringUtil.getInstance()) orelse return Inheritance.none(JReturn_2)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_2); }), "NULL_STRING").*)));
    }
};

