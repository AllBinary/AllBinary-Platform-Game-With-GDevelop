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
// package org.allbinary.game.layer.form

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const GDForm = @import("org/allbinary/game/layer/form/GDForm.zig").GDForm;
const GDFormInput = @import("org/allbinary/game/layer/form/GDFormInput.zig").GDFormInput;

pub const GDFormInputProcessor = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.form.GDFormInputProcessor";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    pub var instance: ?*GDFormInputProcessor = null;
    pub var gdForm: ?*GDForm = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(GDFormInputProcessor.create()) orelse return));
        JavaRc.store(&gdForm, (Inheritance.jx(GDForm.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.layer.form.GDFormInputProcessor");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.layer.form.GDFormInputProcessor");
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
    

    pub fn getInstance() ?*GDFormInputProcessor {
        if (Self.jclinit()) return Inheritance.none(?*GDFormInputProcessor);
        return Inheritance.upcast(?*GDFormInputProcessor, Inheritance.upcast(?*GDFormInputProcessor, JavaRc.rd(GDFormInputProcessor.instance)));
    }
    

    pub fn append(self: *Self, gdFormInput: ?*GDFormInput) void {
        _ = gdFormInput;
        _ = &self;
    }
    

    pub fn open(self: *Self) void {
        _ = &self;
    }
    

    pub fn close(self: *Self) void {
        _ = &self;
    }
    

    pub fn reset(self: *Self) void {
        _ = &self;
    }
};

