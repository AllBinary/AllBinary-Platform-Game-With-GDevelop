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
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create1", .{ String.literal("Early OpenGL Image Animations") }); if (Inheritance.thrown()) return;
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self, level: i32) void {
        _ = self.base.initImageCache((Inheritance.jx(OpenGLImageCacheFactory.getInstance()) orelse return), level);
    }
    

    pub fn isFeature(self: *Self) bool {
        _ = &self;
        const JReturn_3 = bool;
        const features: ?*Features = Inheritance.upcast(?*Features, (Inheritance.jx(Features.getInstance()) orelse return Inheritance.none(JReturn_3)));
        if ((((Inheritance.jx(jcall_N65972: { const jcall_N65972_jo = features; const jcall_N65972_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GraphicsFeatureFactory.getInstance()) orelse return Inheritance.none(JReturn_3)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "IMAGE_GRAPHICS").*) }; break :jcall_N65972 Inheritance.call((jcall_N65972_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "isFeature", jcall_N65972_ja); }) orelse return Inheritance.none(JReturn_3)) and (Inheritance.jx(jcall_N66032: { const jcall_N66032_jo = features; const jcall_N66032_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GraphicsFeatureFactory.getInstance()) orelse return Inheritance.none(JReturn_3)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "IMAGE_TO_ARRAY_GRAPHICS").*) }; break :jcall_N66032 Inheritance.call((jcall_N66032_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "isFeature", jcall_N66032_ja); }) orelse return Inheritance.none(JReturn_3))) and (Inheritance.jx(jcall_N66093: { const jcall_N66093_jo = features; const jcall_N66093_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(OpenGLFeatureFactory.getInstance()) orelse return Inheritance.none(JReturn_3)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "OPENGL").*) }; break :jcall_N66093 Inheritance.call((jcall_N66093_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_3); }), "isDefault", jcall_N66093_ja); }) orelse return Inheritance.none(JReturn_3)))) {
            return true;
        } else {
            return false;
        }
    }
};

