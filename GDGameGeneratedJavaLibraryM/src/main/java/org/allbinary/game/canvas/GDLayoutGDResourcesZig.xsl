<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:variable name="count" select="count(//objectsGroups | //objects)"/>
<xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>
<xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
<xsl:template match="/game">
<xsl:choose>
<xsl:when test="$index=0">
<xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const AnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.zig").AnimationInterfaceFactoryInterfaceComposite;
const </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.zig").</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const RotationAnimationFactory = @import("org/allbinary/animation/RotationAnimationFactory.zig").RotationAnimationFactory;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/image/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const SliderAnimationInterfaceFactory = @import("org/allbinary/animation/compound/SliderAnimationInterfaceFactory.zig").SliderAnimationInterfaceFactory;
const NullAnimationFactory = @import("org/allbinary/animation/NullAnimationFactory.zig").NullAnimationFactory;
const NullRotationAnimationFactory = @import("org/allbinary/animation/NullRotationAnimationFactory.zig").NullRotationAnimationFactory;
const CustomTextAnimationFactory = @import("org/allbinary/animation/text/CustomTextAnimationFactory.zig").CustomTextAnimationFactory;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDCustomGameLayerFactory = @import("org/allbinary/game/layer/GDCustomGameLayerFactory.zig").GDCustomGameLayerFactory;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDSingleAnimationBehaviorFactory = @import("org/allbinary/game/layer/GDSingleAnimationBehaviorFactory.zig").GDSingleAnimationBehaviorFactory;
const GDIndividualAnimationBehaviorFactory = @import("org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory.zig").GDIndividualAnimationBehaviorFactory;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDAnimationBehaviorBaseFactory = @import("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.zig").GDAnimationBehaviorBaseFactory;
const GDPrimitiveDrawing = @import("org/allbinary/game/layer/GDPrimitiveDrawing.zig").GDPrimitiveDrawing;
const GDRectOnlyPrimitiveDrawing = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.zig").GDRectOnlyPrimitiveDrawing;
const GDPrimitiveDrawingLinesOnly = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.zig").GDPrimitiveDrawingLinesOnly;
const GDPrimitiveDrawingLinesOnlyAnimationFactory = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory.zig").GDPrimitiveDrawingLinesOnlyAnimationFactory;
const GDPrimitiveDrawingAnimationFactory = @import("org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory.zig").GDPrimitiveDrawingAnimationFactory;
const GDRectOnlyPrimitiveDrawingAnimationFactory = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory.zig").GDRectOnlyPrimitiveDrawingAnimationFactory;
const GDSoftJoystickAnimationBehaviorBaseFactory = @import("org/allbinary/game/layer/GDSoftJoystickAnimationBehaviorBaseFactory.zig").GDSoftJoystickAnimationBehaviorBaseFactory;
const GDSliderAnimationBehaviorFactory = @import("org/allbinary/game/layer/form/GDSliderAnimationBehaviorFactory.zig").GDSliderAnimationBehaviorFactory;
const GDTextInputAnimationBehaviorFactory = @import("org/allbinary/game/layer/form/GDTextInputAnimationBehaviorFactory.zig").GDTextInputAnimationBehaviorFactory;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const GDRotationBehaviorFactory = @import("org/allbinary/game/layer/GDRotationBehaviorFactory.zig").GDRotationBehaviorFactory;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const NullGDGameLayerFactory = @import("org/allbinary/game/layer/NullGDGameLayerFactory.zig").NullGDGameLayerFactory;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = SpecialAnimation.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutGDResources name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources";
    base: SpecialAnimation = undefined,
    pointFactory: ?*PointFactory = null,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
    specialAnimationResources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = null,
    animationInterfaceFactoryInterfaceFactory: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = null,
    </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerFactoryList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &amp;jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        Inheritance.clinit(SpecialAnimation);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
        this.specialAnimationResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance());
        this.animationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.create();
        this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerFactoryList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70326: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70326 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70376: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70376 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70426: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70426 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70476: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70476 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70526: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70526 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70576: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70576 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70626: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70626 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70676: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70676 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70726: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70726 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70776: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70776 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70826: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70826 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70876: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70876 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70926: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70926 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N70976: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N70976 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N71026: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N71026 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N71076: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N71076 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
    }
    

    // throws Exception
    pub fn getInstanceOrCreate() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources {
        Self.jclinit();
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.create());
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance)));
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance)));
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
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create1", .{ AnimationBehavior.getInstance() });
        this.initFields();
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        const scale: f32 = Inheritance.call(GDConfig.getInstance().?, "getScaleThreed", .{ Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").* });
        _ = Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "init", .{ 0 });
        var colorAsInt: i32 = 0;
        var basicColor: ?*BasicColor = null;
        const size: i32 = 0; _ = size;
        const animationInterfaceFactoryInterfaceComposite1: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite1.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite1: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite1.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GroupInterface").*), Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite2: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite2.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite2: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite2.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GroupInterface").*), Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite3: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite3.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite3: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite3.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GroupInterface").*), Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite4: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite4.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite4: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite4.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite5: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite5.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite5: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite5.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite6: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite6.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite6: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite6.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite7: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite7.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite7: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite7.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite8: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite8.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite8: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite8.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite9: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite9.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite9: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite9.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite10: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite10.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite10: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite10.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        colorAsInt = Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, 255, 255, 255 });
        basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ colorAsInt }));
        const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[@intCast(0)]));
        Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").*), basicColor);
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>LayerInfo.?, "setWidth", .{ Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale))) });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>LayerInfo.?, "setHeight", .{ Inheritance.number(i32, (Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory.?, "getHeight", .{  }))) });
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerFactory), Inheritance.upcast(?*GDCustomGameLayerFactory, Anonymous1.create(this, scale, </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory, NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())));
        const animationInterfaceFactoryInterfaceComposite11: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite11.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite11: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite11.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        colorAsInt = Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, 255, 255, 255 });
        basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ colorAsInt }));
        const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[@intCast(0)]));
        Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").*), basicColor);
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>LayerInfo.?, "setWidth", .{ Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale))) });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>LayerInfo.?, "setHeight", .{ Inheritance.number(i32, (Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory.?, "getHeight", .{  }))) });
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerFactory), Inheritance.upcast(?*GDCustomGameLayerFactory, Anonymous2.create(this, scale, </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory, NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())));
        const animationInterfaceFactoryInterfaceComposite12: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite12.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite12: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite12.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite13: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite13.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite13: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite13.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite14: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite14.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite14: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite14.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        colorAsInt = Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, 255, 255, 255 });
        basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ colorAsInt }));
        const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[@intCast(0)]));
        Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").*), basicColor);
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>LayerInfo.?, "setWidth", .{ Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale))) });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>LayerInfo.?, "setHeight", .{ Inheritance.number(i32, (Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory.?, "getHeight", .{  }))) });
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerFactory), Inheritance.upcast(?*GDCustomGameLayerFactory, Anonymous3.create(this, scale, </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory, NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())));
        const animationInterfaceFactoryInterfaceComposite15: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite15.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite15: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite15.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        colorAsInt = Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, 255, 255, 255 });
        basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ colorAsInt }));
        const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[@intCast(0)]));
        Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").*), basicColor);
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>LayerInfo.?, "setWidth", .{ Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale))) });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>LayerInfo.?, "setHeight", .{ Inheritance.number(i32, (Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory.?, "getHeight", .{  }))) });
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerFactory), Inheritance.upcast(?*GDCustomGameLayerFactory, Anonymous4.create(this, scale, </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory, NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())));
        const animationInterfaceFactoryInterfaceComposite16: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite16.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite16: ?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite16.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerFactoryList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerFactory });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerFactoryList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerFactory });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerFactoryList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerFactory });
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        Inheritance.bindOverrides(this);
    }

    // Java anonymous class body: new GDCustomGameLayerFactory() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources$1";
        base: GDCustomGameLayerFactory = undefined,
        jouter: ?*Self = null,
        pointFactory: ?*PointFactory = null,
        jcapture_scale: f32 = undefined,
        jcapture_</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = undefined,

        pub fn create(jouter: ?*Self, jcapture_scale: anytype, jcapture_</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory: anytype, a1: anytype, a2: anytype, a3: anytype, a4: anytype, a5: anytype, a6: anytype, a7: anytype, a8: anytype, a9: anytype, a10: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_scale = jcapture_scale;
            this.jcapture_</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory = jcapture_</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create10", .{ a1, a2, a3, a4, a5, a6, a7, a8, a9, a10 });
            const self = jouter.?;
            _ = &amp;self;
            this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn init(jself: *Self1, gdObject: ?*GDObject, scaleX: f32, scaleY: f32) ?*Rectangle {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                const scale = jself.jcapture_scale; _ = &amp;scale;
                const </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory = jself.jcapture_</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory; _ = &amp;</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory;
                _ = scaleX;
                _ = scaleY;
                const customTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, Inheritance.fieldPointer(self, "animationInterfaceFactoryInterfaceArray").*[@intCast(0)]));
                Inheritance.fieldPointer(gdObject.?, "width").* = Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale)));
                Inheritance.fieldPointer(gdObject.?, "height").* = Inheritance.number(i32, (Inheritance.call(customTextAnimationFactory.?, "getHeight", .{  })));
                const rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(jself.pointFactory.?, "ZERO_ZERO").*, Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getWidth", .{  }))), Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getHeight", .{  }))) });
                return Inheritance.upcast(?*Rectangle, rectangle);
            }
    };

    // Java anonymous class body: new GDCustomGameLayerFactory() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources$2";
        base: GDCustomGameLayerFactory = undefined,
        jouter: ?*Self = null,
        pointFactory: ?*PointFactory = null,
        jcapture_scale: f32 = undefined,
        jcapture_</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = undefined,

        pub fn create(jouter: ?*Self, jcapture_scale: anytype, jcapture_</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory: anytype, a1: anytype, a2: anytype, a3: anytype, a4: anytype, a5: anytype, a6: anytype, a7: anytype, a8: anytype, a9: anytype, a10: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_scale = jcapture_scale;
            this.jcapture_</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory = jcapture_</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create10", .{ a1, a2, a3, a4, a5, a6, a7, a8, a9, a10 });
            const self = jouter.?;
            _ = &amp;self;
            this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn init(jself: *Self1, gdObject: ?*GDObject, scaleX: f32, scaleY: f32) ?*Rectangle {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                const scale = jself.jcapture_scale; _ = &amp;scale;
                const </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory = jself.jcapture_</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory; _ = &amp;</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory;
                _ = scaleX;
                _ = scaleY;
                const customTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, Inheritance.fieldPointer(self, "animationInterfaceFactoryInterfaceArray").*[@intCast(0)]));
                Inheritance.fieldPointer(gdObject.?, "width").* = Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale)));
                Inheritance.fieldPointer(gdObject.?, "height").* = Inheritance.number(i32, (Inheritance.call(customTextAnimationFactory.?, "getHeight", .{  })));
                const rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(jself.pointFactory.?, "ZERO_ZERO").*, Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getWidth", .{  }))), Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getHeight", .{  }))) });
                return Inheritance.upcast(?*Rectangle, rectangle);
            }
    };

    // Java anonymous class body: new GDCustomGameLayerFactory() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources$3";
        base: GDCustomGameLayerFactory = undefined,
        jouter: ?*Self = null,
        pointFactory: ?*PointFactory = null,
        jcapture_scale: f32 = undefined,
        jcapture_</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = undefined,

        pub fn create(jouter: ?*Self, jcapture_scale: anytype, jcapture_</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory: anytype, a1: anytype, a2: anytype, a3: anytype, a4: anytype, a5: anytype, a6: anytype, a7: anytype, a8: anytype, a9: anytype, a10: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_scale = jcapture_scale;
            this.jcapture_</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory = jcapture_</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create10", .{ a1, a2, a3, a4, a5, a6, a7, a8, a9, a10 });
            const self = jouter.?;
            _ = &amp;self;
            this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn init(jself: *Self1, gdObject: ?*GDObject, scaleX: f32, scaleY: f32) ?*Rectangle {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                const scale = jself.jcapture_scale; _ = &amp;scale;
                const </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory = jself.jcapture_</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory; _ = &amp;</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory;
                _ = scaleX;
                _ = scaleY;
                const customTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, Inheritance.fieldPointer(self, "animationInterfaceFactoryInterfaceArray").*[@intCast(0)]));
                Inheritance.fieldPointer(gdObject.?, "width").* = Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale)));
                Inheritance.fieldPointer(gdObject.?, "height").* = Inheritance.number(i32, (Inheritance.call(customTextAnimationFactory.?, "getHeight", .{  })));
                const rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(jself.pointFactory.?, "ZERO_ZERO").*, Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getWidth", .{  }))), Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getHeight", .{  }))) });
                return Inheritance.upcast(?*Rectangle, rectangle);
            }
    };

    // Java anonymous class body: new GDCustomGameLayerFactory() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources$4";
        base: GDCustomGameLayerFactory = undefined,
        jouter: ?*Self = null,
        pointFactory: ?*PointFactory = null,
        jcapture_scale: f32 = undefined,
        jcapture_</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = undefined,

        pub fn create(jouter: ?*Self, jcapture_scale: anytype, jcapture_</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory: anytype, a1: anytype, a2: anytype, a3: anytype, a4: anytype, a5: anytype, a6: anytype, a7: anytype, a8: anytype, a9: anytype, a10: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_scale = jcapture_scale;
            this.jcapture_</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory = jcapture_</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create10", .{ a1, a2, a3, a4, a5, a6, a7, a8, a9, a10 });
            const self = jouter.?;
            _ = &amp;self;
            this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn init(jself: *Self1, gdObject: ?*GDObject, scaleX: f32, scaleY: f32) ?*Rectangle {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                const scale = jself.jcapture_scale; _ = &amp;scale;
                const </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory = jself.jcapture_</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory; _ = &amp;</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory;
                _ = scaleX;
                _ = scaleY;
                const customTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, Inheritance.fieldPointer(self, "animationInterfaceFactoryInterfaceArray").*[@intCast(0)]));
                Inheritance.fieldPointer(gdObject.?, "width").* = Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale)));
                Inheritance.fieldPointer(gdObject.?, "height").* = Inheritance.number(i32, (Inheritance.call(customTextAnimationFactory.?, "getHeight", .{  })));
                const rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(jself.pointFactory.?, "ZERO_ZERO").*, Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getWidth", .{  }))), Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getHeight", .{  }))) });
                return Inheritance.upcast(?*Rectangle, rectangle);
            }
    };
};</xsl:text></xsl:when>
<xsl:when test="$index=1">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const AnimationInterfaceFactoryInterface = @import("org/allbinary/animation/AnimationInterfaceFactoryInterface.zig").AnimationInterfaceFactoryInterface;
const AnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.zig").AnimationInterfaceFactoryInterfaceComposite;
const BaseAnimationInterfaceFactoryInterfaceComposite = @import("org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.zig").BaseAnimationInterfaceFactoryInterfaceComposite;
const BasicAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.zig").BasicAnimationInterfaceFactoryInterface;
const ProceduralAnimationInterfaceFactoryInterface = @import("org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.zig").ProceduralAnimationInterfaceFactoryInterface;
const RotationAnimationFactory = @import("org/allbinary/animation/RotationAnimationFactory.zig").RotationAnimationFactory;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = @import("org/allbinary/animation/image/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const SliderAnimationInterfaceFactory = @import("org/allbinary/animation/compound/SliderAnimationInterfaceFactory.zig").SliderAnimationInterfaceFactory;
const NullAnimationFactory = @import("org/allbinary/animation/NullAnimationFactory.zig").NullAnimationFactory;
const NullRotationAnimationFactory = @import("org/allbinary/animation/NullRotationAnimationFactory.zig").NullRotationAnimationFactory;
const CustomTextAnimationFactory = @import("org/allbinary/animation/text/CustomTextAnimationFactory.zig").CustomTextAnimationFactory;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDCustomGameLayerFactory = @import("org/allbinary/game/layer/GDCustomGameLayerFactory.zig").GDCustomGameLayerFactory;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDSingleAnimationBehaviorFactory = @import("org/allbinary/game/layer/GDSingleAnimationBehaviorFactory.zig").GDSingleAnimationBehaviorFactory;
const GDIndividualAnimationBehaviorFactory = @import("org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory.zig").GDIndividualAnimationBehaviorFactory;
const GDAnimationBehaviorBase = @import("org/allbinary/game/layer/GDAnimationBehaviorBase.zig").GDAnimationBehaviorBase;
const GDAnimationBehaviorBaseFactory = @import("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.zig").GDAnimationBehaviorBaseFactory;
const GDPrimitiveDrawing = @import("org/allbinary/game/layer/GDPrimitiveDrawing.zig").GDPrimitiveDrawing;
const GDRectOnlyPrimitiveDrawing = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.zig").GDRectOnlyPrimitiveDrawing;
const GDPrimitiveDrawingLinesOnly = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.zig").GDPrimitiveDrawingLinesOnly;
const GDPrimitiveDrawingLinesOnlyAnimationFactory = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory.zig").GDPrimitiveDrawingLinesOnlyAnimationFactory;
const GDPrimitiveDrawingAnimationFactory = @import("org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory.zig").GDPrimitiveDrawingAnimationFactory;
const GDRectOnlyPrimitiveDrawingAnimationFactory = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory.zig").GDRectOnlyPrimitiveDrawingAnimationFactory;
const GDSoftJoystickAnimationBehaviorBaseFactory = @import("org/allbinary/game/layer/GDSoftJoystickAnimationBehaviorBaseFactory.zig").GDSoftJoystickAnimationBehaviorBaseFactory;
const GDSliderAnimationBehaviorFactory = @import("org/allbinary/game/layer/form/GDSliderAnimationBehaviorFactory.zig").GDSliderAnimationBehaviorFactory;
const GDTextInputAnimationBehaviorFactory = @import("org/allbinary/game/layer/form/GDTextInputAnimationBehaviorFactory.zig").GDTextInputAnimationBehaviorFactory;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const ScaleProperties = @import("org/allbinary/media/ScaleProperties.zig").ScaleProperties;
const GDRotationBehaviorFactory = @import("org/allbinary/game/layer/GDRotationBehaviorFactory.zig").GDRotationBehaviorFactory;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const OpenGLFeatureFactory = @import("org/allbinary/graphics/opengles/OpenGLFeatureFactory.zig").OpenGLFeatureFactory;
const NullGDGameLayerFactory = @import("org/allbinary/game/layer/NullGDGameLayerFactory.zig").NullGDGameLayerFactory;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = SpecialAnimation.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutGDResources name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources";
    base: SpecialAnimation = undefined,
    pointFactory: ?*PointFactory = null,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
    specialAnimationResources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = null,
    animationInterfaceFactoryInterfaceFactory: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray: []?*AnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray: []?*BasicAnimationInterfaceFactoryInterface = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo: ?*Rectangle = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleArrayOfArrays: [][]?*Rectangle = &amp;.{},
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerFactory: ?*GDGameLayerFactory = null,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &amp;jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        Inheritance.clinit(SpecialAnimation);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
        this.specialAnimationResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance());
        this.animationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.create();
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N68516: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N68516 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N68566: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N68566 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N68616: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N68616 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N68666: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N68666 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(?*GDGameLayerFactory, (jclinit_N68716: { Inheritance.clinit(NullGDGameLayerFactory); break :jclinit_N68716 Inheritance.Declaring(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY").NULL_GD_GAME_LAYER_FACTORY; }));
    }
    

    // throws Exception
    pub fn getInstanceOrCreate() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources {
        Self.jclinit();
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.create());
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance)));
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance)));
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
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create1", .{ AnimationBehavior.getInstance() });
        this.initFields();
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        const scale: f32 = Inheritance.call(GDConfig.getInstance().?, "getScaleThreed", .{ Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").* });
        _ = Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "init", .{ 1 });
        var colorAsInt: i32 = 0;
        var basicColor: ?*BasicColor = null;
        const size: i32 = 0; _ = size;
        const animationInterfaceFactoryInterfaceComposite1: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite1.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite1: ?*BaseAnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*BaseAnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*BaseAnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite1.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerFactory), Inheritance.callStatic(GDCustomGameLayerFactory, "create10", .{ NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance() }));
        const animationInterfaceFactoryInterfaceComposite2: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite2.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite2: ?*BaseAnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*BaseAnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*BaseAnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite2.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        colorAsInt = Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, 178, 0, 0 });
        basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ colorAsInt }));
        const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[@intCast(0)]));
        Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").*), basicColor);
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo.?, "setWidth", .{ Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale))) });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo.?, "setHeight", .{ Inheritance.number(i32, (Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory.?, "getHeight", .{  }))) });
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerFactory), Inheritance.upcast(?*GDCustomGameLayerFactory, Anonymous1.create(this, scale, </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory, NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())));
        const animationInterfaceFactoryInterfaceComposite3: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite3.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite3: ?*BaseAnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*BaseAnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*BaseAnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite3.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        colorAsInt = Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, 250, 251, 133 });
        basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ colorAsInt }));
        const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[@intCast(0)]));
        Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").*), basicColor);
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo.?, "setWidth", .{ Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale))) });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo.?, "setHeight", .{ Inheritance.number(i32, (Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory.?, "getHeight", .{  }))) });
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerFactory), Inheritance.upcast(?*GDCustomGameLayerFactory, Anonymous2.create(this, scale, </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory, NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())));
        const animationInterfaceFactoryInterfaceComposite4: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite4.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite4: ?*BaseAnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*BaseAnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*BaseAnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite4.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        colorAsInt = Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, 145, 218, 76 });
        basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ colorAsInt }));
        const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[@intCast(0)]));
        Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").*), basicColor);
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo.?, "setWidth", .{ Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale))) });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo.?, "setHeight", .{ Inheritance.number(i32, (Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory.?, "getHeight", .{  }))) });
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerFactory), Inheritance.upcast(?*GDCustomGameLayerFactory, Anonymous3.create(this, scale, </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory, NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())));
        const animationInterfaceFactoryInterfaceComposite5: ?*AnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.cast(?*AnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* })));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*AnimationInterfaceFactoryInterface, Inheritance.call(animationInterfaceFactoryInterfaceComposite5.?, "getAnimationInterfaceFactoryInterfaceArray", .{  })));
        const baseAnimationInterfaceFactoryInterfaceComposite5: ?*BaseAnimationInterfaceFactoryInterfaceComposite = Inheritance.upcast(?*BaseAnimationInterfaceFactoryInterfaceComposite, (Inheritance.cast(?*BaseAnimationInterfaceFactoryInterfaceComposite, Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getBasicAnimationInterfaceFactoryInstance", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME").* }))));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray), Inheritance.cast([]?*BasicAnimationInterfaceFactoryInterface, Inheritance.call(baseAnimationInterfaceFactoryInterfaceComposite5.?, "getBasicAnimationInterfaceFactoryInterfaceArray", .{  })));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangle", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME").* }));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleArrayOfArrays = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleArrayOfArrays), Inheritance.call(this.animationInterfaceFactoryInterfaceFactory.?, "getRectangleArrayOfArrays", .{ Inheritance.fieldPointer(this.specialAnimationResources.?, "</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME").* }));
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>BehaviorList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        colorAsInt = Inheritance.call(this.basicColorUtil.?, "getARGB", .{ 255, 250, 251, 133 });
        basicColor = Inheritance.upcast(@TypeOf(basicColor), Inheritance.call(this.smallBasicColorCacheFactory.?, "getAndOrCreate", .{ colorAsInt }));
        const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[@intCast(0)]));
        Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory.?, "basicColor").*), basicColor);
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo.?, "setWidth", .{ Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale))) });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo.?, "setHeight", .{ Inheritance.number(i32, (Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory.?, "getHeight", .{  }))) });
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerFactory = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerFactory), Inheritance.upcast(?*GDCustomGameLayerFactory, Anonymous4.create(this, scale, </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory, NullAnimationFactory.getFactoryInstance(), Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList").*, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerDestroyedList").*, (allocator.dupe(?*Group, &amp;[_]?*Group{ Inheritance.upcast(?*Group, Inheritance.fieldPointer(this.globals.?, "</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GroupInterface").*) }) catch unreachable), </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>BehaviorList, this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance())));
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        Inheritance.bindOverrides(this);
    }

    // Java anonymous class body: new GDCustomGameLayerFactory() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources$1";
        base: GDCustomGameLayerFactory = undefined,
        jouter: ?*Self = null,
        pointFactory: ?*PointFactory = null,
        jcapture_scale: f32 = undefined,
        jcapture_</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = undefined,

        pub fn create(jouter: ?*Self, jcapture_scale: anytype, jcapture_</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory: anytype, a1: anytype, a2: anytype, a3: anytype, a4: anytype, a5: anytype, a6: anytype, a7: anytype, a8: anytype, a9: anytype, a10: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_scale = jcapture_scale;
            this.jcapture_</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory = jcapture_</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create10", .{ a1, a2, a3, a4, a5, a6, a7, a8, a9, a10 });
            const self = jouter.?;
            _ = &amp;self;
            this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn init(jself: *Self1, gdObject: ?*GDObject, scaleX: f32, scaleY: f32) ?*Rectangle {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                const scale = jself.jcapture_scale; _ = &amp;scale;
                const </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory = jself.jcapture_</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory; _ = &amp;</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory;
                _ = scaleX;
                _ = scaleY;
                const customTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, Inheritance.fieldPointer(self, "animationInterfaceFactoryInterfaceArray").*[@intCast(0)]));
                Inheritance.fieldPointer(gdObject.?, "width").* = Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale)));
                Inheritance.fieldPointer(gdObject.?, "height").* = Inheritance.number(i32, (Inheritance.call(customTextAnimationFactory.?, "getHeight", .{  })));
                const rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(jself.pointFactory.?, "ZERO_ZERO").*, Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getWidth", .{  }))), Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getHeight", .{  }))) });
                return Inheritance.upcast(?*Rectangle, rectangle);
            }
    };

    // Java anonymous class body: new GDCustomGameLayerFactory() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources$2";
        base: GDCustomGameLayerFactory = undefined,
        jouter: ?*Self = null,
        pointFactory: ?*PointFactory = null,
        jcapture_scale: f32 = undefined,
        jcapture_</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = undefined,

        pub fn create(jouter: ?*Self, jcapture_scale: anytype, jcapture_</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory: anytype, a1: anytype, a2: anytype, a3: anytype, a4: anytype, a5: anytype, a6: anytype, a7: anytype, a8: anytype, a9: anytype, a10: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_scale = jcapture_scale;
            this.jcapture_</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory = jcapture_</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create10", .{ a1, a2, a3, a4, a5, a6, a7, a8, a9, a10 });
            const self = jouter.?;
            _ = &amp;self;
            this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn init(jself: *Self1, gdObject: ?*GDObject, scaleX: f32, scaleY: f32) ?*Rectangle {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                const scale = jself.jcapture_scale; _ = &amp;scale;
                const </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory = jself.jcapture_</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory; _ = &amp;</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory;
                _ = scaleX;
                _ = scaleY;
                const customTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, Inheritance.fieldPointer(self, "animationInterfaceFactoryInterfaceArray").*[@intCast(0)]));
                Inheritance.fieldPointer(gdObject.?, "width").* = Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale)));
                Inheritance.fieldPointer(gdObject.?, "height").* = Inheritance.number(i32, (Inheritance.call(customTextAnimationFactory.?, "getHeight", .{  })));
                const rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(jself.pointFactory.?, "ZERO_ZERO").*, Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getWidth", .{  }))), Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getHeight", .{  }))) });
                return Inheritance.upcast(?*Rectangle, rectangle);
            }
    };

    // Java anonymous class body: new GDCustomGameLayerFactory() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources$3";
        base: GDCustomGameLayerFactory = undefined,
        jouter: ?*Self = null,
        pointFactory: ?*PointFactory = null,
        jcapture_scale: f32 = undefined,
        jcapture_</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = undefined,

        pub fn create(jouter: ?*Self, jcapture_scale: anytype, jcapture_</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory: anytype, a1: anytype, a2: anytype, a3: anytype, a4: anytype, a5: anytype, a6: anytype, a7: anytype, a8: anytype, a9: anytype, a10: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_scale = jcapture_scale;
            this.jcapture_</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory = jcapture_</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create10", .{ a1, a2, a3, a4, a5, a6, a7, a8, a9, a10 });
            const self = jouter.?;
            _ = &amp;self;
            this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn init(jself: *Self1, gdObject: ?*GDObject, scaleX: f32, scaleY: f32) ?*Rectangle {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                const scale = jself.jcapture_scale; _ = &amp;scale;
                const </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory = jself.jcapture_</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory; _ = &amp;</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory;
                _ = scaleX;
                _ = scaleY;
                const customTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, Inheritance.fieldPointer(self, "animationInterfaceFactoryInterfaceArray").*[@intCast(0)]));
                Inheritance.fieldPointer(gdObject.?, "width").* = Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale)));
                Inheritance.fieldPointer(gdObject.?, "height").* = Inheritance.number(i32, (Inheritance.call(customTextAnimationFactory.?, "getHeight", .{  })));
                const rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(jself.pointFactory.?, "ZERO_ZERO").*, Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getWidth", .{  }))), Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getHeight", .{  }))) });
                return Inheritance.upcast(?*Rectangle, rectangle);
            }
    };

    // Java anonymous class body: new GDCustomGameLayerFactory() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources$4";
        base: GDCustomGameLayerFactory = undefined,
        jouter: ?*Self = null,
        pointFactory: ?*PointFactory = null,
        jcapture_scale: f32 = undefined,
        jcapture_</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory: ?*CustomTextAnimationFactory = undefined,

        pub fn create(jouter: ?*Self, jcapture_scale: anytype, jcapture_</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory: anytype, a1: anytype, a2: anytype, a3: anytype, a4: anytype, a5: anytype, a6: anytype, a7: anytype, a8: anytype, a9: anytype, a10: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            this.jcapture_scale = jcapture_scale;
            this.jcapture_</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory = jcapture_</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create10", .{ a1, a2, a3, a4, a5, a6, a7, a8, a9, a10 });
            const self = jouter.?;
            _ = &amp;self;
            this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn init(jself: *Self1, gdObject: ?*GDObject, scaleX: f32, scaleY: f32) ?*Rectangle {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                const scale = jself.jcapture_scale; _ = &amp;scale;
                const </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory = jself.jcapture_</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory; _ = &amp;</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory;
                _ = scaleX;
                _ = scaleY;
                const customTextAnimationFactory: ?*CustomTextAnimationFactory = Inheritance.upcast(?*CustomTextAnimationFactory, Inheritance.cast(?*CustomTextAnimationFactory, Inheritance.fieldPointer(self, "animationInterfaceFactoryInterfaceArray").*[@intCast(0)]));
                Inheritance.fieldPointer(gdObject.?, "width").* = Inheritance.number(i32, (Inheritance.divide(Inheritance.number(f32, Inheritance.call(</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CustomTextAnimationFactory.?, "getWidth", .{  })), scale)));
                Inheritance.fieldPointer(gdObject.?, "height").* = Inheritance.number(i32, (Inheritance.call(customTextAnimationFactory.?, "getHeight", .{  })));
                const rectangle: ?*Rectangle = Inheritance.callStatic(Rectangle, "create3", .{ Inheritance.fieldPointer(jself.pointFactory.?, "ZERO_ZERO").*, Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getWidth", .{  }))), Inheritance.number(i32, (Inheritance.call(Inheritance.fieldPointer(self, "layerInfo").*.?, "getHeight", .{  }))) });
                return Inheritance.upcast(?*Rectangle, rectangle);
            }
    };
};</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown scene structure</xsl:message></xsl:otherwise></xsl:choose>
</xsl:template>
</xsl:stylesheet>
