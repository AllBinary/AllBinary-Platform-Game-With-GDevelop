// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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
// package org.allbinary.game.configuration.persistance

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const GDStructure = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.configuration.persistance.GDStructure";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    Size: i32 = 0,
    pub var instance: ?*GDStructure = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDStructure.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.configuration.persistance.GDStructure");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.configuration.persistance.GDStructure");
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
        this.Size = -1;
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
    

    pub fn getInstance() ?*GDStructure {
        if (Self.jclinit()) return Inheritance.none(?*GDStructure);
        return Inheritance.upcast(?*GDStructure, Inheritance.upcast(?*GDStructure, JavaRc.rd(GDStructure.instance)));
    }
    

    pub fn getJSONType(self: *Self) i32 {
        _ = &self;
        const JReturn_2 = i32;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_2))); return Inheritance.none(JReturn_2); }
    }
    

    pub fn toJSONAsString(self: *Self) ?*String {
        _ = &self;
        const JReturn_3 = ?*String;
        { Inheritance.throwObject((Inheritance.jx(RuntimeException.create()) orelse return Inheritance.none(JReturn_3))); return Inheritance.none(JReturn_3); }
    }
};

