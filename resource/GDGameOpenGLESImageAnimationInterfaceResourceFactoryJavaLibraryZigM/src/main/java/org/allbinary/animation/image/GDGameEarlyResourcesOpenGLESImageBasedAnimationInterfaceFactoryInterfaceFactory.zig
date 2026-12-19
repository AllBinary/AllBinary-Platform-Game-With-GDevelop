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
// package org.allbinary.animation.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const OpenGLImageCacheFactory = @import("org/allbinary/image/opengles/OpenGLImageCacheFactory.zig").OpenGLImageCacheFactory;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GraphicsFeatureFactory = @import("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.zig").GraphicsFeatureFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory";
    base: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = undefined,
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ String.literal("Early OpenGL Image Animations") });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self, level: i32) void {
        _ = Inheritance.callSuper(&self.base, "initImageCache", .{ OpenGLImageCacheFactory.getInstance(), level });
    }
    

    pub fn isFeature(self: *Self) bool {
        _ = &self;
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(GraphicsFeatureFactory.getInstance().?, "IMAGE_GRAPHICS").* }) and Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(GraphicsFeatureFactory.getInstance().?, "IMAGE_TO_ARRAY_GRAPHICS").* }) and Inheritance.call(features.?, "isDefault", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL").* })) {
            return true;
        } else {
            return false;
        }
    }
};

