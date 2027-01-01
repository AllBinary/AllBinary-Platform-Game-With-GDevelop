// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.gd.layer.resources

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const AppShaderResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.gd.layer.resources.AppShaderResources";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER: ?*String = null,
    LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER: ?*String = null,
    VERTEX_ARRAY: []?*String = &.{},
    FRAGMENT_ARRAY: []?*String = &.{},
    pub var instance: ?*AppShaderResources = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&instance, (Inheritance.jx(AppShaderResources.create()) orelse return));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.gd.layer.resources.AppShaderResources");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.gd.layer.resources.AppShaderResources");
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
        JavaRc.store(&this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER, String.literal("like2_fixed_pipeline_lighting_vertex_shader_glsl"));
        JavaRc.store(&this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER, String.literal("like2_fixed_pipeline_lighting_fragment_shader_glsl"));
        JavaRc.store(&this.VERTEX_ARRAY, Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER) }));
        JavaRc.store(&this.FRAGMENT_ARRAY, Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER) }));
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
    

    pub fn getInstance() ?*AppShaderResources {
        if (Self.jclinit()) return Inheritance.none(?*AppShaderResources);
        return Inheritance.upcast(?*AppShaderResources, Inheritance.upcast(?*AppShaderResources, JavaRc.rd(AppShaderResources.instance)));
    }
    

    pub fn getVertexShader(self: *Self, shaderIndex: i32) ?*String {
        const JReturn_2 = ?*String;
        return Inheritance.upcast(?*String, JavaRc.rd((Inheritance.at(self.VERTEX_ARRAY, shaderIndex) orelse return Inheritance.none(JReturn_2)).*));
    }
    

    pub fn getFragmentShader(self: *Self, shaderIndex: i32) ?*String {
        const JReturn_3 = ?*String;
        return Inheritance.upcast(?*String, JavaRc.rd((Inheritance.at(self.FRAGMENT_ARRAY, shaderIndex) orelse return Inheritance.none(JReturn_3)).*));
    }
};

