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
const BaseResourceAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.zig").BaseResourceAnimationInterfaceFactoryInterfaceFactory;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GraphicsFeatureFactory = @import("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.zig").GraphicsFeatureFactory;
const ProgressCanvas = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.zig").ProgressCanvas;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory";
    base: BaseResourceAnimationInterfaceFactoryInterfaceFactory = undefined,
    pub const DEFAULT_IMAGE_ANIMATIONS: ?*String = String.literal("Image Animations");
    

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
        const portion: i32 = 120;
        const loadingString: ?*String = Inheritance.upcast(?*String, String.plus((Inheritance.jx(Object.toString(Object.of(self))) orelse return), String.literal(" Loading: ")));
        var index: i32 = 0;
        const progressCanvas: ?*ProgressCanvas = Inheritance.upcast(?*ProgressCanvas, (Inheritance.jx(ProgressCanvasFactory.getInstance()) orelse return));
        _ = (Inheritance.jx(jcall_N66475: { const jcall_N66475_jo = progressCanvas; const jcall_N66475_ja = .{ portion, String.plus(loadingString, value_N66525: { const value_N66525_value = index; index +%= 1; break :value_N66525 value_N66525_value; }) }; break :jcall_N66475 Inheritance.call((jcall_N66475_jo orelse { Inheritance.raiseNull(); return; }), "addNormalPortion", jcall_N66475_ja); }) orelse return);
        _ = (Inheritance.jx(self.addRectangles()) orelse return);
        _ = (Inheritance.jx(jcall_N66574: { const jcall_N66574_jo = progressCanvas; const jcall_N66574_ja = .{ portion, String.plus(loadingString, value_N66624: { const value_N66624_value = index; index +%= 1; break :value_N66624 value_N66624_value; }) }; break :jcall_N66574 Inheritance.call((jcall_N66574_jo orelse { Inheritance.raiseNull(); return; }), "addNormalPortion", jcall_N66574_ja); }) orelse return);
        _ = self.base.init(level);
    }
    

    pub fn isLoadingLevel(self: *Self, level: i32) bool {
        if (((level > @as(i32, 0)) and (level < (@as(i32, std.math.maxInt(i32)) -% @as(i32, 100))))) {
            return true;
        } else {
            return self.base.isLoadingLevel(level);
        }
    }
    

    pub fn isFeature(self: *Self) bool {
        _ = &self;
        const JReturn_5 = bool;
        const features: ?*Features = Inheritance.upcast(?*Features, (Inheritance.jx(Features.getInstance()) orelse return Inheritance.none(JReturn_5)));
        if ((((Inheritance.jx(jcall_N67038: { const jcall_N67038_jo = features; const jcall_N67038_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GraphicsFeatureFactory.getInstance()) orelse return Inheritance.none(JReturn_5)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "IMAGE_GRAPHICS").*) }; break :jcall_N67038 Inheritance.call((jcall_N67038_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "isFeature", jcall_N67038_ja); }) orelse return Inheritance.none(JReturn_5)) and (Inheritance.jx(jcall_N67098: { const jcall_N67098_jo = features; const jcall_N67098_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(GraphicsFeatureFactory.getInstance()) orelse return Inheritance.none(JReturn_5)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "IMAGE_TO_ARRAY_GRAPHICS").*) }; break :jcall_N67098 Inheritance.call((jcall_N67098_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "isFeature", jcall_N67098_ja); }) orelse return Inheritance.none(JReturn_5))) and !(Inheritance.jx(jcall_N67165: { const jcall_N67165_jo = features; const jcall_N67165_ja = .{ JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(OpenGLFeatureFactory.getInstance()) orelse return Inheritance.none(JReturn_5)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "OPENGL").*) }; break :jcall_N67165 Inheritance.call((jcall_N67165_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "isDefault", jcall_N67165_ja); }) orelse return Inheritance.none(JReturn_5)))) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn addRectangles(self: *Self) void {
        _ = &self;
    }
};

