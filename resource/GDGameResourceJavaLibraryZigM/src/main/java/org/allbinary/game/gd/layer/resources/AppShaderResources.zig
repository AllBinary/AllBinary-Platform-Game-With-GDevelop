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
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");

pub const AppShaderResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.gd.layer.resources.AppShaderResources";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER: ?*String = null,
    LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER: ?*String = null,
    VERTEX_ARRAY: []?*String = &.{},
    FRAGMENT_ARRAY: []?*String = &.{},
    var instance: ?*AppShaderResources = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AppShaderResources.create();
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
        this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = String.literal("like2_fixed_pipeline_lighting_vertex_shader_glsl");
        this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = String.literal("like2_fixed_pipeline_lighting_fragment_shader_glsl");
        this.VERTEX_ARRAY = (allocator.dupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER) }) catch unreachable);
        this.FRAGMENT_ARRAY = (allocator.dupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER) }) catch unreachable);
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
    

    pub fn getInstance() ?*AppShaderResources {
        Self.jclinit();
        return Inheritance.upcast(?*AppShaderResources, Inheritance.upcast(?*AppShaderResources, AppShaderResources.instance));
    }
    

    pub fn getVertexShader(self: *Self, shaderIndex: i32) ?*String {
        return Inheritance.upcast(?*String, self.VERTEX_ARRAY[@intCast(shaderIndex)]);
    }
    

    pub fn getFragmentShader(self: *Self, shaderIndex: i32) ?*String {
        return Inheritance.upcast(?*String, self.FRAGMENT_ARRAY[@intCast(shaderIndex)]);
    }
};

