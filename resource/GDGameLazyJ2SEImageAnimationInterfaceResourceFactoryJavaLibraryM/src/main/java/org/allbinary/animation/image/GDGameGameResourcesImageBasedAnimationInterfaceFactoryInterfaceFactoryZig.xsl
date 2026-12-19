<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/game">
<xsl:if test="number($GD_CURRENT_INDEX)=0">
<xsl:text>//instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
// Generated Code Do Not Modify
// package org.allbinary.animation.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
const AnimationBehaviorFactory = @import("org/allbinary/animation/AnimationBehaviorFactory.zig").AnimationBehaviorFactory;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const AnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.zig").AnimationInterfaceFactoryInterfaceComposite;
const BaseAnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.zig").BaseAnimationInterfaceFactoryInterfaceComposite;
const IndexedAnimationBehaviorFactory = @import("org/allbinary/animation/IndexedAnimationBehaviorFactory.zig").IndexedAnimationBehaviorFactory;
const NullRotationAnimationFactory = @import("org/allbinary/animation/NullRotationAnimationFactory.zig").NullRotationAnimationFactory;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const SliderAnimationInterfaceFactory = @import("org/allbinary/animation/compound/SliderAnimationInterfaceFactory.zig").SliderAnimationInterfaceFactory;
const SimultaneousCompoundIndexedAnimationInterfaceFactory = @import("org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimationInterfaceFactory.zig").SimultaneousCompoundIndexedAnimationInterfaceFactory;
const BaseResourceAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.zig").BaseResourceAnimationInterfaceFactoryInterfaceFactory;
const LazyImageRotationAnimationFactory = @import("org/allbinary/animation/image/LazyImageRotationAnimationFactory.zig").LazyImageRotationAnimationFactory;
const AllBinaryJ2SEImageRotationAnimationFactory = @import("org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.zig").AllBinaryJ2SEImageRotationAnimationFactory;
const OneRowSpriteIndexedAnimationFactory = @import("org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.zig").OneRowSpriteIndexedAnimationFactory;
const CustomTextAnimationFactory = @import("org/allbinary/animation/text/CustomTextAnimationFactory.zig").CustomTextAnimationFactory;
const CustomTextBoxIndexedAnimationFactory = @import("org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.zig").CustomTextBoxIndexedAnimationFactory;
const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.zig").GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil;
const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.zig").GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources;
const ResourceLoadingLevelFactory = @import("org/allbinary/game/resource/ResourceLoadingLevelFactory.zig").ResourceLoadingLevelFactory;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GraphicsFeatureFactory = @import("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.zig").GraphicsFeatureFactory;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const PrimitiveIntUtil = @import("org/allbinary/logic/math/PrimitiveIntUtil.zig").PrimitiveIntUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogFactory = @import("org/allbinary/logic/communication/log/LogFactory.zig").LogFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/image/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.zig").GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    base: BaseResourceAnimationInterfaceFactoryInterfaceFactory = undefined,
    stringUtil: ?*StringUtil = null,
    pointFactory: ?*PointFactory = null,
    specialAnimationResources: ?*GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources = null,
    scale: f32 = 0.0,
    halfScale: f32 = 0.0,
    scaleTouchButtons: f32 = 0.0,
    animationScale: i32 = 0,
    NaN: i32 = 0,
    angleIncrement: i16 = 0,
    sequenceArray: []i32 = &amp;.{},

    fn initFields(this: *Self) void {
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.specialAnimationResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources, GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance());
        this.scale = Inheritance.number(f32, GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().?.scale);
        this.halfScale = (this.scale) / 2.0;
        this.scaleTouchButtons = 1.0;
        this.animationScale = 1;
        this.NaN = 0;
        this.angleIncrement = 1;
        this.sequenceArray = (allocator.dupe(i32, &amp;[_]i32{ -1 }) catch unreachable);
    }
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create4", .{ String.literal("Game Image Animations"), Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }), Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }), Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }) });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self, level: i32) void {
        _ = Inheritance.call(self, "init", .{ ImageCacheFactory.getInstance(), level });
    }
    

    // throws Exception
    pub fn init2(self: *Self, imageCache: ?*ImageCache, level: i32) void {
        if (Inheritance.call(self, "isInitialized", .{  })) {
            return;
        }
        { // try
            const gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance()); _ = gameTickDisplayInfoSingleton;
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>TextObjectAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>TextObjectAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>TextObjectAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>TextObjectAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(Inheritance.callStatic(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "create3", .{ Inheritance.call(self, "getHashtable", .{  }), Inheritance.call(self, "getRectangleHashtable", .{  }), Inheritance.call(self, "getRectangleArrayOfArraysHashtable", .{  }) }), "init", .{ -1 });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        _ = Inheritance.callSuper(&amp;self.base, "init", .{ level });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(LazyImageRotationAnimationFactory, "create3", .{ 1, 0, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[1]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[1]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true }) })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N68737: { const array_N68737_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N68737_array, null); break :array_N68737 array_N68737_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(LazyImageRotationAnimationFactory, "create3", .{ 1, 1, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[2]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[2]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true }) })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N69582: { const array_N69582_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N69582_array, null); break :array_N69582 array_N69582_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo });
        const rectangleArrayOfArrays: [][]?*Rectangle = array_N69940: { const array_N69940_array = Inheritance.allocateArray([]?*Rectangle, @intCast(1)) catch unreachable; for (array_N69940_array) |*array_N69940_row| { array_N69940_row.* = Inheritance.allocateArray(?*Rectangle, @intCast(360)) catch unreachable; @memset(array_N69940_row.*, null); } break :array_N69940 array_N69940_array; };
        const hackScale: f32 = self.scale;
        const Invader21CollisionMask: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ @as(i32, @intFromFloat((0.0 * hackScale))), @as(i32, @intFromFloat((0.0 * hackScale))) }), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((48 - 0)))) * hackScale))), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((48 - 0)))) * hackScale))) });
        {
            var index2: i32 = 0;
            while (index2 &lt; 1) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index &lt; 360) : (index += 1) {
                rectangleArrayOfArrays[@intCast(index2)][@intCast(index)] = Inheritance.upcast(@TypeOf(rectangleArrayOfArrays[@intCast(index2)][@intCast(index)]), Invader21CollisionMask);
                }
            }
            }
        }
        _ = Inheritance.call(self, "addRectangleArrayOfArrays", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, rectangleArrayOfArrays });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(LazyImageRotationAnimationFactory, "create3", .{ 1, 2, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[3]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[3]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true }) })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N71002: { const array_N71002_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N71002_array, null); break :array_N71002 array_N71002_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo });
        const rectangleArrayOfArrays: [][]?*Rectangle = array_N71360: { const array_N71360_array = Inheritance.allocateArray([]?*Rectangle, @intCast(1)) catch unreachable; for (array_N71360_array) |*array_N71360_row| { array_N71360_row.* = Inheritance.allocateArray(?*Rectangle, @intCast(360)) catch unreachable; @memset(array_N71360_row.*, null); } break :array_N71360 array_N71360_array; };
        const hackScale: f32 = self.scale;
        const Invader31CollisionMask: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ @as(i32, @intFromFloat((0.0 * hackScale))), @as(i32, @intFromFloat((0.0 * hackScale))) }), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((48 - 0)))) * hackScale))), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((48 - 0)))) * hackScale))) });
        {
            var index2: i32 = 0;
            while (index2 &lt; 1) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index &lt; 360) : (index += 1) {
                rectangleArrayOfArrays[@intCast(index2)][@intCast(index)] = Inheritance.upcast(@TypeOf(rectangleArrayOfArrays[@intCast(index2)][@intCast(index)]), Invader31CollisionMask);
                }
            }
            }
        }
        _ = Inheritance.call(self, "addRectangleArrayOfArrays", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, rectangleArrayOfArrays });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(LazyImageRotationAnimationFactory, "create3", .{ 1, 3, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[4]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[4]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true }) })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N72422: { const array_N72422_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N72422_array, null); break :array_N72422 array_N72422_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.upcast(?*LazyImageRotationAnimationFactory, Anonymous1.create(self, 1, 4, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[5]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[5]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true })))) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N73679: { const array_N73679_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N73679_array, null); break :array_N73679 array_N73679_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), 1000, 600 });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo });
        const rectangleArrayOfArrays: [][]?*Rectangle = array_N73998: { const array_N73998_array = Inheritance.allocateArray([]?*Rectangle, @intCast(1)) catch unreachable; for (array_N73998_array) |*array_N73998_row| { array_N73998_row.* = Inheritance.allocateArray(?*Rectangle, @intCast(360)) catch unreachable; @memset(array_N73998_row.*, null); } break :array_N73998 array_N73998_array; };
        const autoScale: f32 = 1.0;
        const newX: f32 = Inheritance.divide((Inheritance.arithmetic(.subtract, Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo.?, "getWidth", .{  })) * 1.44, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo.?, "getWidth", .{  }))), 2);
        const newY: f32 = Inheritance.divide((Inheritance.arithmetic(.subtract, Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo.?, "getHeight", .{  })) * 1.44, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo.?, "getHeight", .{  }))), 2);
        const BackgroundRotationCollisionMask: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ @as(i32, @intFromFloat((newX * 3.0 * autoScale))), @as(i32, @intFromFloat((newY * 3.0 * autoScale))) }), Inheritance.number(i32, (Inheritance.number(f32, Inheritance.arithmetic(.multiply, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo.?, "getWidth", .{  }), 3)) * autoScale)), Inheritance.number(i32, (Inheritance.number(f32, Inheritance.arithmetic(.multiply, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo.?, "getHeight", .{  }), 3)) * autoScale)) });
        {
            var index2: i32 = 0;
            while (index2 &lt; 1) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index &lt; 360) : (index += 1) {
                rectangleArrayOfArrays[@intCast(index2)][@intCast(index)] = Inheritance.upcast(@TypeOf(rectangleArrayOfArrays[@intCast(index2)][@intCast(index)]), BackgroundRotationCollisionMask);
                }
            }
            }
        }
        _ = Inheritance.call(self, "addRectangleArrayOfArrays", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, rectangleArrayOfArrays });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(LazyImageRotationAnimationFactory, "create3", .{ 1, 5, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[6]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[6]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true }) })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N75273: { const array_N75273_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N75273_array, null); break :array_N75273 array_N75273_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>LayerInfo });
        const rectangleArrayOfArrays: [][]?*Rectangle = array_N75631: { const array_N75631_array = Inheritance.allocateArray([]?*Rectangle, @intCast(1)) catch unreachable; for (array_N75631_array) |*array_N75631_row| { array_N75631_row.* = Inheritance.allocateArray(?*Rectangle, @intCast(360)) catch unreachable; @memset(array_N75631_row.*, null); } break :array_N75631 array_N75631_array; };
        const hackScale: f32 = self.scale;
        const Bullet1CollisionMask: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ @as(i32, @intFromFloat((0.0 * hackScale))), @as(i32, @intFromFloat((0.0 * hackScale))) }), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((8 - 0)))) * hackScale))), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((8 - 0)))) * hackScale))) });
        {
            var index2: i32 = 0;
            while (index2 &lt; 1) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index &lt; 360) : (index += 1) {
                rectangleArrayOfArrays[@intCast(index2)][@intCast(index)] = Inheritance.upcast(@TypeOf(rectangleArrayOfArrays[@intCast(index2)][@intCast(index)]), Bullet1CollisionMask);
                }
            }
            }
        }
        _ = Inheritance.call(self, "addRectangleArrayOfArrays", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, rectangleArrayOfArrays });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(LazyImageRotationAnimationFactory, "create3", .{ 1, 6, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[7]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[7]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true }) })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N76693: { const array_N76693_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N76693_array, null); break :array_N76693 array_N76693_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), 128, 128 });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo });
        const rectangleArrayOfArrays: [][]?*Rectangle = array_N77012: { const array_N77012_array = Inheritance.allocateArray([]?*Rectangle, @intCast(1)) catch unreachable; for (array_N77012_array) |*array_N77012_row| { array_N77012_row.* = Inheritance.allocateArray(?*Rectangle, @intCast(360)) catch unreachable; @memset(array_N77012_row.*, null); } break :array_N77012 array_N77012_array; };
        const autoScale: f32 = 1.0;
        const newX: f32 = Inheritance.divide((Inheritance.arithmetic(.subtract, Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo.?, "getWidth", .{  })) * 1.44, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo.?, "getWidth", .{  }))), 2);
        const newY: f32 = Inheritance.divide((Inheritance.arithmetic(.subtract, Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo.?, "getHeight", .{  })) * 1.44, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo.?, "getHeight", .{  }))), 2);
        const LeftRotationCollisionMask: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ @as(i32, @intFromFloat((newX * 3.0 * autoScale))), @as(i32, @intFromFloat((newY * 3.0 * autoScale))) }), Inheritance.number(i32, (Inheritance.number(f32, Inheritance.arithmetic(.multiply, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo.?, "getWidth", .{  }), 3)) * autoScale)), Inheritance.number(i32, (Inheritance.number(f32, Inheritance.arithmetic(.multiply, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo.?, "getHeight", .{  }), 3)) * autoScale)) });
        {
            var index2: i32 = 0;
            while (index2 &lt; 1) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index &lt; 360) : (index += 1) {
                rectangleArrayOfArrays[@intCast(index2)][@intCast(index)] = Inheritance.upcast(@TypeOf(rectangleArrayOfArrays[@intCast(index2)][@intCast(index)]), LeftRotationCollisionMask);
                }
            }
            }
        }
        _ = Inheritance.call(self, "addRectangleArrayOfArrays", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, rectangleArrayOfArrays });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(LazyImageRotationAnimationFactory, "create3", .{ 1, 7, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[8]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[8]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true }) })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N78287: { const array_N78287_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N78287_array, null); break :array_N78287 array_N78287_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), 128, 128 });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>LayerInfo });
        const rectangleArrayOfArrays: [][]?*Rectangle = array_N78606: { const array_N78606_array = Inheritance.allocateArray([]?*Rectangle, @intCast(1)) catch unreachable; for (array_N78606_array) |*array_N78606_row| { array_N78606_row.* = Inheritance.allocateArray(?*Rectangle, @intCast(360)) catch unreachable; @memset(array_N78606_row.*, null); } break :array_N78606 array_N78606_array; };
        const hackScale: f32 = self.scale;
        const Right1CollisionMask: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ @as(i32, @intFromFloat((0.0 * hackScale))), @as(i32, @intFromFloat((0.0 * hackScale))) }), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((512 - 0)))) * hackScale))), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((512 - 0)))) * hackScale))) });
        {
            var index2: i32 = 0;
            while (index2 &lt; 1) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index &lt; 360) : (index += 1) {
                rectangleArrayOfArrays[@intCast(index2)][@intCast(index)] = Inheritance.upcast(@TypeOf(rectangleArrayOfArrays[@intCast(index2)][@intCast(index)]), Right1CollisionMask);
                }
            }
            }
        }
        _ = Inheritance.call(self, "addRectangleArrayOfArrays", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, rectangleArrayOfArrays });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(LazyImageRotationAnimationFactory, "create3", .{ 1, 8, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[9]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[9]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true }) })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N79668: { const array_N79668_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N79668_array, null); break :array_N79668 array_N79668_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), 128, 128 });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo });
        const rectangleArrayOfArrays: [][]?*Rectangle = array_N79987: { const array_N79987_array = Inheritance.allocateArray([]?*Rectangle, @intCast(1)) catch unreachable; for (array_N79987_array) |*array_N79987_row| { array_N79987_row.* = Inheritance.allocateArray(?*Rectangle, @intCast(360)) catch unreachable; @memset(array_N79987_row.*, null); } break :array_N79987 array_N79987_array; };
        const autoScale: f32 = 1.0;
        const newX: f32 = Inheritance.divide((Inheritance.arithmetic(.subtract, Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo.?, "getWidth", .{  })) * 1.44, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo.?, "getWidth", .{  }))), 2);
        const newY: f32 = Inheritance.divide((Inheritance.arithmetic(.subtract, Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo.?, "getHeight", .{  })) * 1.44, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo.?, "getHeight", .{  }))), 2);
        const FireRotationCollisionMask: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ @as(i32, @intFromFloat((newX * 3.0 * autoScale))), @as(i32, @intFromFloat((newY * 3.0 * autoScale))) }), Inheritance.number(i32, (Inheritance.number(f32, Inheritance.arithmetic(.multiply, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo.?, "getWidth", .{  }), 3)) * autoScale)), Inheritance.number(i32, (Inheritance.number(f32, Inheritance.arithmetic(.multiply, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo.?, "getHeight", .{  }), 3)) * autoScale)) });
        {
            var index2: i32 = 0;
            while (index2 &lt; 1) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index &lt; 360) : (index += 1) {
                rectangleArrayOfArrays[@intCast(index2)][@intCast(index)] = Inheritance.upcast(@TypeOf(rectangleArrayOfArrays[@intCast(index2)][@intCast(index)]), FireRotationCollisionMask);
                }
            }
            }
        }
        _ = Inheritance.call(self, "addRectangleArrayOfArrays", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, rectangleArrayOfArrays });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>TextObjectAnimations(self: *Self, imageCache: ?*ImageCache) void {
        _ = imageCache;
        const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>TextAnimationSize: i32 = (@divTrunc(20 * 3, 2));
        const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(CustomTextAnimationFactory, "create3", .{ String.literal("SCORE:"), </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance() })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N81005: { const array_N81005_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N81005_array, null); break :array_N81005 array_N81005_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>TextAnimationSize });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>LayerInfo });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>TextObjectAnimations(self: *Self, imageCache: ?*ImageCache) void {
        _ = imageCache;
        const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>TextAnimationSize: i32 = (@divTrunc(20 * 3, 2));
        const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(CustomTextAnimationFactory, "create3", .{ String.literal("00000"), </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance() })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N81579: { const array_N81579_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N81579_array, null); break :array_N81579 array_N81579_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>TextAnimationSize });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>LayerInfo });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[12]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(LazyImageRotationAnimationFactory, "create3", .{ 1, 11, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[12]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[12]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true }) })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N82410: { const array_N82410_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N82410_array, null); break :array_N82410 array_N82410_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[12]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[12]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[12]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>LayerInfo });
        const rectangleArrayOfArrays: [][]?*Rectangle = array_N82768: { const array_N82768_array = Inheritance.allocateArray([]?*Rectangle, @intCast(1)) catch unreachable; for (array_N82768_array) |*array_N82768_row| { array_N82768_row.* = Inheritance.allocateArray(?*Rectangle, @intCast(360)) catch unreachable; @memset(array_N82768_row.*, null); } break :array_N82768 array_N82768_array; };
        const hackScale: f32 = self.scale;
        const UFO1CollisionMask: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ @as(i32, @intFromFloat((0.0 * hackScale))), @as(i32, @intFromFloat((0.0 * hackScale))) }), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((64 - 0)))) * hackScale))), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((64 - 0)))) * hackScale))) });
        {
            var index2: i32 = 0;
            while (index2 &lt; 1) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index &lt; 360) : (index += 1) {
                rectangleArrayOfArrays[@intCast(index2)][@intCast(index)] = Inheritance.upcast(@TypeOf(rectangleArrayOfArrays[@intCast(index2)][@intCast(index)]), UFO1CollisionMask);
                }
            }
            }
        }
        _ = Inheritance.call(self, "addRectangleArrayOfArrays", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[12]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, rectangleArrayOfArrays });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(LazyImageRotationAnimationFactory, "create3", .{ 1, 12, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[13]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[13]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true }) })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N83830: { const array_N83830_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N83830_array, null); break :array_N83830 array_N83830_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>LayerInfo });
        const rectangleArrayOfArrays: [][]?*Rectangle = array_N84188: { const array_N84188_array = Inheritance.allocateArray([]?*Rectangle, @intCast(1)) catch unreachable; for (array_N84188_array) |*array_N84188_row| { array_N84188_row.* = Inheritance.allocateArray(?*Rectangle, @intCast(360)) catch unreachable; @memset(array_N84188_row.*, null); } break :array_N84188 array_N84188_array; };
        const hackScale: f32 = self.scale;
        const Bomb1CollisionMask: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ @as(i32, @intFromFloat((0.0 * hackScale))), @as(i32, @intFromFloat((0.0 * hackScale))) }), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((16 - 0)))) * hackScale))), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((16 - 0)))) * hackScale))) });
        {
            var index2: i32 = 0;
            while (index2 &lt; 1) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index &lt; 360) : (index += 1) {
                rectangleArrayOfArrays[@intCast(index2)][@intCast(index)] = Inheritance.upcast(@TypeOf(rectangleArrayOfArrays[@intCast(index2)][@intCast(index)]), Bomb1CollisionMask);
                }
            }
            }
        }
        _ = Inheritance.call(self, "addRectangleArrayOfArrays", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, rectangleArrayOfArrays });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>TextObjectAnimations(self: *Self, imageCache: ?*ImageCache) void {
        _ = imageCache;
        const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>TextAnimationSize: i32 = (@divTrunc(20 * 3, 2));
        const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(CustomTextAnimationFactory, "create3", .{ String.literal("24"), </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance() })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N84993: { const array_N84993_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N84993_array, null); break :array_N84993 array_N84993_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>TextAnimationSize });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>LayerInfo });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>TextObjectAnimations(self: *Self, imageCache: ?*ImageCache) void {
        _ = imageCache;
        const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>TextAnimationSize: i32 = (@divTrunc(20 * 3, 2));
        const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(CustomTextAnimationFactory, "create3", .{ String.literal("Text"), </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance() })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N85567: { const array_N85567_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N85567_array, null); break :array_N85567 array_N85567_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>TextAnimationSize });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>LayerInfo });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(LazyImageRotationAnimationFactory, "create3", .{ 1, 15, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[16]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[16]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true }) })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N86398: { const array_N86398_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N86398_array, null); break :array_N86398 array_N86398_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }) });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>LayerInfo });
        const rectangleArrayOfArrays: [][]?*Rectangle = array_N86756: { const array_N86756_array = Inheritance.allocateArray([]?*Rectangle, @intCast(1)) catch unreachable; for (array_N86756_array) |*array_N86756_row| { array_N86756_row.* = Inheritance.allocateArray(?*Rectangle, @intCast(360)) catch unreachable; @memset(array_N86756_row.*, null); } break :array_N86756 array_N86756_array; };
        const hackScale: f32 = self.scale;
        const Base1CollisionMask: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ @as(i32, @intFromFloat((0.0 * hackScale))), @as(i32, @intFromFloat((0.0 * hackScale))) }), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((5 - 0)))) * hackScale))), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((8 - 0)))) * hackScale))) });
        {
            var index2: i32 = 0;
            while (index2 &lt; 1) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index &lt; 360) : (index += 1) {
                rectangleArrayOfArrays[@intCast(index2)][@intCast(index)] = Inheritance.upcast(@TypeOf(rectangleArrayOfArrays[@intCast(index2)][@intCast(index)]), Base1CollisionMask);
                }
            }
            }
        }
        _ = Inheritance.call(self, "addRectangleArrayOfArrays", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, rectangleArrayOfArrays });
    }
    

    pub fn isLoadingLevel(self: *Self, level: i32) bool {
        if (level == Inheritance.call(Inheritance.fieldPointer(ResourceLoadingLevelFactory.getInstance().?, "LOAD_GAME").*.?, "getLevel", .{  })) {
            return true;
        } else {
            return Inheritance.callSuper(&amp;self.base, "isLoadingLevel", .{ level });
        }
    }
    

    pub fn isFeature(self: *Self) bool {
        _ = &amp;self;
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(GraphicsFeatureFactory.getInstance().?, "IMAGE_GRAPHICS").* }) and Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(GraphicsFeatureFactory.getInstance().?, "IMAGE_TO_ARRAY_GRAPHICS").* }) and !Inheritance.call(features.?, "isDefault", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL").* })) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn addRectangles(self: *Self) void {
        _ = &amp;self;
    }

    // Java anonymous class body: new LazyImageRotationAnimationFactory() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1";
        base: LazyImageRotationAnimationFactory = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self, a1: anytype, a2: anytype, a3: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create3", .{ a1, a2, a3 });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn setInitialScale(jself: *Self1, scaleProperties: ?*ScaleProperties) void {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                const scaleProperties1: ?*ScaleProperties = ScaleProperties.create();
                Inheritance.fieldPointer(scaleProperties1.?, "shouldScale").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties1.?, "shouldScale").*), Inheritance.fieldPointer(scaleProperties.?, "shouldScale").*);
                Inheritance.fieldPointer(scaleProperties1.?, "scaleX").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties1.?, "scaleX").*), Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(scaleProperties.?, "scaleX").*, 116), 100));
                Inheritance.fieldPointer(scaleProperties1.?, "scaleY").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties1.?, "scaleY").*), Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(scaleProperties.?, "scaleY").*, 116), 100));
                Inheritance.fieldPointer(scaleProperties1.?, "scaleWidth").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties1.?, "scaleWidth").*), Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(scaleProperties.?, "scaleWidth").*, 116), 100));
                Inheritance.fieldPointer(scaleProperties1.?, "scaleHeight").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties1.?, "scaleHeight").*), Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(scaleProperties.?, "scaleHeight").*, 116), 100));
                _ = Inheritance.callSuper(&amp;self.base, "setInitialScale", .{ scaleProperties1 });
            }
    };
};

</xsl:text>
</xsl:if>
<xsl:if test="number($GD_CURRENT_INDEX)=1">
<xsl:text>//instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
// Generated Code Do Not Modify
// package org.allbinary.animation.image

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
const AnimationBehaviorFactory = @import("org/allbinary/animation/AnimationBehaviorFactory.zig").AnimationBehaviorFactory;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const AnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.zig").AnimationInterfaceFactoryInterfaceComposite;
const BaseAnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.zig").BaseAnimationInterfaceFactoryInterfaceComposite;
const IndexedAnimationBehaviorFactory = @import("org/allbinary/animation/IndexedAnimationBehaviorFactory.zig").IndexedAnimationBehaviorFactory;
const NullRotationAnimationFactory = @import("org/allbinary/animation/NullRotationAnimationFactory.zig").NullRotationAnimationFactory;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const SliderAnimationInterfaceFactory = @import("org/allbinary/animation/compound/SliderAnimationInterfaceFactory.zig").SliderAnimationInterfaceFactory;
const SimultaneousCompoundIndexedAnimationInterfaceFactory = @import("org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimationInterfaceFactory.zig").SimultaneousCompoundIndexedAnimationInterfaceFactory;
const BaseResourceAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.zig").BaseResourceAnimationInterfaceFactoryInterfaceFactory;
const LazyImageRotationAnimationFactory = @import("org/allbinary/animation/image/LazyImageRotationAnimationFactory.zig").LazyImageRotationAnimationFactory;
const AllBinaryJ2SEImageRotationAnimationFactory = @import("org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.zig").AllBinaryJ2SEImageRotationAnimationFactory;
const OneRowSpriteIndexedAnimationFactory = @import("org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.zig").OneRowSpriteIndexedAnimationFactory;
const CustomTextAnimationFactory = @import("org/allbinary/animation/text/CustomTextAnimationFactory.zig").CustomTextAnimationFactory;
const CustomTextBoxIndexedAnimationFactory = @import("org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.zig").CustomTextBoxIndexedAnimationFactory;
const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.zig").GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil;
const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.zig").GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources;
const ResourceLoadingLevelFactory = @import("org/allbinary/game/resource/ResourceLoadingLevelFactory.zig").ResourceLoadingLevelFactory;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GraphicsFeatureFactory = @import("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.zig").GraphicsFeatureFactory;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const PrimitiveIntUtil = @import("org/allbinary/logic/math/PrimitiveIntUtil.zig").PrimitiveIntUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogFactory = @import("org/allbinary/logic/communication/log/LogFactory.zig").LogFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/image/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.zig").GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    base: BaseResourceAnimationInterfaceFactoryInterfaceFactory = undefined,
    stringUtil: ?*StringUtil = null,
    pointFactory: ?*PointFactory = null,
    specialAnimationResources: ?*GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources = null,
    scale: f32 = 0.0,
    halfScale: f32 = 0.0,
    scaleTouchButtons: f32 = 0.0,
    animationScale: i32 = 0,
    NaN: i32 = 0,
    angleIncrement: i16 = 0,
    sequenceArray: []i32 = &amp;.{},

    fn initFields(this: *Self) void {
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.specialAnimationResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources, GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance());
        this.scale = Inheritance.number(f32, GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().?.scale);
        this.halfScale = (this.scale) / 2.0;
        this.scaleTouchButtons = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 });
        this.animationScale = 1;
        this.NaN = 0;
        this.angleIncrement = 1;
        this.sequenceArray = (allocator.dupe(i32, &amp;[_]i32{ -1 }) catch unreachable);
    }
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create4", .{ String.literal("Game Image Animations"), Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }), Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }), Inheritance.call(StdUtil.getInstance().?, "createHashtable", .{  }) });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self, level: i32) void {
        _ = Inheritance.call(self, "init", .{ ImageCacheFactory.getInstance(), level });
    }
    

    // throws Exception
    pub fn init2(self: *Self, imageCache: ?*ImageCache, level: i32) void {
        if (Inheritance.call(self, "isInitialized", .{  })) {
            return;
        }
        { // try
            const gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance()); _ = gameTickDisplayInfoSingleton;
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>SpriteAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>TextObjectAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>TextObjectAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>TextObjectAnimations", .{ imageCache });
            _ = Inheritance.call(self, "add</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>TextObjectAnimations", .{ imageCache });
            _ = Inheritance.call(Inheritance.callStatic(GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "create3", .{ Inheritance.call(self, "getHashtable", .{  }), Inheritance.call(self, "getRectangleHashtable", .{  }), Inheritance.call(self, "getRectangleArrayOfArraysHashtable", .{  }) }), "init", .{ -1 });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        _ = Inheritance.callSuper(&amp;self.base, "init", .{ level });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>SpriteAnimations(self: *Self, imageCache: ?*ImageCache) void {
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray: []?*Image = Inheritance.cast([]?*Image, Inheritance.call(Inheritance.call(imageCache.?, "getHashtableP", .{  }).?, "get", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME").* }));
        if (Object.isNull(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray)) {
            { std.debug.print("java.lang.Exception: {s}\n", .{String.text(String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))}); return; }
        } else {
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray found"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "INIT").* });
        }
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.upcast(?*LazyImageRotationAnimationFactory, Anonymous1.create(self, 2, 0, Inheritance.callStatic(AllBinaryJ2SEImageRotationAnimationFactory, "create6", .{ </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)], Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getWidth", .{  }), Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ImageArray[@intCast(0)].?, "getHeight", .{  }), self.angleIncrement, Inheritance.callStatic(IndexedAnimationBehaviorFactory, "create2", .{ </xsl:text><xsl:value-of select="1 - 2 * number($scene/objects[1]/animations[1]/directions[1]/looping='true')"/><xsl:text>, </xsl:text><xsl:value-of select="round(1000 * $scene/objects[1]/animations[1]/directions[1]/timeBetweenFrames)"/><xsl:text> }), true })))) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N68845: { const array_N68845_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N68845_array, null); break :array_N68845 array_N68845_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), 1077, 557 });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo });
        const rectangleArrayOfArrays: [][]?*Rectangle = array_N69164: { const array_N69164_array = Inheritance.allocateArray([]?*Rectangle, @intCast(1)) catch unreachable; for (array_N69164_array) |*array_N69164_row| { array_N69164_row.* = Inheritance.allocateArray(?*Rectangle, @intCast(360)) catch unreachable; @memset(array_N69164_row.*, null); } break :array_N69164 array_N69164_array; };
        const hackScale: f32 = self.scale;
        const Background1CollisionMask: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ @as(i32, @intFromFloat((0.0 * hackScale))), @as(i32, @intFromFloat((0.0 * hackScale))) }), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((2250 - 0)))) * hackScale))), @as(i32, @intFromFloat((Inheritance.number(f32, @as(f32, @floatFromInt((1500 - 0)))) * hackScale))) });
        {
            var index2: i32 = 0;
            while (index2 &lt; 1) : (index2 += 1) {
            {
                var index: i32 = 0;
                while (index &lt; 360) : (index += 1) {
                rectangleArrayOfArrays[@intCast(index2)][@intCast(index)] = Inheritance.upcast(@TypeOf(rectangleArrayOfArrays[@intCast(index2)][@intCast(index)]), Background1CollisionMask);
                }
            }
            }
        }
        _ = Inheritance.call(self, "addRectangleArrayOfArrays", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, rectangleArrayOfArrays });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>TextObjectAnimations(self: *Self, imageCache: ?*ImageCache) void {
        _ = imageCache;
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>TextAnimationSize: i32 = (@divTrunc(34 * 3, 2));
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(CustomTextAnimationFactory, "create3", .{ String.literal("Mini Space Invaders"), </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance() })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N69969: { const array_N69969_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N69969_array, null); break :array_N69969 array_N69969_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>TextAnimationSize });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>TextObjectAnimations(self: *Self, imageCache: ?*ImageCache) void {
        _ = imageCache;
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>TextAnimationSize: i32 = (@divTrunc(20 * 3, 2));
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(CustomTextAnimationFactory, "create3", .{ String.literal("Desktop - Left, Right to move base, Ctrl or Space to Fire. "), </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance() })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N70543: { const array_N70543_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N70543_array, null); break :array_N70543 array_N70543_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>TextAnimationSize });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>TextObjectAnimations(self: *Self, imageCache: ?*ImageCache) void {
        _ = imageCache;
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>TextAnimationSize: i32 = (@divTrunc(28 * 3, 2));
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(CustomTextAnimationFactory, "create3", .{ String.literal("Touch or press any key to start."), </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance() })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N71117: { const array_N71117_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N71117_array, null); break :array_N71117 array_N71117_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>TextAnimationSize });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo });
    }
    

    // throws Exception
    pub fn add</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>TextObjectAnimations(self: *Self, imageCache: ?*ImageCache) void {
        _ = imageCache;
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>TextAnimationSize: i32 = (@divTrunc(20 * 3, 2));
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = (allocator.dupe(?*AnimationInterfaceFactoryInterface, &amp;[_]?*AnimationInterfaceFactoryInterface{ Inheritance.upcast(?*AnimationInterfaceFactoryInterface, Inheritance.callStatic(CustomTextAnimationFactory, "create3", .{ String.literal("Mobile - Use touch controls"), </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance() })) }) catch unreachable);
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = array_N71691: { const array_N71691_array = Inheritance.allocateArray(?*BasicAnimationInterfaceFactoryInterface, @intCast(0)) catch unreachable; @memset(array_N71691_array, null); break :array_N71691 array_N71691_array; };
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME").*, Inheritance.callStatic(AnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }) });
        _ = Inheritance.call(self, "add", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").*, Inheritance.callStatic(BaseAnimationInterfaceFactoryInterfaceComposite, "create1", .{ </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }) });
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.call(self.pointFactory.?, "createXY", .{ 0, 0 }), </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>TextAnimationSize * (12 - 1), </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>TextAnimationSize });
        _ = Inheritance.call(self, "addRectangle", .{ Inheritance.fieldPointer(self.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME").*, </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo });
    }
    

    pub fn isLoadingLevel(self: *Self, level: i32) bool {
        if (level == Inheritance.call(Inheritance.fieldPointer(ResourceLoadingLevelFactory.getInstance().?, "LOAD_GAME").*.?, "getLevel", .{  })) {
            return true;
        } else {
            return Inheritance.callSuper(&amp;self.base, "isLoadingLevel", .{ level });
        }
    }
    

    pub fn isFeature(self: *Self) bool {
        _ = &amp;self;
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(GraphicsFeatureFactory.getInstance().?, "IMAGE_GRAPHICS").* }) and Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(GraphicsFeatureFactory.getInstance().?, "IMAGE_TO_ARRAY_GRAPHICS").* }) and !Inheritance.call(features.?, "isDefault", .{ Inheritance.fieldPointer(OpenGLFeatureFactory.getInstance().?, "OPENGL").* })) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn addRectangles(self: *Self) void {
        _ = &amp;self;
    }

    // Java anonymous class body: new LazyImageRotationAnimationFactory() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1";
        base: LazyImageRotationAnimationFactory = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self, a1: anytype, a2: anytype, a3: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create3", .{ a1, a2, a3 });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn setInitialScale(jself: *Self1, scaleProperties: ?*ScaleProperties) void {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                const scaleProperties1: ?*ScaleProperties = ScaleProperties.create();
                Inheritance.fieldPointer(scaleProperties1.?, "shouldScale").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties1.?, "shouldScale").*), Inheritance.fieldPointer(scaleProperties.?, "shouldScale").*);
                Inheritance.fieldPointer(scaleProperties1.?, "scaleX").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties1.?, "scaleX").*), Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(scaleProperties.?, "scaleX").*, 116), 100));
                Inheritance.fieldPointer(scaleProperties1.?, "scaleY").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties1.?, "scaleY").*), Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(scaleProperties.?, "scaleY").*, 116), 100));
                Inheritance.fieldPointer(scaleProperties1.?, "scaleWidth").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties1.?, "scaleWidth").*), Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(scaleProperties.?, "scaleWidth").*, 116), 100));
                Inheritance.fieldPointer(scaleProperties1.?, "scaleHeight").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(scaleProperties1.?, "scaleHeight").*), Inheritance.divide(Inheritance.arithmetic(.multiply, Inheritance.fieldPointer(scaleProperties.?, "scaleHeight").*, 116), 100));
                _ = Inheritance.callSuper(&amp;self.base, "setInitialScale", .{ scaleProperties1 });
            }
    };
};

</xsl:text>
</xsl:if>
</xsl:template>
</xsl:stylesheet>
