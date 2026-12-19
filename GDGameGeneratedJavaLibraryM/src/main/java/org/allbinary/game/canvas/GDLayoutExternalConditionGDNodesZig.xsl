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
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>//objectsGroupsAsString=,Enemy,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDRGameInputProcessor = @import("org/allbinary/game/input/GDRGameInputProcessor.zig").GDRGameInputProcessor;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDNodes = @import("org/allbinary/game/layout/GDNodes.zig").GDNodes;
const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
const GDNodeUtil = @import("org/allbinary/game/layout/GDNodeUtil.zig").GDNodeUtil;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const TouchScreenFactory = @import("org/allbinary/input/motion/button/TouchScreenFactory.zig").TouchScreenFactory;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const RectangleCollisionUtil = @import("org/allbinary/math/RectangleCollisionUtil.zig").RectangleCollisionUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GenericOperatingSystem = @import("org/allbinary/logic/system/os/GenericOperatingSystem.zig").GenericOperatingSystem;
const OperatingSystemFactory = @import("org/allbinary/logic/system/os/OperatingSystemFactory.zig").OperatingSystemFactory;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const NullRunnable = @import("org/allbinary/thread/NullRunnable.zig").NullRunnable;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GD0SpecialAnimationImageResources = SpecialAnimation.GD0SpecialAnimationImageResources;
const GD0GDObjectsFactory = @import("org/allbinary/game/canvas/GD0GDObjectsFactory.zig").GD0GDObjectsFactory;
const GD0SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.zig").GD0SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutExternalCondition name=Phase1
pub const GD0SpecialAnimationExternalConditionGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationExternalConditionGDNodes";
    base: SpecialAnimation = undefined,
    stringUtil: ?*StringUtil = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    touchScreenFactory: ?*TouchScreenFactory = null,
    touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    groupLayerManagerListener: ?*GroupLayerManagerListener = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdNodes: ?*GDNodes = null,
    gdNodeStatsFactory: ?*BaseGDNodeStats = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD0SpecialAnimationGlobals = null,
    gdObjectsFactory: ?*GD0GDObjectsFactory = null,
    imageResources: ?*GD0SpecialAnimationImageResources = null,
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
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.touchScreenFactory = Inheritance.upcast(?*TouchScreenFactory, TouchScreenFactory.getInstance());
        this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.groupLayerManagerListener = Inheritance.upcast(?*GroupLayerManagerListener, GroupLayerManagerListener.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdNodes = Inheritance.upcast(?*GDNodes, Inheritance.call(GDNodeUtil.getInstance().?, "getOrCreateInstance", .{ 0 }));
        this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD0GDObjectsFactory, GD0GDObjectsFactory.getInstance());
        this.imageResources = Inheritance.upcast(?*GD0SpecialAnimationImageResources, GD0SpecialAnimationImageResources.getInstance());
    }
    

    pub fn getInstance() ?*GD0SpecialAnimationExternalConditionGDNodes {
        Self.jclinit();
        if (Object.same(GD0SpecialAnimationExternalConditionGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD0SpecialAnimationExternalConditionGDNodes.instance = Inheritance.upcast(@TypeOf(GD0SpecialAnimationExternalConditionGDNodes.instance), GD0SpecialAnimationExternalConditionGDNodes.create());
        }
        return Inheritance.upcast(?*GD0SpecialAnimationExternalConditionGDNodes, Inheritance.upcast(?*GD0SpecialAnimationExternalConditionGDNodes, Inheritance.cast(?*GD0SpecialAnimationExternalConditionGDNodes, GD0SpecialAnimationExternalConditionGDNodes.instance)));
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
        { // try
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
            const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD0LayoutUtil.getInstance().?, "scale").*); _ = scale;
            const scaleLayout: i32 = 1; _ = scaleLayout;
            const scaleTouchButtons: f32 = 1.0; _ = scaleTouchButtons;
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "EXCEPTION").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        Inheritance.bindOverrides(this);
    }
};

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>//objectsGroupsAsString=,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDRGameInputProcessor = @import("org/allbinary/game/input/GDRGameInputProcessor.zig").GDRGameInputProcessor;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDNodes = @import("org/allbinary/game/layout/GDNodes.zig").GDNodes;
const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
const GDNodeUtil = @import("org/allbinary/game/layout/GDNodeUtil.zig").GDNodeUtil;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const TouchScreenFactory = @import("org/allbinary/input/motion/button/TouchScreenFactory.zig").TouchScreenFactory;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const RectangleCollisionUtil = @import("org/allbinary/math/RectangleCollisionUtil.zig").RectangleCollisionUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GenericOperatingSystem = @import("org/allbinary/logic/system/os/GenericOperatingSystem.zig").GenericOperatingSystem;
const OperatingSystemFactory = @import("org/allbinary/logic/system/os/OperatingSystemFactory.zig").OperatingSystemFactory;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const NullRunnable = @import("org/allbinary/thread/NullRunnable.zig").NullRunnable;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GD1SpecialAnimationImageResources = SpecialAnimation.GD1SpecialAnimationImageResources;
const GD1GDObjectsFactory = @import("org/allbinary/game/canvas/GD1GDObjectsFactory.zig").GD1GDObjectsFactory;
const GD1SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.zig").GD1SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutExternalCondition name=Title
pub const GD1SpecialAnimationExternalConditionGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD1SpecialAnimationExternalConditionGDNodes";
    base: SpecialAnimation = undefined,
    stringUtil: ?*StringUtil = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    touchScreenFactory: ?*TouchScreenFactory = null,
    touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    groupLayerManagerListener: ?*GroupLayerManagerListener = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdNodes: ?*GDNodes = null,
    gdNodeStatsFactory: ?*BaseGDNodeStats = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD1SpecialAnimationGlobals = null,
    gdObjectsFactory: ?*GD1GDObjectsFactory = null,
    imageResources: ?*GD1SpecialAnimationImageResources = null,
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
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.touchScreenFactory = Inheritance.upcast(?*TouchScreenFactory, TouchScreenFactory.getInstance());
        this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.groupLayerManagerListener = Inheritance.upcast(?*GroupLayerManagerListener, GroupLayerManagerListener.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdNodes = Inheritance.upcast(?*GDNodes, Inheritance.call(GDNodeUtil.getInstance().?, "getOrCreateInstance", .{ 1 }));
        this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD1GDObjectsFactory, GD1GDObjectsFactory.getInstance());
        this.imageResources = Inheritance.upcast(?*GD1SpecialAnimationImageResources, GD1SpecialAnimationImageResources.getInstance());
    }
    

    pub fn getInstance() ?*GD1SpecialAnimationExternalConditionGDNodes {
        Self.jclinit();
        if (Object.same(GD1SpecialAnimationExternalConditionGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD1SpecialAnimationExternalConditionGDNodes.instance = Inheritance.upcast(@TypeOf(GD1SpecialAnimationExternalConditionGDNodes.instance), GD1SpecialAnimationExternalConditionGDNodes.create());
        }
        return Inheritance.upcast(?*GD1SpecialAnimationExternalConditionGDNodes, Inheritance.upcast(?*GD1SpecialAnimationExternalConditionGDNodes, Inheritance.cast(?*GD1SpecialAnimationExternalConditionGDNodes, GD1SpecialAnimationExternalConditionGDNodes.instance)));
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
        { // try
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
            const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD1LayoutUtil.getInstance().?, "scale").*); _ = scale;
            const scaleLayout: i32 = 1; _ = scaleLayout;
            const scaleTouchButtons: f32 = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 }); _ = scaleTouchButtons;
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "EXCEPTION").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        Inheritance.bindOverrides(this);
    }
};

</xsl:text>
</xsl:template>
</xsl:stylesheet>
