// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Number = @import("java/lang/Number.zig").Number;

pub const GDVariableNameUtil = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDVariableNameUtil";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    NOT_FOUND: ?Object = null,
    pub var instance: ?*GDVariableNameUtil = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDVariableNameUtil.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDVariableNameUtil");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDVariableNameUtil");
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
        JavaRc.store(&this.NOT_FOUND, Inheritance.upcast(?Object, Inheritance.fieldPointer(((Inheritance.jx(NullUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "NULL_OBJECT").*));
    }
    

    pub fn getInstance() ?*GDVariableNameUtil {
        if (Self.jclinit()) return Inheritance.none(?*GDVariableNameUtil);
        return Inheritance.upcast(?*GDVariableNameUtil, Inheritance.upcast(?*GDVariableNameUtil, JavaRc.rd(GDVariableNameUtil.instance)));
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
        this.initFields(); if (Inheritance.thrown()) return;
    }
    

    pub fn convert__int_Any(self: *Self, old: i32, value: ?Object) i32 {
        _ = &self;
        const JReturn_3 = i32;
        return (if (Object.instanceOf(Object.of(value), Number)) (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, value)) orelse return Inheritance.none(JReturn_3))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "intValue", .{  })) orelse return Inheritance.none(JReturn_3)) else old);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn convert__long_Any(self: *Self, old: i64, value: ?Object) i64 {
        _ = &self;
        const JReturn_4 = i64;
        return (if (Object.instanceOf(Object.of(value), Number)) (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, value)) orelse return Inheritance.none(JReturn_4))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "longValue", .{  })) orelse return Inheritance.none(JReturn_4)) else old);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn convert__float_Any(self: *Self, old: f32, value: ?Object) f32 {
        _ = &self;
        const JReturn_5 = f32;
        return (if (Object.instanceOf(Object.of(value), Number)) (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, value)) orelse return Inheritance.none(JReturn_5))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "floatValue", .{  })) orelse return Inheritance.none(JReturn_5)) else old);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn convert__double_Any(self: *Self, old: f64, value: ?Object) f64 {
        _ = &self;
        const JReturn_6 = f64;
        return (if (Object.instanceOf(Object.of(value), Number)) (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, value)) orelse return Inheritance.none(JReturn_6))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_6); }), "doubleValue", .{  })) orelse return Inheritance.none(JReturn_6)) else old);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn convert__boolean_Any(self: *Self, old: bool, value: ?Object) bool {
        _ = &self;
        const JReturn_7 = bool;
        return (if (Object.instanceOf(Object.of(value), Boolean)) (Inheritance.jx(Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Boolean, value)) orelse return Inheritance.none(JReturn_7))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "booleanValue", .{  })) orelse return Inheritance.none(JReturn_7)) else old);
    }
    

    pub fn arrayValue(self: *Self, current: ?Object, value: ?Object) ?Object {
        _ = &self;
        const JReturn_8 = ?Object;
        if ((!Object.isNull(value) and Object.same((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(current).?.class)))) orelse return Inheritance.none(JReturn_8)), (Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(value).?.class)))) orelse return Inheritance.none(JReturn_8))))) {
            return Inheritance.upcast(?Object, Inheritance.upcast(?Object, Inheritance.cast(?Object, value)));
        }
        return Inheritance.upcast(?Object, current);
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn convert__String_Any(self: *Self, old: ?*String, value: ?Object) ?*String {
        _ = old;
        _ = &self;
        return Inheritance.upcast(?*String, Object.toString(Object.of(value)));
    }
};

