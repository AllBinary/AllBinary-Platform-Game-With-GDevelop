<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/game">
<xsl:text>//instancesAsString=,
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
const GDGlobalSpecialAnimationResources = @import("org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.zig").GDGlobalSpecialAnimationResources;
const ResourceLoadingLevelFactory = @import("org/allbinary/game/resource/ResourceLoadingLevelFactory.zig").ResourceLoadingLevelFactory;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const GraphicsFeatureFactory = @import("org/allbinary/game/configuration/feature/GraphicsFeatureFactory.zig").GraphicsFeatureFactory;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const ImageCache = @import("org/allbinary/image/ImageCache.zig").ImageCache;
const ImageCacheFactory = @import("org/allbinary/image/ImageCacheFactory.zig").ImageCacheFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const PrimitiveIntUtil = @import("org/allbinary/logic/math/PrimitiveIntUtil.zig").PrimitiveIntUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const LogFactory = @import("org/allbinary/logic/communication/log/LogFactory.zig").LogFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ABHashtable = @import("org/allbinary/util/ABHashtable.zig").ABHashtable;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    base: BaseResourceAnimationInterfaceFactoryInterfaceFactory = undefined,
    pointFactory: ?*PointFactory = null,
    specialAnimationResources: ?*GDGlobalSpecialAnimationResources = null,
    scale: f32 = 0.0,
    NaN: i32 = 0,
    angleIncrement: i16 = 0,
    sequenceArray: []i32 = &amp;.{},

    fn initFields(this: *Self) void {
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.specialAnimationResources = Inheritance.upcast(?*GDGlobalSpecialAnimationResources, GDGlobalSpecialAnimationResources.getInstance());
        this.scale = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 });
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
        _ = imageCache;
        if (Inheritance.call(self, "isInitialized", .{  })) {
            return;
        }
        { // try
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        _ = Inheritance.callSuper(&amp;self.base, "init", .{ level });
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
};

</xsl:text>
</xsl:template>
</xsl:stylesheet>
