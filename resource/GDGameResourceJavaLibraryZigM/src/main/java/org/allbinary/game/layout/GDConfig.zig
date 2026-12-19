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
// package org.allbinary.game.layout

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const SWTUtil = @import("org/allbinary/game/layer/SWTUtil.zig").SWTUtil;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;

pub const GDConfig = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layout.GDConfig";
    pub const java_numeric_methods = .{ .{ "getScale2", "getScale2" }, };
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    var instance: ?*GDConfig = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GDConfig.create();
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
    }
    

    pub fn getInstance() ?*GDConfig {
        Self.jclinit();
        return Inheritance.upcast(?*GDConfig, Inheritance.upcast(?*GDConfig, GDConfig.instance));
    }
    

    pub fn getScale(self: *Self) f32 {
        _ = &self;
        if (AndroidUtil.isAndroid()) {
            return 0.75;
        } else {
            return 1.0;
        }
    }
    

    pub fn getScale2(self: *Self) f32 {
        _ = &self;
        if (AndroidUtil.isAndroid()) {
            return 0.75;
        } else {
            return 2.0;
        }
    }
    

    pub fn getInverseScale(self: *Self) f32 {
        _ = &self;
        if (AndroidUtil.isAndroid()) {
            return 1.0;
        } else {
            return 0.75;
        }
    }
    

    pub fn getScaleHack(self: *Self) i32 {
        _ = &self;
        if ((jclinit_N66073: { Inheritance.clinit(SWTUtil); break :jclinit_N66073 SWTUtil.isSWT; }) or AndroidUtil.isAndroid()) {
            return 2;
        } else {
            return 3;
        }
    }
    

    pub fn getFontScale(self: *Self, fontSize: f32) f32 {
        _ = &self;
        if (AndroidUtil.isAndroid()) {
            return fontSize;
        } else {
            return fontSize / 2.0;
        }
    }
    

    pub fn getGameScale(self: *Self, androidScale: f32, htmlScale: f32, j2seScale: f32) f32 {
        _ = &self;
        if (AndroidUtil.isAndroid()) {
            return androidScale;
        } else {
            if (J2MEUtil.isHTML()) {
                return htmlScale;
            } else {
                return j2seScale;
            }
        }
    }
    

    pub fn getScaleThreed(self: *Self, layoutScale: f32) f32 {
        _ = &self;
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, OpenGLFeatureFactory.getInstance());
        var isThreed: bool = false;
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_2D_AND_3D").* }) or Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_3D").* })) {
            isThreed = true;
        }
        if (AndroidUtil.isAndroid() and isThreed) {
            return layoutScale;
        } else {
            return 1.0;
        }
    }
};

