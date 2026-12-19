<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0 and $partition = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:call-template name="layout0part1"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:call-template name="layout1part1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>//objectsGroupsAsString=,,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const JSONTokener = @import("org/json/me/JSONTokener.zig").JSONTokener;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const ABToGBUtil = @import("org/allbinary/game/canvas/ABToGBUtil.zig").ABToGBUtil;
const GD0LayoutUtil = @import("org/allbinary/game/canvas/GD0LayoutUtil.zig").GD0LayoutUtil;
const GD0GDObjectsFactory = @import("org/allbinary/game/canvas/GD0GDObjectsFactory.zig").GD0GDObjectsFactory;
const GD0SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.zig").GD0SpecialAnimationGDResources;
const GD0SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.zig").GD0SpecialAnimationGlobals;
const GD0SpecialAnimationImageResources = @import("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.zig").GD0SpecialAnimationImageResources;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GDGameSoftwareInfo = @import("org/allbinary/game/canvas/GDGameSoftwareInfo.zig").GDGameSoftwareInfo;
const GDGlobalsGDObjectsFactory = @import("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.zig").GDGlobalsGDObjectsFactory;
const GDGlobalsGDResources = @import("org/allbinary/game/canvas/GDGlobalsGDResources.zig").GDGlobalsGDResources;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDRectOnlyPrimitiveDrawing = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.zig").GDRectOnlyPrimitiveDrawing;
const GDPrimitiveDrawingLinesOnly = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.zig").GDPrimitiveDrawingLinesOnly;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const GDObjectFactory = @import("org/allbinary/game/layout/GDObjectFactory.zig").GDObjectFactory;
const PathFindingBehavior = @import("org/allbinary/game/layer/behavior/PathFindingBehavior.zig").PathFindingBehavior;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const PlayerComposite = @import("org/allbinary/media/audio/PlayerComposite.zig").PlayerComposite;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const PathFindingThreadPool = @import("org/allbinary/thread/PathFindingThreadPool.zig").PathFindingThreadPool;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;

//LayoutExternalAction name=Phase1
pub const GD0ExternalAction0GDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.node.action.GD0ExternalAction0GDNodes";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    stringUtil: ?*StringUtil = null,
    EMPTY_STRING: ?*String = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    pointFactory: ?*PointFactory = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdBehaviorUtil: ?*GDBehaviorUtil = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD0SpecialAnimationGlobals = null,
    gdObjectsFactory: ?*GD0GDObjectsFactory = null,
    imageResources: ?*GD0SpecialAnimationImageResources = null,
    resources: ?*GD0SpecialAnimationGDResources = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    scale: f32 = 0.0,
    halfScale: f32 = 0.0,
    scaleTouchButtons: f32 = 0.0,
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
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.EMPTY_STRING = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdBehaviorUtil = Inheritance.upcast(?*GDBehaviorUtil, GDBehaviorUtil.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD0GDObjectsFactory, GD0GDObjectsFactory.getInstance());
        this.imageResources = Inheritance.upcast(?*GD0SpecialAnimationImageResources, GD0SpecialAnimationImageResources.getInstance());
        this.resources = Inheritance.upcast(?*GD0SpecialAnimationGDResources, GD0SpecialAnimationGDResources.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, Inheritance.cast(?*AbeClientInformationInterface, (jclinit_N68653: { Inheritance.clinit(GDGameSoftwareInfo); break :jclinit_N68653 Inheritance.Declaring(GDGameSoftwareInfo, "TEMP_HACK_CLIENT_INFORMATION").TEMP_HACK_CLIENT_INFORMATION; })));
        this.scale = Inheritance.number(f32, GD0LayoutUtil.getInstance().?.scale);
        this.halfScale = (this.scale) / 2.0;
        this.scaleTouchButtons = 1.0;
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
        this.initFields();
    }
    

    pub fn getInstance() ?*GD0ExternalAction0GDNodes {
        Self.jclinit();
        if (Object.same(GD0ExternalAction0GDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD0ExternalAction0GDNodes.instance = Inheritance.upcast(@TypeOf(GD0ExternalAction0GDNodes.instance), GD0ExternalAction0GDNodes.create());
        }
        return Inheritance.upcast(?*GD0ExternalAction0GDNodes, Inheritance.upcast(?*GD0ExternalAction0GDNodes, Inheritance.cast(?*GD0ExternalAction0GDNodes, GD0ExternalAction0GDNodes.instance)));
    }
};

</xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:text>//objectsGroupsAsString=,,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const JSONTokener = @import("org/json/me/JSONTokener.zig").JSONTokener;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const ABToGBUtil = @import("org/allbinary/game/canvas/ABToGBUtil.zig").ABToGBUtil;
const GD0LayoutUtil = @import("org/allbinary/game/canvas/GD0LayoutUtil.zig").GD0LayoutUtil;
const GD0GDObjectsFactory = @import("org/allbinary/game/canvas/GD0GDObjectsFactory.zig").GD0GDObjectsFactory;
const GD0SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.zig").GD0SpecialAnimationGDResources;
const GD0SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.zig").GD0SpecialAnimationGlobals;
const GD0SpecialAnimationImageResources = @import("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.zig").GD0SpecialAnimationImageResources;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GDGameSoftwareInfo = @import("org/allbinary/game/canvas/GDGameSoftwareInfo.zig").GDGameSoftwareInfo;
const GDGlobalsGDObjectsFactory = @import("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.zig").GDGlobalsGDObjectsFactory;
const GDGlobalsGDResources = @import("org/allbinary/game/canvas/GDGlobalsGDResources.zig").GDGlobalsGDResources;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDRectOnlyPrimitiveDrawing = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.zig").GDRectOnlyPrimitiveDrawing;
const GDPrimitiveDrawingLinesOnly = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.zig").GDPrimitiveDrawingLinesOnly;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const GDObjectFactory = @import("org/allbinary/game/layout/GDObjectFactory.zig").GDObjectFactory;
const PathFindingBehavior = @import("org/allbinary/game/layer/behavior/PathFindingBehavior.zig").PathFindingBehavior;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const PlayerComposite = @import("org/allbinary/media/audio/PlayerComposite.zig").PlayerComposite;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const PathFindingThreadPool = @import("org/allbinary/thread/PathFindingThreadPool.zig").PathFindingThreadPool;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;

//LayoutExternalAction name=Phase1
pub const GD0ExternalAction1GDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.node.action.GD0ExternalAction1GDNodes";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    stringUtil: ?*StringUtil = null,
    EMPTY_STRING: ?*String = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    pointFactory: ?*PointFactory = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdBehaviorUtil: ?*GDBehaviorUtil = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD0SpecialAnimationGlobals = null,
    gdObjectsFactory: ?*GD0GDObjectsFactory = null,
    imageResources: ?*GD0SpecialAnimationImageResources = null,
    resources: ?*GD0SpecialAnimationGDResources = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    scale: f32 = 0.0,
    halfScale: f32 = 0.0,
    scaleTouchButtons: f32 = 0.0,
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
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.EMPTY_STRING = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdBehaviorUtil = Inheritance.upcast(?*GDBehaviorUtil, GDBehaviorUtil.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD0GDObjectsFactory, GD0GDObjectsFactory.getInstance());
        this.imageResources = Inheritance.upcast(?*GD0SpecialAnimationImageResources, GD0SpecialAnimationImageResources.getInstance());
        this.resources = Inheritance.upcast(?*GD0SpecialAnimationGDResources, GD0SpecialAnimationGDResources.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, Inheritance.cast(?*AbeClientInformationInterface, (jclinit_N68653: { Inheritance.clinit(GDGameSoftwareInfo); break :jclinit_N68653 Inheritance.Declaring(GDGameSoftwareInfo, "TEMP_HACK_CLIENT_INFORMATION").TEMP_HACK_CLIENT_INFORMATION; })));
        this.scale = Inheritance.number(f32, GD0LayoutUtil.getInstance().?.scale);
        this.halfScale = (this.scale) / 2.0;
        this.scaleTouchButtons = 1.0;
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
        this.initFields();
    }
    

    pub fn getInstance() ?*GD0ExternalAction1GDNodes {
        Self.jclinit();
        if (Object.same(GD0ExternalAction1GDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD0ExternalAction1GDNodes.instance = Inheritance.upcast(@TypeOf(GD0ExternalAction1GDNodes.instance), GD0ExternalAction1GDNodes.create());
        }
        return Inheritance.upcast(?*GD0ExternalAction1GDNodes, Inheritance.upcast(?*GD0ExternalAction1GDNodes, Inheritance.cast(?*GD0ExternalAction1GDNodes, GD0ExternalAction1GDNodes.instance)));
    }
};

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>//objectsGroupsAsString=,,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const JSONTokener = @import("org/json/me/JSONTokener.zig").JSONTokener;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const ABToGBUtil = @import("org/allbinary/game/canvas/ABToGBUtil.zig").ABToGBUtil;
const GD1LayoutUtil = @import("org/allbinary/game/canvas/GD1LayoutUtil.zig").GD1LayoutUtil;
const GD1GDObjectsFactory = @import("org/allbinary/game/canvas/GD1GDObjectsFactory.zig").GD1GDObjectsFactory;
const GD1SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.zig").GD1SpecialAnimationGDResources;
const GD1SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.zig").GD1SpecialAnimationGlobals;
const GD1SpecialAnimationImageResources = @import("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.zig").GD1SpecialAnimationImageResources;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GDGameSoftwareInfo = @import("org/allbinary/game/canvas/GDGameSoftwareInfo.zig").GDGameSoftwareInfo;
const GDGlobalsGDObjectsFactory = @import("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.zig").GDGlobalsGDObjectsFactory;
const GDGlobalsGDResources = @import("org/allbinary/game/canvas/GDGlobalsGDResources.zig").GDGlobalsGDResources;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDRectOnlyPrimitiveDrawing = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.zig").GDRectOnlyPrimitiveDrawing;
const GDPrimitiveDrawingLinesOnly = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.zig").GDPrimitiveDrawingLinesOnly;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const GDObjectFactory = @import("org/allbinary/game/layout/GDObjectFactory.zig").GDObjectFactory;
const PathFindingBehavior = @import("org/allbinary/game/layer/behavior/PathFindingBehavior.zig").PathFindingBehavior;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const PlayerComposite = @import("org/allbinary/media/audio/PlayerComposite.zig").PlayerComposite;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const PathFindingThreadPool = @import("org/allbinary/thread/PathFindingThreadPool.zig").PathFindingThreadPool;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;

//LayoutExternalAction name=Title
pub const GD1ExternalAction0GDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.node.action.GD1ExternalAction0GDNodes";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    stringUtil: ?*StringUtil = null,
    EMPTY_STRING: ?*String = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    pointFactory: ?*PointFactory = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdBehaviorUtil: ?*GDBehaviorUtil = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD1SpecialAnimationGlobals = null,
    gdObjectsFactory: ?*GD1GDObjectsFactory = null,
    imageResources: ?*GD1SpecialAnimationImageResources = null,
    resources: ?*GD1SpecialAnimationGDResources = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    scale: f32 = 0.0,
    halfScale: f32 = 0.0,
    scaleTouchButtons: f32 = 0.0,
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
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.EMPTY_STRING = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdBehaviorUtil = Inheritance.upcast(?*GDBehaviorUtil, GDBehaviorUtil.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD1GDObjectsFactory, GD1GDObjectsFactory.getInstance());
        this.imageResources = Inheritance.upcast(?*GD1SpecialAnimationImageResources, GD1SpecialAnimationImageResources.getInstance());
        this.resources = Inheritance.upcast(?*GD1SpecialAnimationGDResources, GD1SpecialAnimationGDResources.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, Inheritance.cast(?*AbeClientInformationInterface, (jclinit_N68653: { Inheritance.clinit(GDGameSoftwareInfo); break :jclinit_N68653 Inheritance.Declaring(GDGameSoftwareInfo, "TEMP_HACK_CLIENT_INFORMATION").TEMP_HACK_CLIENT_INFORMATION; })));
        this.scale = Inheritance.number(f32, GD1LayoutUtil.getInstance().?.scale);
        this.halfScale = (this.scale) / 2.0;
        this.scaleTouchButtons = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 });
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
        this.initFields();
    }
    

    pub fn getInstance() ?*GD1ExternalAction0GDNodes {
        Self.jclinit();
        if (Object.same(GD1ExternalAction0GDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD1ExternalAction0GDNodes.instance = Inheritance.upcast(@TypeOf(GD1ExternalAction0GDNodes.instance), GD1ExternalAction0GDNodes.create());
        }
        return Inheritance.upcast(?*GD1ExternalAction0GDNodes, Inheritance.upcast(?*GD1ExternalAction0GDNodes, Inheritance.cast(?*GD1ExternalAction0GDNodes, GD1ExternalAction0GDNodes.instance)));
    }
};

</xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:text>//objectsGroupsAsString=,,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const JSONTokener = @import("org/json/me/JSONTokener.zig").JSONTokener;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const ABToGBUtil = @import("org/allbinary/game/canvas/ABToGBUtil.zig").ABToGBUtil;
const GD1LayoutUtil = @import("org/allbinary/game/canvas/GD1LayoutUtil.zig").GD1LayoutUtil;
const GD1GDObjectsFactory = @import("org/allbinary/game/canvas/GD1GDObjectsFactory.zig").GD1GDObjectsFactory;
const GD1SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.zig").GD1SpecialAnimationGDResources;
const GD1SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.zig").GD1SpecialAnimationGlobals;
const GD1SpecialAnimationImageResources = @import("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.zig").GD1SpecialAnimationImageResources;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GDGameSoftwareInfo = @import("org/allbinary/game/canvas/GDGameSoftwareInfo.zig").GDGameSoftwareInfo;
const GDGlobalsGDObjectsFactory = @import("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.zig").GDGlobalsGDObjectsFactory;
const GDGlobalsGDResources = @import("org/allbinary/game/canvas/GDGlobalsGDResources.zig").GDGlobalsGDResources;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDRectOnlyPrimitiveDrawing = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.zig").GDRectOnlyPrimitiveDrawing;
const GDPrimitiveDrawingLinesOnly = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.zig").GDPrimitiveDrawingLinesOnly;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const GDObjectFactory = @import("org/allbinary/game/layout/GDObjectFactory.zig").GDObjectFactory;
const PathFindingBehavior = @import("org/allbinary/game/layer/behavior/PathFindingBehavior.zig").PathFindingBehavior;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const PlayerComposite = @import("org/allbinary/media/audio/PlayerComposite.zig").PlayerComposite;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const PathFindingThreadPool = @import("org/allbinary/thread/PathFindingThreadPool.zig").PathFindingThreadPool;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const CommonPhoneStrings = @import("org/allbinary/string/CommonPhoneStrings.zig").CommonPhoneStrings;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;

//LayoutExternalAction name=Title
pub const GD1ExternalAction1GDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.node.action.GD1ExternalAction1GDNodes";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    stringUtil: ?*StringUtil = null,
    EMPTY_STRING: ?*String = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    pointFactory: ?*PointFactory = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdBehaviorUtil: ?*GDBehaviorUtil = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD1SpecialAnimationGlobals = null,
    gdObjectsFactory: ?*GD1GDObjectsFactory = null,
    imageResources: ?*GD1SpecialAnimationImageResources = null,
    resources: ?*GD1SpecialAnimationGDResources = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    scale: f32 = 0.0,
    halfScale: f32 = 0.0,
    scaleTouchButtons: f32 = 0.0,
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
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.EMPTY_STRING = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdBehaviorUtil = Inheritance.upcast(?*GDBehaviorUtil, GDBehaviorUtil.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD1GDObjectsFactory, GD1GDObjectsFactory.getInstance());
        this.imageResources = Inheritance.upcast(?*GD1SpecialAnimationImageResources, GD1SpecialAnimationImageResources.getInstance());
        this.resources = Inheritance.upcast(?*GD1SpecialAnimationGDResources, GD1SpecialAnimationGDResources.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, Inheritance.cast(?*AbeClientInformationInterface, (jclinit_N68653: { Inheritance.clinit(GDGameSoftwareInfo); break :jclinit_N68653 Inheritance.Declaring(GDGameSoftwareInfo, "TEMP_HACK_CLIENT_INFORMATION").TEMP_HACK_CLIENT_INFORMATION; })));
        this.scale = Inheritance.number(f32, GD1LayoutUtil.getInstance().?.scale);
        this.halfScale = (this.scale) / 2.0;
        this.scaleTouchButtons = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 });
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
        this.initFields();
    }
    

    pub fn getInstance() ?*GD1ExternalAction1GDNodes {
        Self.jclinit();
        if (Object.same(GD1ExternalAction1GDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD1ExternalAction1GDNodes.instance = Inheritance.upcast(@TypeOf(GD1ExternalAction1GDNodes.instance), GD1ExternalAction1GDNodes.create());
        }
        return Inheritance.upcast(?*GD1ExternalAction1GDNodes, Inheritance.upcast(?*GD1ExternalAction1GDNodes, Inheritance.cast(?*GD1ExternalAction1GDNodes, GD1ExternalAction1GDNodes.instance)));
    }
};

</xsl:text>
</xsl:template>
</xsl:stylesheet>
