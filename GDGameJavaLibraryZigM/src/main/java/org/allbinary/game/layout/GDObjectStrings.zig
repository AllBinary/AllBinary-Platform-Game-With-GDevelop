//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.layout

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const GDObjectStrings = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDObjectStrings";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    GDOBJECT: ?*String = null,
    NAME: ?*String = null,
    GD_GAME_LAYER_WAS_NULL: ?*String = null,
    CALLING_GDNODE: ?*String = null,
    pub var instance: ?*GDObjectStrings = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDObjectStrings.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layout.GDObjectStrings");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layout.GDObjectStrings");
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
        JavaRc.store(&this.GDOBJECT, String.literal("GDObject"));
        JavaRc.store(&this.NAME, String.literal("name"));
        JavaRc.store(&this.GD_GAME_LAYER_WAS_NULL, String.literal("GDGameLayer was null"));
        JavaRc.store(&this.CALLING_GDNODE, String.literal(" calling GDNode: "));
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
    

    pub fn getInstance() ?*GDObjectStrings {
        if (Self.jclinit()) return Inheritance.none(?*GDObjectStrings);
        return Inheritance.upcast(?*GDObjectStrings, Inheritance.upcast(?*GDObjectStrings, JavaRc.rd(GDObjectStrings.instance)));
    }
};

