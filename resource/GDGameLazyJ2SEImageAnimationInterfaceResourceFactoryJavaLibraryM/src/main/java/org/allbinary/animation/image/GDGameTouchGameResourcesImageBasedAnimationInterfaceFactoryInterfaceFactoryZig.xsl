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
const AnimationBehaviorFactory = @import("org/allbinary/animation/AnimationBehaviorFactory.zig").AnimationBehaviorFactory;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const AnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.zig").AnimationInterfaceFactoryInterfaceComposite;
const BaseAnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.zig").BaseAnimationInterfaceFactoryInterfaceComposite;
const IndexedAnimationBehaviorFactory = @import("org/allbinary/animation/IndexedAnimationBehaviorFactory.zig").IndexedAnimationBehaviorFactory;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const LazyImageRotationAnimationFactory = @import("org/allbinary/animation/image/LazyImageRotationAnimationFactory.zig").LazyImageRotationAnimationFactory;
const OneRowSpriteIndexedAnimationFactory = @import("org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.zig").OneRowSpriteIndexedAnimationFactory;
const SimultaneousCompoundIndexedAnimationInterfaceFactory = @import("org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimationInterfaceFactory.zig").SimultaneousCompoundIndexedAnimationInterfaceFactory;
const BaseResourceAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.zig").BaseResourceAnimationInterfaceFactoryInterfaceFactory;
const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.zig").GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil;
const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.zig").GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GraphicsFeatureFactory = @import("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.zig").GraphicsFeatureFactory;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const OpenGLImageCacheFactory = @import("org/allbinary/image/opengles/OpenGLImageCacheFactory.zig").OpenGLImageCacheFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const PrimitiveIntUtil = @import("org/allbinary/logic/math/PrimitiveIntUtil.zig").PrimitiveIntUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogFactory = @import("org/allbinary/logic/communication/log/LogFactory.zig").LogFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    base: BaseResourceAnimationInterfaceFactoryInterfaceFactory = undefined,
    pointFactory: ?*PointFactory = null,
    specialAnimationResources: ?*GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources = null,
    scale: f32 = 0.0,
    halfScale: f32 = 0.0,
    scaleTouchButtons: f32 = 0.0,
    animationScale: i32 = 0,

    fn initFields(this: *Self) void {
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.specialAnimationResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources, GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance());
        this.scale = Inheritance.number(f32, GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().?.scale);
        this.halfScale = (this.scale) / 2.0;
        this.scaleTouchButtons = 1.0;
        this.animationScale = 1;
    }
    

    pub fn create3(hashtable: ?*ABHashtable, rectangleHashtable: ?*ABHashtable, rectangleArrayHashtable: ?*ABHashtable) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(hashtable, rectangleHashtable, rectangleArrayHashtable);
        return this;
    }

    pub fn jinit3(this: *Self, hashtable: ?*ABHashtable, rectangleHashtable: ?*ABHashtable, rectangleArrayHashtable: ?*ABHashtable) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create4", .{ String.literal("Game Image Animations"), hashtable, rectangleHashtable, rectangleArrayHashtable });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self, level: i32) void {
        _ = Inheritance.call(self, "init", .{ ImageCacheFactory.getInstance(), level });
    }
    

    // throws Exception
    pub fn init2(self: *Self, imageCache: ?*ImageCache, level: i32) void {
        _ = imageCache;
        if (Inheritance.call(self, "isInitialized", .{  })) {
            return;
        }
        { // try
            const NaN: i32 = 0; _ = NaN;
            const angleIncrement: i16 = 1; _ = angleIncrement;
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        _ = Inheritance.callSuper(&amp;self.base, "init", .{ level });
    }
    

    pub fn isLoadingLevel(self: *Self, level: i32) bool {
        _ = &amp;self;
        if (level == 1) {
            return true;
        }
        return false;
    }
    

    pub fn isFeature(self: *Self) bool {
        _ = &amp;self;
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        const graphicsFeatureFactory: ?*GraphicsFeatureFactory = Inheritance.upcast(?*GraphicsFeatureFactory, GraphicsFeatureFactory.getInstance());
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, OpenGLFeatureFactory.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(graphicsFeatureFactory.?, "IMAGE_GRAPHICS").* }) and Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(graphicsFeatureFactory.?, "IMAGE_TO_ARRAY_GRAPHICS").* }) and Inheritance.call(features.?, "isDefault", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL").* }) and (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_2D_AND_3D").* }) or Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_3D").* }))) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn addRectangles(self: *Self) void {
        _ = &amp;self;
    }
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
const AnimationBehaviorFactory = @import("org/allbinary/animation/AnimationBehaviorFactory.zig").AnimationBehaviorFactory;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const AnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.zig").AnimationInterfaceFactoryInterfaceComposite;
const BaseAnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.zig").BaseAnimationInterfaceFactoryInterfaceComposite;
const IndexedAnimationBehaviorFactory = @import("org/allbinary/animation/IndexedAnimationBehaviorFactory.zig").IndexedAnimationBehaviorFactory;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const LazyImageRotationAnimationFactory = @import("org/allbinary/animation/image/LazyImageRotationAnimationFactory.zig").LazyImageRotationAnimationFactory;
const OneRowSpriteIndexedAnimationFactory = @import("org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.zig").OneRowSpriteIndexedAnimationFactory;
const SimultaneousCompoundIndexedAnimationInterfaceFactory = @import("org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimationInterfaceFactory.zig").SimultaneousCompoundIndexedAnimationInterfaceFactory;
const BaseResourceAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.zig").BaseResourceAnimationInterfaceFactoryInterfaceFactory;
const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.zig").GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil;
const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.zig").GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GraphicsFeatureFactory = @import("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.zig").GraphicsFeatureFactory;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const OpenGLImageCacheFactory = @import("org/allbinary/image/opengles/OpenGLImageCacheFactory.zig").OpenGLImageCacheFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const PrimitiveIntUtil = @import("org/allbinary/logic/math/PrimitiveIntUtil.zig").PrimitiveIntUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogFactory = @import("org/allbinary/logic/communication/log/LogFactory.zig").LogFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    base: BaseResourceAnimationInterfaceFactoryInterfaceFactory = undefined,
    pointFactory: ?*PointFactory = null,
    specialAnimationResources: ?*GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources = null,
    scale: f32 = 0.0,
    halfScale: f32 = 0.0,
    scaleTouchButtons: f32 = 0.0,
    animationScale: i32 = 0,

    fn initFields(this: *Self) void {
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.specialAnimationResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources, GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance());
        this.scale = Inheritance.number(f32, GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().?.scale);
        this.halfScale = (this.scale) / 2.0;
        this.scaleTouchButtons = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 });
        this.animationScale = 1;
    }
    

    pub fn create3(hashtable: ?*ABHashtable, rectangleHashtable: ?*ABHashtable, rectangleArrayHashtable: ?*ABHashtable) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(hashtable, rectangleHashtable, rectangleArrayHashtable);
        return this;
    }

    pub fn jinit3(this: *Self, hashtable: ?*ABHashtable, rectangleHashtable: ?*ABHashtable, rectangleArrayHashtable: ?*ABHashtable) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create4", .{ String.literal("Game Image Animations"), hashtable, rectangleHashtable, rectangleArrayHashtable });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn init(self: *Self, level: i32) void {
        _ = Inheritance.call(self, "init", .{ ImageCacheFactory.getInstance(), level });
    }
    

    // throws Exception
    pub fn init2(self: *Self, imageCache: ?*ImageCache, level: i32) void {
        _ = imageCache;
        if (Inheritance.call(self, "isInitialized", .{  })) {
            return;
        }
        { // try
            const NaN: i32 = 0; _ = NaN;
            const angleIncrement: i16 = 1; _ = angleIncrement;
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        _ = Inheritance.callSuper(&amp;self.base, "init", .{ level });
    }
    

    pub fn isLoadingLevel(self: *Self, level: i32) bool {
        _ = &amp;self;
        if (level == 1) {
            return true;
        }
        return false;
    }
    

    pub fn isFeature(self: *Self) bool {
        _ = &amp;self;
        const features: ?*Features = Inheritance.upcast(?*Features, Features.getInstance());
        const graphicsFeatureFactory: ?*GraphicsFeatureFactory = Inheritance.upcast(?*GraphicsFeatureFactory, GraphicsFeatureFactory.getInstance());
        const openGLFeatureFactory: ?*OpenGLFeatureFactory = Inheritance.upcast(?*OpenGLFeatureFactory, OpenGLFeatureFactory.getInstance());
        if (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(graphicsFeatureFactory.?, "IMAGE_GRAPHICS").* }) and Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(graphicsFeatureFactory.?, "IMAGE_TO_ARRAY_GRAPHICS").* }) and Inheritance.call(features.?, "isDefault", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL").* }) and (Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_2D_AND_3D").* }) or Inheritance.call(features.?, "isFeature", .{ Inheritance.fieldPointer(openGLFeatureFactory.?, "OPENGL_3D").* }))) {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn addRectangles(self: *Self) void {
        _ = &amp;self;
    }
};

</xsl:text>
</xsl:if>
</xsl:template>
</xsl:stylesheet>
