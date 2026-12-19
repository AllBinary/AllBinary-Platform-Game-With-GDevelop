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
const ResourceLoadingLevelFactory = @import("org/allbinary/game/resource/ResourceLoadingLevelFactory.zig").ResourceLoadingLevelFactory;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const BaseResourceAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.zig").BaseResourceAnimationInterfaceFactoryInterfaceFactory;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GraphicsFeatureFactory = @import("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.zig").GraphicsFeatureFactory;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    base: BaseResourceAnimationInterfaceFactoryInterfaceFactory = undefined,
    pub const DEFAULT_EARLY_IMAGE_ANIMATIONS: ?*String = String.literal("Early Image Animations");
    

    pub fn create1(name: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(name);
        return this;
    }

    pub fn jinit1(this: *Self, name: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ name, Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }), Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }), Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }) });
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self, level: i32) void {
        _ = Inheritance.call(self, "initImageCache", .{ ImageCacheFactory.getInstance(), level });
    }
    

    // throws Exception
    pub fn initImageCache(self: *Self, imageCache: ?*ImageCache, level: i32) void {
        _ = imageCache;
        if (Inheritance.call(self, "isInitialized", .{  })) {
            return;
        }
        _ = Inheritance.callSuper(&self.base, "init", .{ level });
    }
    

    pub fn isFeature(self: *Self) bool {
        _ = &self;
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(GraphicsFeatureFactory.getInstance().?, "IMAGE_GRAPHICS").* }) and Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(GraphicsFeatureFactory.getInstance().?, "IMAGE_TO_ARRAY_GRAPHICS").* }) and !Inheritance.call(features.?, "isDefault", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL").* })) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn isLoadingLevel(self: *Self, level: i32) bool {
        if (level == Inheritance.call(Inheritance.fieldPointer(ResourceLoadingLevelFactory.getInstance().?, "LOAD_EARLY").*.?, "getLevel", .{  })) {
            return true;
        } else {
            return Inheritance.callSuper(&self.base, "isLoadingLevel", .{ level });
        }
    }
    

    // throws Exception
    pub fn addRectangles(self: *Self) void {
        _ = &self;
    }
};

