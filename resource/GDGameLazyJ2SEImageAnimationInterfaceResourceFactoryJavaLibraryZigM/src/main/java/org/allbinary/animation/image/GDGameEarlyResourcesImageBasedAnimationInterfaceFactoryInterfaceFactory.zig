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
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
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
        JavaRc.born(this);
        this.jinit1(name);
        return this;
    }

    pub fn jinit1(this: *Self, name: ?*String) void {
        _ = &this;
        Inheritance.construct(&this.base, "create4", .{ name, (Inheritance.jx(((Inheritance.jx(StdUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).createHashtable()) orelse return), (Inheritance.jx(((Inheritance.jx(StdUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).createHashtable()) orelse return), (Inheritance.jx(((Inheritance.jx(StdUtil.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).createHashtable()) orelse return) }); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self, level: i32) void {
        _ = self.initImageCache((Inheritance.jx(ImageCacheFactory.getInstance()) orelse return), level);
    }
    

    // throws Exception
    pub fn initImageCache(self: *Self, imageCache: ?*ImageCache, level: i32) void {
        _ = imageCache;
        if ((Inheritance.jx(self.base.isInitialized()) orelse return)) {
            return;
        }
        _ = self.base.init(level);
    }
    

    pub fn isFeature(self: *Self) bool {
        _ = &self;
        const JReturn_4 = bool;
        const features: ?*Features = Inheritance.upcast(?*Features, (Inheritance.jx(Features.getInstance()) orelse return Inheritance.none(JReturn_4)));
        if ((((Inheritance.jx(jcall_N66427: { const jcall_N66427_jo = features; const jcall_N66427_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GraphicsFeatureFactory.getInstance()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "IMAGE_GRAPHICS").*) }; break :jcall_N66427 Inheritance.call((jcall_N66427_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "isFeature", jcall_N66427_ja); }) orelse return Inheritance.none(JReturn_4)) and (Inheritance.jx(jcall_N66487: { const jcall_N66487_jo = features; const jcall_N66487_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GraphicsFeatureFactory.getInstance()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "IMAGE_TO_ARRAY_GRAPHICS").*) }; break :jcall_N66487 Inheritance.call((jcall_N66487_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "isFeature", jcall_N66487_ja); }) orelse return Inheritance.none(JReturn_4))) and !(Inheritance.jx(jcall_N66554: { const jcall_N66554_jo = features; const jcall_N66554_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(OpenGLFeatureFactory.getInstance()) orelse return Inheritance.none(JReturn_4)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "OPENGL").*) }; break :jcall_N66554 Inheritance.call((jcall_N66554_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "isDefault", jcall_N66554_ja); }) orelse return Inheritance.none(JReturn_4)))) {
            return true;
        } else {
            return false;
        }
    }
    

    pub fn isLoadingLevel(self: *Self, level: i32) bool {
        const JReturn_5 = bool;
        if ((level == (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(ResourceLoadingLevelFactory.getInstance()) orelse return Inheritance.none(JReturn_5)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "LOAD_EARLY").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }).getLevel()) orelse return Inheritance.none(JReturn_5)))) {
            return true;
        } else {
            return self.base.isLoadingLevel(level);
        }
    }
    

    // throws Exception
    pub fn addRectangles(self: *Self) void {
        _ = &self;
    }
};

