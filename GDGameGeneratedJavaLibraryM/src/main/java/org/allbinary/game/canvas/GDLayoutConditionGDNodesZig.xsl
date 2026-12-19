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
<xsl:variable name="id0" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($conditions[6]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($conditions[7]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($conditions[8]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($conditions[9]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($conditions[10]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($conditions[11]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($conditions[12]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($conditions[13]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($conditions[14]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($conditions[15]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($conditions[17]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($conditions[18]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($conditions[20]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($conditions[21]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($conditions[22]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($conditions[23]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($conditions[24]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($conditions[26]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($conditions[28]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($conditions[30]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($conditions[31]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($conditions[33]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($conditions[35]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($conditions[37]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($conditions[41]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($conditions[44]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($conditions[45]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($conditions[46]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($conditions[48]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($conditions[49]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($conditions[50]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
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
// const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDRGameInputProcessor = @import("org/allbinary/game/input/GDRGameInputProcessor.zig").GDRGameInputProcessor;
const HighScore = @import("org/allbinary/game/score/HighScore.zig").HighScore;
const HighScores = @import("org/allbinary/game/score/HighScores.zig").HighScores;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDCustomGameLayer = @import("org/allbinary/game/layer/GDCustomGameLayer.zig").GDCustomGameLayer;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDNodes = @import("org/allbinary/game/layout/GDNodes.zig").GDNodes;
const GDNodeUtil = @import("org/allbinary/game/layout/GDNodeUtil.zig").GDNodeUtil;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const GDObjectStrings = @import("org/allbinary/game/layout/GDObjectStrings.zig").GDObjectStrings;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const DisplayPointScalar = @import("org/allbinary/graphics/displayable/screen/DisplayPointScalar.zig").DisplayPointScalar;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const TouchScreenFactory = @import("org/allbinary/input/motion/button/TouchScreenFactory.zig").TouchScreenFactory;
const LayerDistanceUtil = @import("org/allbinary/math/LayerDistanceUtil.zig").LayerDistanceUtil;
const RectangleCollisionUtil = @import("org/allbinary/math/RectangleCollisionUtil.zig").RectangleCollisionUtil;
const NullRunnable = @import("org/allbinary/thread/NullRunnable.zig").NullRunnable;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const VelocityProperties = @import("org/allbinary/game/physics/velocity/VelocityProperties.zig").VelocityProperties;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GenericOperatingSystem = @import("org/allbinary/logic/system/os/GenericOperatingSystem.zig").GenericOperatingSystem;
const OperatingSystemFactory = @import("org/allbinary/logic/system/os/OperatingSystemFactory.zig").OperatingSystemFactory;
const ABRunnable = @import("org/allbinary/thread/ABRunnable.zig").ABRunnable;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GD0SpecialAnimationImageResources = SpecialAnimation.GD0SpecialAnimationImageResources;
const GD0GDObjectsFactory = @import("org/allbinary/game/canvas/GD0GDObjectsFactory.zig").GD0GDObjectsFactory;
const GD0SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.zig").GD0SpecialAnimationGDResources;
const GD0SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.zig").GD0SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Integer = @import("java/lang/Integer.zig").Integer;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;
const Invader1 = GD0GDObjectsFactory.Invader1;
const Invader2 = GD0GDObjectsFactory.Invader2;
const Invader3 = GD0GDObjectsFactory.Invader3;
const Enemy = GD0GDObjectsFactory.Enemy;
const Base = GD0GDObjectsFactory.Base;
const Bullet = GD0GDObjectsFactory.Bullet;
const Bomb = GD0GDObjectsFactory.Bomb;
const UFO = GD0GDObjectsFactory.UFO;
const Ship = GD0GDObjectsFactory.Ship;

//LayoutCondition name=Phase1
pub const GD0SpecialAnimationConditionGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes";
    base: SpecialAnimation = undefined,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    stringUtil: ?*StringUtil = null,
    EMPTY_STRING: ?*String = null,
    touchScreenFactory: ?*TouchScreenFactory = null,
    touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
    rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    groupLayerManagerListener: ?*GroupLayerManagerListener = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdNodes: ?*GDNodes = null,
    objectStrings: ?*GDObjectStrings = null,
    gdNodeStatsFactory: ?*BaseGDNodeStats = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    gdBehaviorUtil: ?*GDBehaviorUtil = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD0SpecialAnimationGlobals = null,
    gdObjectsFactory: ?*GD0GDObjectsFactory = null,
    imageResources: ?*GD0SpecialAnimationImageResources = null,
    resources: ?*GD0SpecialAnimationGDResources = null,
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
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.EMPTY_STRING = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.touchScreenFactory = Inheritance.upcast(?*TouchScreenFactory, TouchScreenFactory.getInstance());
        this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
        this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.groupLayerManagerListener = Inheritance.upcast(?*GroupLayerManagerListener, GroupLayerManagerListener.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdNodes = Inheritance.upcast(?*GDNodes, Inheritance.call(GDNodeUtil.getInstance().?, "getOrCreateInstance", .{ 0 }));
        this.objectStrings = Inheritance.upcast(?*GDObjectStrings, GDObjectStrings.getInstance());
        this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.gdBehaviorUtil = Inheritance.upcast(?*GDBehaviorUtil, GDBehaviorUtil.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD0GDObjectsFactory, GD0GDObjectsFactory.getInstance());
        this.imageResources = Inheritance.upcast(?*GD0SpecialAnimationImageResources, GD0SpecialAnimationImageResources.getInstance());
        this.resources = Inheritance.upcast(?*GD0SpecialAnimationGDResources, GD0SpecialAnimationGDResources.getInstance());
    }
    

    pub fn getInstance() ?*GD0SpecialAnimationConditionGDNodes {
        Self.jclinit();
        if (Object.same(GD0SpecialAnimationConditionGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD0SpecialAnimationConditionGDNodes.instance = Inheritance.upcast(@TypeOf(GD0SpecialAnimationConditionGDNodes.instance), GD0SpecialAnimationConditionGDNodes.create());
        }
        return Inheritance.upcast(?*GD0SpecialAnimationConditionGDNodes, Inheritance.upcast(?*GD0SpecialAnimationConditionGDNodes, Inheritance.cast(?*GD0SpecialAnimationConditionGDNodes, GD0SpecialAnimationConditionGDNodes.instance)));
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
            const NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous1.create(this, </xsl:text><xsl:value-of select="$id0"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id0"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous2.create(this, </xsl:text><xsl:value-of select="$id1"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id1"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous3.create(this, </xsl:text><xsl:value-of select="$id2"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id2"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous4.create(this, </xsl:text><xsl:value-of select="$id3"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id3"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous5.create(this, </xsl:text><xsl:value-of select="$id4"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id4"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous6.create(this, </xsl:text><xsl:value-of select="$id5"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id5"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous7.create(this, </xsl:text><xsl:value-of select="$id6"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id6"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous8.create(this, </xsl:text><xsl:value-of select="$id7"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id7"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous9.create(this, </xsl:text><xsl:value-of select="$id8"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id8"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous10.create(this, </xsl:text><xsl:value-of select="$id9"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id9"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous11.create(this, </xsl:text><xsl:value-of select="$id10"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id10"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous12.create(this, </xsl:text><xsl:value-of select="$id11"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id11"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous13.create(this, </xsl:text><xsl:value-of select="$id12"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id12"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous14.create(this, </xsl:text><xsl:value-of select="$id13"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id13"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous15.create(this, </xsl:text><xsl:value-of select="$id14"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id14"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous16.create(this, </xsl:text><xsl:value-of select="$id15"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id15"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous17.create(this, </xsl:text><xsl:value-of select="$id16"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id16"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous18.create(this, </xsl:text><xsl:value-of select="$id17"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id17"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous19.create(this, </xsl:text><xsl:value-of select="$id18"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id18"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous20.create(this, </xsl:text><xsl:value-of select="$id19"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id19"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous21.create(this, </xsl:text><xsl:value-of select="$id20"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id20"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous22.create(this, </xsl:text><xsl:value-of select="$id21"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id21"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous23.create(this, </xsl:text><xsl:value-of select="$id22"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id22"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous24.create(this, </xsl:text><xsl:value-of select="$id23"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id23"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous25.create(this, </xsl:text><xsl:value-of select="$id24"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id24"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous26.create(this, </xsl:text><xsl:value-of select="$id25"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id25"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>);
            _ = Inheritance.call(Inheritance.fieldPointer(this.gdNodes.?, "runnableList").*.?, "add", .{ Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*)] });
            const NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous28.create(this, </xsl:text><xsl:value-of select="$id26"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id26"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous29.create(this, </xsl:text><xsl:value-of select="$id27"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id27"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>);
            _ = Inheritance.call(Inheritance.fieldPointer(this.gdNodes.?, "runnableList").*.?, "add", .{ Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*)] });
            const NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous31.create(this, </xsl:text><xsl:value-of select="$id28"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id28"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous32.create(this, </xsl:text><xsl:value-of select="$id29"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id29"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>);
            _ = Inheritance.call(Inheritance.fieldPointer(this.gdNodes.?, "runnableList").*.?, "add", .{ Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*)] });
            const NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous34.create(this, </xsl:text><xsl:value-of select="$id30"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id30"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous35.create(this, </xsl:text><xsl:value-of select="$id31"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id31"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous38.create(this, </xsl:text><xsl:value-of select="$id32"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id32"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous39.create(this, </xsl:text><xsl:value-of select="$id33"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id33"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous42.create(this, </xsl:text><xsl:value-of select="$id34"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id34"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous43.create(this, </xsl:text><xsl:value-of select="$id35"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id35"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous46.create(this, </xsl:text><xsl:value-of select="$id36"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id36"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous47.create(this, </xsl:text><xsl:value-of select="$id37"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id37"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous48.create(this, </xsl:text><xsl:value-of select="$id38"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id38"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous49.create(this, </xsl:text><xsl:value-of select="$id39"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id39"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous50.create(this, </xsl:text><xsl:value-of select="$id40"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id40"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous51.create(this, </xsl:text><xsl:value-of select="$id41"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id41"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous52.create(this, </xsl:text><xsl:value-of select="$id42"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id42"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous53.create(this, </xsl:text><xsl:value-of select="$id43"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id43"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous54.create(this, </xsl:text><xsl:value-of select="$id44"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id44"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous55.create(this, </xsl:text><xsl:value-of select="$id45"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id45"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous56.create(this, </xsl:text><xsl:value-of select="$id46"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id46"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous57.create(this, </xsl:text><xsl:value-of select="$id47"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id47"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous58.create(this, </xsl:text><xsl:value-of select="$id48"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id48"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous59.create(this, </xsl:text><xsl:value-of select="$id49"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id49"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous60.create(this, </xsl:text><xsl:value-of select="$id50"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id50"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>);
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "EXCEPTION").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        Inheritance.bindOverrides(this);
    }

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$1";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gameGlobalsFactory: ?*GameGlobalsFactory = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.fieldPointer(jself.gameGlobalsFactory.?, "newCanvas").*) {
                        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                        return true;
                    }
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$2";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "invader1Count").*, 9)) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "invader1Count").*, 9)) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$3";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "invader1Count").*, 9)) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "invader1Count").*, 9)) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous4 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$4";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[4])"/><xsl:text> - </xsl:text><xsl:value-of select="$id3"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,=,-1,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    if (Inheritance.fieldPointer(jself.gameGlobals.?, "controlsTimeoutTime").* == -1) {
                        result = true;
                    } else {
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processIndex(jself: *Self1, index: i32) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processIndexStats", .{ index });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous5 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$5";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[5])"/><xsl:text> - </xsl:text><xsl:value-of select="$id4"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.gameGlobals.?, "controlsTimeoutTime").*, Inheritance.arithmetic(.subtract, Inheritance.fieldPointer(jself.gameTickTimeDelayHelper.?, "startTime").*, 3000))) {
                        result = true;
                    } else {
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processIndex(jself: *Self1, index: i32) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processIndexStats", .{ index });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous6 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$6";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        resources: ?*GD0SpecialAnimationGDResources = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text>: ?*String = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.resources = Inheritance.upcast(?*GD0SpecialAnimationGDResources, GD0SpecialAnimationGDResources.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id51"/><xsl:text> position=7 type=BuiltinCommonInstructions::Standard disable=");
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[6])"/><xsl:text> - </xsl:text><xsl:value-of select="$id5"/><xsl:text> type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    Inheritance.fieldPointer(Inheritance.fieldPointer(jself.globals.?, "InvaderTimerTimeDelayHelper").*.?, "delay").* = Inheritance.number(i32, (Inheritance.divide(Inheritance.arithmetic(.multiply, 1000, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "delayNominator").* })), Inheritance.call(jself.gdUtil.?, "GlobalVariable", .{ Inheritance.fieldPointer(jself.gameGlobals.?, "defaultDenominator").* }))));
                    if (Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "InvaderTimerTimeDelayHelper").*.?, "isTime", .{ Inheritance.fieldPointer(jself.gameTickTimeDelayHelper.?, "startTime").* })) {
                        return true;
                    } else {
                        return false;
                    }
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous7 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$7";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[7])"/><xsl:text> - </xsl:text><xsl:value-of select="$id6"/><xsl:text> type=BuiltinCommonInstructions::And parameters=");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = true;
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)].?, "process", .{  })) {
                        result = false;
                    }
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)].?, "process", .{  })) {
                        result = false;
                    }
                    if (result) {
                        _ = Inheritance.call(self, "processSub", .{  });
                    }
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    var result: bool = true;
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                        result = false;
                    }
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                        result = false;
                    }
                    if (result) {
                        _ = Inheritance.call(self, "processMotionSub", .{ motionGestureEvent, lastMotionGestureInput });
                    }
                    return result;
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    var result: bool = true;
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                        result = false;
                    }
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                        result = false;
                    }
                    if (result) {
                        _ = Inheritance.call(self, "processArraySub", .{ gameLayerArray });
                    }
                    return result;
                }
                

                // throws Exception
                pub fn processSub(jself: *Self1) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)].?, "processCreate", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>").*)].?, "process", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)].?, "processEnd", .{  });
                }
                

                // throws Exception
                pub fn processMotionSub(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)].?, "processCreate", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)].?, "processEnd", .{  });
                }
                

                // throws Exception
                pub fn processArraySub(jself: *Self1, gameLayerArray: []?*GDGameLayer) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").* });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)].?, "processEnd", .{  });
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous8 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$8";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[8])"/><xsl:text> - </xsl:text><xsl:value-of select="$id7"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "bombCount").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "BOMB_MAX").* }))) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        const Invader1GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, gameLayerArray[@intCast(4)]);
                        const Invader1: ?*Invader1 = Inheritance.upcast(?*Invader1, Inheritance.cast(?*Invader1, Inheritance.fieldPointer(Invader1GDGameLayer.?, "gdObject").*)); _ = Invader1;
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "bombCount").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "BOMB_MAX").* }))) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous9 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$9";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[9])"/><xsl:text> - </xsl:text><xsl:value-of select="$id8"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "randomValue").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "bombFrequency").* }))) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        const Invader1GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, gameLayerArray[@intCast(4)]);
                        const Invader1: ?*Invader1 = Inheritance.upcast(?*Invader1, Inheritance.cast(?*Invader1, Inheritance.fieldPointer(Invader1GDGameLayer.?, "gdObject").*)); _ = Invader1;
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "randomValue").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "bombFrequency").* }))) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous10 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$10";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[10])"/><xsl:text> - </xsl:text><xsl:value-of select="$id9"/><xsl:text> type=BuiltinCommonInstructions::And parameters=");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = true;
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)].?, "process", .{  })) {
                        result = false;
                    }
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)].?, "process", .{  })) {
                        result = false;
                    }
                    if (result) {
                        _ = Inheritance.call(self, "processSub", .{  });
                    }
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    var result: bool = true;
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                        result = false;
                    }
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                        result = false;
                    }
                    if (result) {
                        _ = Inheritance.call(self, "processMotionSub", .{ motionGestureEvent, lastMotionGestureInput });
                    }
                    return result;
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    var result: bool = true;
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                        result = false;
                    }
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                        result = false;
                    }
                    if (result) {
                        _ = Inheritance.call(self, "processArraySub", .{ gameLayerArray });
                    }
                    return result;
                }
                

                // throws Exception
                pub fn processSub(jself: *Self1) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)].?, "processCreate", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*)].?, "process", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)].?, "processEnd", .{  });
                }
                

                // throws Exception
                pub fn processMotionSub(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)].?, "processCreate", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)].?, "processEnd", .{  });
                }
                

                // throws Exception
                pub fn processArraySub(jself: *Self1, gameLayerArray: []?*GDGameLayer) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").* });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)].?, "processEnd", .{  });
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous11 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$11";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[11])"/><xsl:text> - </xsl:text><xsl:value-of select="$id10"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "bombCount").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "BOMB_MAX").* }))) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        const Invader2GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, gameLayerArray[@intCast(5)]);
                        const Invader2: ?*Invader2 = Inheritance.upcast(?*Invader2, Inheritance.cast(?*Invader2, Inheritance.fieldPointer(Invader2GDGameLayer.?, "gdObject").*)); _ = Invader2;
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "bombCount").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "BOMB_MAX").* }))) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous12 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$12";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[12])"/><xsl:text> - </xsl:text><xsl:value-of select="$id11"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "randomValue").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "bombFrequency").* }))) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        const Invader2GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, gameLayerArray[@intCast(5)]);
                        const Invader2: ?*Invader2 = Inheritance.upcast(?*Invader2, Inheritance.cast(?*Invader2, Inheritance.fieldPointer(Invader2GDGameLayer.?, "gdObject").*)); _ = Invader2;
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "randomValue").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "bombFrequency").* }))) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous13 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$13";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[13])"/><xsl:text> - </xsl:text><xsl:value-of select="$id12"/><xsl:text> type=BuiltinCommonInstructions::And parameters=");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = true;
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)].?, "process", .{  })) {
                        result = false;
                    }
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)].?, "process", .{  })) {
                        result = false;
                    }
                    if (result) {
                        _ = Inheritance.call(self, "processSub", .{  });
                    }
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    var result: bool = true;
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                        result = false;
                    }
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                        result = false;
                    }
                    if (result) {
                        _ = Inheritance.call(self, "processMotionSub", .{ motionGestureEvent, lastMotionGestureInput });
                    }
                    return result;
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    var result: bool = true;
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                        result = false;
                    }
                    if (!Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                        result = false;
                    }
                    if (result) {
                        _ = Inheritance.call(self, "processArraySub", .{ gameLayerArray });
                    }
                    return result;
                }
                

                // throws Exception
                pub fn processSub(jself: *Self1) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)].?, "processCreate", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)].?, "process", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)].?, "process", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)].?, "processEnd", .{  });
                }
                

                // throws Exception
                pub fn processMotionSub(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)].?, "processCreate", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)].?, "processEnd", .{  });
                }
                

                // throws Exception
                pub fn processArraySub(jself: *Self1, gameLayerArray: []?*GDGameLayer) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").* });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)].?, "processEnd", .{  });
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous14 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$14";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[14])"/><xsl:text> - </xsl:text><xsl:value-of select="$id13"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "bombCount").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "BOMB_MAX").* }))) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        const Invader3GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, gameLayerArray[@intCast(6)]);
                        const Invader3: ?*Invader3 = Inheritance.upcast(?*Invader3, Inheritance.cast(?*Invader3, Inheritance.fieldPointer(Invader3GDGameLayer.?, "gdObject").*)); _ = Invader3;
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "bombCount").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "BOMB_MAX").* }))) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous15 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$15";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[15])"/><xsl:text> - </xsl:text><xsl:value-of select="$id14"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "randomValue").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "bombFrequency").* }))) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        const Invader3GDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, gameLayerArray[@intCast(6)]);
                        const Invader3: ?*Invader3 = Inheritance.upcast(?*Invader3, Inheritance.cast(?*Invader3, Inheritance.fieldPointer(Invader3GDGameLayer.?, "gdObject").*)); _ = Invader3;
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "randomValue").*, Inheritance.call(jself.gdUtil.?, "Variable", .{ Inheritance.fieldPointer(jself.globals.?, "bombFrequency").* }))) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous16 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$16";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[16])"/><xsl:text> - </xsl:text><xsl:value-of select="$id15"/><xsl:text> type=PosX parameters=Enemy,&lt;,60,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        const EnemyGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, gameLayerArray[@intCast(0)]);
                        const Enemy: ?*Enemy = Inheritance.upcast(?*Enemy, Inheritance.cast(?*Enemy, Inheritance.fieldPointer(EnemyGDGameLayer.?, "gdObject").*)); _ = Enemy;
                        if (Inheritance.arithmetic(.less, Inheritance.call(EnemyGDGameLayer.?, "getXP", .{  }), 60)) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous17 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$17";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[17])"/><xsl:text> - </xsl:text><xsl:value-of select="$id16"/><xsl:text> type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.number(f64, Inheritance.fieldPointer(jself.globals.?, "delayNominator").*) &gt; 0.1) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        const EnemyGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, gameLayerArray[@intCast(0)]);
                        const Enemy: ?*Enemy = Inheritance.upcast(?*Enemy, Inheritance.cast(?*Enemy, Inheritance.fieldPointer(EnemyGDGameLayer.?, "gdObject").*)); _ = Enemy;
                        if (Inheritance.number(f64, Inheritance.fieldPointer(jself.globals.?, "delayNominator").*) &gt; 0.1) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous18 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$18";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[18])"/><xsl:text> - </xsl:text><xsl:value-of select="$id17"/><xsl:text> type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        const EnemyGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, gameLayerArray[@intCast(0)]);
                        const Enemy: ?*Enemy = Inheritance.upcast(?*Enemy, Inheritance.cast(?*Enemy, Inheritance.fieldPointer(EnemyGDGameLayer.?, "gdObject").*)); _ = Enemy;
                        if (Inheritance.arithmetic(.greater, Inheritance.call(EnemyGDGameLayer.?, "getXP", .{  }), Inheritance.call(jself.gdUtil.?, "SceneWindowWidth", .{  }))) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous19 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$19";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[19])"/><xsl:text> - </xsl:text><xsl:value-of select="$id18"/><xsl:text> type=CollisionNP parameters=Enemy,Base,,,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const EnemySize2: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "size", .{  });
                    {
                        var EnemyIndex2: i32 = 0;
                        while (EnemyIndex2 &lt; EnemySize2) : (EnemyIndex2 += 1) {
                        const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "get", .{ EnemyIndex2 }))));
                        const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BaseGDGameLayerList").*);
                        var index2: i32 = 0;
                        while (index2 &lt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                            const initialSize2: i32 = Inheritance.call(gdGameLayerList2.?, "size", .{  });
                            const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index2 })));
                            var index: i32 = 0;
                            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                                const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                                if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                                    if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                        return result;
                                    }
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)]), gameLayer);
                                    result = true;
                                }
                                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                    index -= 1;
                                }
                                index += 1;
                            }
                            if (initialSize2 &gt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                                index2 -= 1;
                            }
                            index2 += 1;
                        }
                        }
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processIndex(jself: *Self1, index3: i32) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const EnemySize2: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "size", .{  });
                    {
                        var EnemyIndex2: i32 = 0;
                        while (EnemyIndex2 &lt; EnemySize2) : (EnemyIndex2 += 1) {
                        const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "get", .{ EnemyIndex2 }))));
                        const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BaseGDGameLayerList").*);
                        const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index3 })));
                        var index: i32 = 0;
                        while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                            const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                            if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                                if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                    return result;
                                }
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)]), gameLayer);
                                result = true;
                            }
                            if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                index -= 1;
                            }
                            index += 1;
                        }
                        }
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    var result: bool = false;
                    { // try
                        const BaseGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BaseGDGameLayerList").*);
                        if (Inheritance.call(BaseGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const BaseGDGameLayer25: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(BaseGDGameLayerList.?, "get", .{ 0 })));
                        const Base25: ?*Base = Inheritance.upcast(?*Base, Inheritance.cast(?*Base, Inheritance.fieldPointer(BaseGDGameLayer25.?, "gdObject").*)); _ = Base25;
                        const sizeG: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "size", .{  });
                        {
                            var indexG: i32 = 0;
                            while (indexG &lt; sizeG) : (indexG += 1) {
                            const EnemyGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "get", .{ indexG })));
                            if (Inheritance.call(EnemyGDGameLayerList.?, "size", .{  }) == 0) {
                                return false;
                            }
                            const EnemyGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(EnemyGDGameLayerList.?, "get", .{ 0 })));
                            const Enemy: ?*Enemy = Inheritance.upcast(?*Enemy, Inheritance.cast(?*Enemy, Inheritance.fieldPointer(EnemyGDGameLayer.?, "gdObject").*)); _ = Enemy;
                            if (Inheritance.call(Inheritance.call(BaseGDGameLayer25.?, "getCollidableInferface", .{  }).?, "isCollision", .{ BaseGDGameLayer25, EnemyGDGameLayer })) {
                                if (Inheritance.call(BaseGDGameLayer25.?, "isDestroyed", .{  })) {
                                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>, String.literal(" GD Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                    return result;
                                }
                                gameLayerArray[@intCast(0)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(0)]), EnemyGDGameLayer);
                                gameLayerArray[@intCast(44)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(44)]), BaseGDGameLayer25);
                                result = true;
                            }
                            }
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return result;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous20 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$20";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[20])"/><xsl:text> - </xsl:text><xsl:value-of select="$id19"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,3,: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "enemyCount").*, 3)) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "enemyCount").*, 3)) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous21 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$21";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[21])"/><xsl:text> - </xsl:text><xsl:value-of select="$id20"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,7,: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "enemyCount").*, 7)) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "enemyCount").*, 7)) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous22 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$22";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[22])"/><xsl:text> - </xsl:text><xsl:value-of select="$id21"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,12,: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "enemyCount").*, 12)) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "enemyCount").*, 12)) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous23 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$23";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[23])"/><xsl:text> - </xsl:text><xsl:value-of select="$id22"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,18,: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "enemyCount").*, 18)) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "enemyCount").*, 18)) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous24 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$24";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[24])"/><xsl:text> - </xsl:text><xsl:value-of select="$id23"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,23,: ");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "enemyCount").*, 23)) {
                        _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                        return true;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        if (Inheritance.arithmetic(.less, Inheritance.fieldPointer(jself.globals.?, "enemyCount").*, 23)) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous25 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$25";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>: ?*String = null,
        released: bool = false,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[25])"/><xsl:text> - </xsl:text><xsl:value-of select="$id24"/><xsl:text> type=SourisBouton parameters=,Left,");
            this.released = true;
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>").*)].?, "process", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)].?, "process", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>").*)].?, "process", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>").*)].?, "process", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>").*)].?, "process", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>").*)].?, "process", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>").*)].?, "process", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>").*)].?, "process", .{  });
                    return true;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    if (Object.same(Inheritance.call(motionGestureEvent.?, "getMotionGesture", .{  }), Inheritance.fieldPointer(jself.touchMotionGestureFactory.?, "RELEASED").*)) {
                        jself.released = true;
                        return false;
                    }
                    if (Object.same(Inheritance.call(motionGestureEvent.?, "getMotionGesture", .{  }), Inheritance.fieldPointer(jself.touchMotionGestureFactory.?, "PRESSED").*)) {
                        jself.released = false;
                    }
                    if (jself.released) {
                        return false;
                    }
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    return true;
                }
                

                // throws Exception
                pub fn processReleased(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(self, "processReleasedStats", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>").*)].?, "processReleased", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)].?, "processReleased", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>").*)].?, "processReleased", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>").*)].?, "processReleased", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>").*)].?, "processReleased", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>").*)].?, "processReleased", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>").*)].?, "processReleased", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>").*)].?, "processReleased", .{  });
                    return true;
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gameLayerArray;
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous26 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$26";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
        rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>: ?*String = null,
        runnable: ?*Runnable = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
            this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id25"/><xsl:text> type=SourisSurObjet parameters=Left,,yes,,");
            this.runnable = Inheritance.upcast(?*Runnable, Inheritance.upcast(?*ABRunnable, Anonymous27.create(this)));
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    Inheritance.fieldPointer(self, "currentRunnable").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "currentRunnable").*), jself.runnable);
                    return true;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    const size: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "LeftGDGameLayerList").*.?, "size", .{  });
                    var gameLayer: ?*GDGameLayer = null;
                    {
                        var index: i32 = 0;
                        while (index &lt; size) : (index += 1) {
                        gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "LeftGDGameLayerList").*.?, "get", .{ index })));
                        const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(motionGestureEvent.?, "getCurrentPoint", .{  }));
                        if (Inheritance.call(jself.rectangleCollisionUtil.?, "isInside", .{ Inheritance.call(gameLayer.?, "getXP", .{  }), Inheritance.arithmetic(.subtract, Inheritance.call(gameLayer.?, "getYP", .{  }), 2), Inheritance.call(gameLayer.?, "getX2", .{  }), Inheritance.call(gameLayer.?, "getY2", .{  }) + 2, Inheritance.call(point.?, "getX", .{  }), Inheritance.call(point.?, "getY", .{  }) })) {
                            if (Object.same(lastMotionGestureInput, Inheritance.fieldPointer(jself.touchMotionGestureFactory.?, "PRESSED").*)) {
                                return Inheritance.call(self, "process", .{  });
                            } else if (Object.same(lastMotionGestureInput, Inheritance.fieldPointer(jself.touchMotionGestureFactory.?, "RELEASED").*)) {
                                _ = Inheritance.call(self, "processReleased", .{  });
                            }
                        } else {
                            _ = Inheritance.call(self, "processReleased", .{  });
                        }
                        }
                    }
                    return false;
                }
                

                // throws Exception
                pub fn processReleased(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
                    if (!Object.same(Inheritance.fieldPointer(self, "currentRunnable").*, NullRunnable.getInstance())) {
                        Inheritance.fieldPointer(self, "currentRunnable").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "currentRunnable").*), NullRunnable.getInstance());
                        _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>").*)].?, "processReleased", .{  });
                    } else {
                    }
                    return true;
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new ABRunnable() { ... }
    pub const Anonymous27 = struct {
        const Self2 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$27";
        base: ABRunnable = undefined,
        jouter: ?*Self = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        logUtil: ?*LogUtil = null,
        commonStrings: ?*CommonStrings = null,
        gdNodeStatsFactory: ?*BaseGDNodeStats = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,

        pub fn create(jouter: ?*Self) *Self2 {
            const this = allocator.create(Self2) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create", .{ });
            const self = jouter.?;
            _ = &amp;self;
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
            this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
                    

                    pub fn run(jself: *Self2) void {
                        const self = jself.jouter.?;
                        _ = &amp;self;
                        _ = &amp;jself;
                        { // try
                            _ = Inheritance.call(jself.gdNodeStatsFactory.?, "push", .{ 0, </xsl:text><xsl:value-of select="$id25"/><xsl:text> });
                            _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>").*)].?, "process", .{  });
                            _ = Inheritance.call(jself.gdNodeStatsFactory.?, "push", .{ 1, </xsl:text><xsl:value-of select="$id25"/><xsl:text> });
                        }
                        // catch (Exception e):
//                             _ = Inheritance.call(jself.logUtil.?, "put", .{ String.plus(Inheritance.fieldPointer(jself.commonStrings.?, "EXCEPTION_LABEL").*, String.literal("Runnable")), self, Inheritance.fieldPointer(jself.commonStrings.?, "RUN").*, e });
                    }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous28 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$28";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[27])"/><xsl:text> - </xsl:text><xsl:value-of select="$id26"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    const size: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*.?, "size", .{  });
                    var ShipGDGameLayer: ?*GDGameLayer = null;
                    var Ship: ?*GDObject = null;
                    {
                        var index: i32 = 0;
                        while (index &lt; size) : (index += 1) {
                        ShipGDGameLayer = Inheritance.upcast(@TypeOf(ShipGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*.?, "get", .{ index })));
                        Ship = Inheritance.upcast(@TypeOf(Ship), Inheritance.fieldPointer(ShipGDGameLayer.?, "gdObject").*);
                        if (Inheritance.arithmetic(.greater, Inheritance.call(ShipGDGameLayer.?, "getXP", .{  }), 50)) {
                            return true;
                        }
                        }
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        if (true) {
                            std.debug.panic("{any}", .{error.RuntimeException});
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous29 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$29";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
        rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>: ?*String = null,
        runnable: ?*Runnable = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
            this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[28])"/><xsl:text> - </xsl:text><xsl:value-of select="$id27"/><xsl:text> type=SourisSurObjet parameters=Right,,yes,,");
            this.runnable = Inheritance.upcast(?*Runnable, Inheritance.upcast(?*ABRunnable, Anonymous30.create(this)));
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    Inheritance.fieldPointer(self, "currentRunnable").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "currentRunnable").*), jself.runnable);
                    return true;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    const size: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "RightGDGameLayerList").*.?, "size", .{  });
                    var gameLayer: ?*GDGameLayer = null;
                    {
                        var index: i32 = 0;
                        while (index &lt; size) : (index += 1) {
                        gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "RightGDGameLayerList").*.?, "get", .{ index })));
                        const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(motionGestureEvent.?, "getCurrentPoint", .{  }));
                        if (Inheritance.call(jself.rectangleCollisionUtil.?, "isInside", .{ Inheritance.call(gameLayer.?, "getXP", .{  }), Inheritance.arithmetic(.subtract, Inheritance.call(gameLayer.?, "getYP", .{  }), 2), Inheritance.call(gameLayer.?, "getX2", .{  }), Inheritance.call(gameLayer.?, "getY2", .{  }) + 2, Inheritance.call(point.?, "getX", .{  }), Inheritance.call(point.?, "getY", .{  }) })) {
                            if (Object.same(lastMotionGestureInput, Inheritance.fieldPointer(jself.touchMotionGestureFactory.?, "PRESSED").*)) {
                                return Inheritance.call(self, "process", .{  });
                            } else if (Object.same(lastMotionGestureInput, Inheritance.fieldPointer(jself.touchMotionGestureFactory.?, "RELEASED").*)) {
                                _ = Inheritance.call(self, "processReleased", .{  });
                            }
                        } else {
                            _ = Inheritance.call(self, "processReleased", .{  });
                        }
                        }
                    }
                    return false;
                }
                

                // throws Exception
                pub fn processReleased(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
                    if (!Object.same(Inheritance.fieldPointer(self, "currentRunnable").*, NullRunnable.getInstance())) {
                        Inheritance.fieldPointer(self, "currentRunnable").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "currentRunnable").*), NullRunnable.getInstance());
                        _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>").*)].?, "processReleased", .{  });
                    } else {
                    }
                    return true;
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new ABRunnable() { ... }
    pub const Anonymous30 = struct {
        const Self2 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$30";
        base: ABRunnable = undefined,
        jouter: ?*Self = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        logUtil: ?*LogUtil = null,
        commonStrings: ?*CommonStrings = null,
        gdNodeStatsFactory: ?*BaseGDNodeStats = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,

        pub fn create(jouter: ?*Self) *Self2 {
            const this = allocator.create(Self2) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create", .{ });
            const self = jouter.?;
            _ = &amp;self;
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
            this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
                    

                    pub fn run(jself: *Self2) void {
                        const self = jself.jouter.?;
                        _ = &amp;self;
                        _ = &amp;jself;
                        { // try
                            _ = Inheritance.call(jself.gdNodeStatsFactory.?, "push", .{ 0, </xsl:text><xsl:value-of select="$id27"/><xsl:text> });
                            _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>").*)].?, "process", .{  });
                            _ = Inheritance.call(jself.gdNodeStatsFactory.?, "push", .{ 1, </xsl:text><xsl:value-of select="$id27"/><xsl:text> });
                        }
                        // catch (Exception e):
//                             _ = Inheritance.call(jself.logUtil.?, "put", .{ String.plus(Inheritance.fieldPointer(jself.commonStrings.?, "EXCEPTION_LABEL").*, String.literal("Runnable")), self, Inheritance.fieldPointer(jself.commonStrings.?, "RUN").*, e });
                    }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous31 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$31";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[29])"/><xsl:text> - </xsl:text><xsl:value-of select="$id28"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    const size: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*.?, "size", .{  });
                    var ShipGDGameLayer: ?*GDGameLayer = null;
                    var Ship: ?*GDObject = null;
                    {
                        var index: i32 = 0;
                        while (index &lt; size) : (index += 1) {
                        ShipGDGameLayer = Inheritance.upcast(@TypeOf(ShipGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*.?, "get", .{ index })));
                        Ship = Inheritance.upcast(@TypeOf(Ship), Inheritance.fieldPointer(ShipGDGameLayer.?, "gdObject").*);
                        if (Inheritance.arithmetic(.less, Inheritance.call(ShipGDGameLayer.?, "getXP", .{  }), Inheritance.call(jself.gdUtil.?, "SceneWindowWidth", .{  }))) {
                            return true;
                        }
                        }
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        if (true) {
                            std.debug.panic("{any}", .{error.RuntimeException});
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous32 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$32";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
        rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>: ?*String = null,
        runnable: ?*Runnable = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
            this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[30])"/><xsl:text> - </xsl:text><xsl:value-of select="$id29"/><xsl:text> type=SourisSurObjet parameters=Fire,,yes,,");
            this.runnable = Inheritance.upcast(?*Runnable, Inheritance.upcast(?*ABRunnable, Anonymous33.create(this)));
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    Inheritance.fieldPointer(self, "currentRunnable").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "currentRunnable").*), jself.runnable);
                    return true;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    const size: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "FireGDGameLayerList").*.?, "size", .{  });
                    var gameLayer: ?*GDGameLayer = null;
                    {
                        var index: i32 = 0;
                        while (index &lt; size) : (index += 1) {
                        gameLayer = Inheritance.upcast(@TypeOf(gameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "FireGDGameLayerList").*.?, "get", .{ index })));
                        const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.call(motionGestureEvent.?, "getCurrentPoint", .{  }));
                        if (Inheritance.call(jself.rectangleCollisionUtil.?, "isInside", .{ Inheritance.call(gameLayer.?, "getXP", .{  }), Inheritance.arithmetic(.subtract, Inheritance.call(gameLayer.?, "getYP", .{  }), 2), Inheritance.call(gameLayer.?, "getX2", .{  }), Inheritance.call(gameLayer.?, "getY2", .{  }) + 2, Inheritance.call(point.?, "getX", .{  }), Inheritance.call(point.?, "getY", .{  }) })) {
                            if (Object.same(lastMotionGestureInput, Inheritance.fieldPointer(jself.touchMotionGestureFactory.?, "PRESSED").*)) {
                                return Inheritance.call(self, "process", .{  });
                            } else if (Object.same(lastMotionGestureInput, Inheritance.fieldPointer(jself.touchMotionGestureFactory.?, "RELEASED").*)) {
                                _ = Inheritance.call(self, "processReleased", .{  });
                            }
                        } else {
                            _ = Inheritance.call(self, "processReleased", .{  });
                        }
                        }
                    }
                    return false;
                }
                

                // throws Exception
                pub fn processReleased(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
                    if (!Object.same(Inheritance.fieldPointer(self, "currentRunnable").*, NullRunnable.getInstance())) {
                        Inheritance.fieldPointer(self, "currentRunnable").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "currentRunnable").*), NullRunnable.getInstance());
                        _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*)].?, "processReleased", .{  });
                    } else {
                    }
                    return true;
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new ABRunnable() { ... }
    pub const Anonymous33 = struct {
        const Self2 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$33";
        base: ABRunnable = undefined,
        jouter: ?*Self = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        logUtil: ?*LogUtil = null,
        commonStrings: ?*CommonStrings = null,
        gdNodeStatsFactory: ?*BaseGDNodeStats = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,

        pub fn create(jouter: ?*Self) *Self2 {
            const this = allocator.create(Self2) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create", .{ });
            const self = jouter.?;
            _ = &amp;self;
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
            this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
                    

                    pub fn run(jself: *Self2) void {
                        const self = jself.jouter.?;
                        _ = &amp;self;
                        _ = &amp;jself;
                        { // try
                            _ = Inheritance.call(jself.gdNodeStatsFactory.?, "push", .{ 0, </xsl:text><xsl:value-of select="$id29"/><xsl:text> });
                            _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*)].?, "process", .{  });
                            _ = Inheritance.call(jself.gdNodeStatsFactory.?, "push", .{ 1, </xsl:text><xsl:value-of select="$id29"/><xsl:text> });
                        }
                        // catch (Exception e):
//                             _ = Inheritance.call(jself.logUtil.?, "put", .{ String.plus(Inheritance.fieldPointer(jself.commonStrings.?, "EXCEPTION_LABEL").*, String.literal("Runnable")), self, Inheritance.fieldPointer(jself.commonStrings.?, "RUN").*, e });
                    }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous34 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$34";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        groupLayerManagerListener: ?*GroupLayerManagerListener = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.groupLayerManagerListener = Inheritance.upcast(?*GroupLayerManagerListener, GroupLayerManagerListener.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[31])"/><xsl:text> - </xsl:text><xsl:value-of select="$id30"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    const result: bool = Inheritance.call(self, "processC", .{  });
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                // throws Exception
                pub fn processC(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const size: i32 = Inheritance.call(jself.groupLayerManagerListener.?, "getGroupSize", .{ Inheritance.fieldPointer(jself.globals.?, "BulletGroupInterface").* });
                    if (size &lt; 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous35 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$35";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[32])"/><xsl:text> - </xsl:text><xsl:value-of select="$id31"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                    Inheritance.fieldPointer(self.globals.?, "inputProcessorArray").*[@intCast(Inheritance.Declaring(Canvas, "LEFT").LEFT)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "inputProcessorArray").*[@intCast(Inheritance.Declaring(Canvas, "LEFT").LEFT)]), Inheritance.upcast(?*GDRGameInputProcessor, Anonymous36.create(self)));
                    const size: i32 = Inheritance.fieldPointer(InputFactory.getInstance().?, "MAX").*;
                    {
                        var index: i32 = 0;
                        while (index &lt; size) : (index += 1) {
                        if (index != (jclinit_N127555: { Inheritance.clinit(Canvas); break :jclinit_N127555 Inheritance.Declaring(Canvas, "LEFT").LEFT; })) {
                            Inheritance.fieldPointer(self.globals.?, "unmappedInputProcessorArray").*[@intCast(index)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "unmappedInputProcessorArray").*[@intCast(index)]), Inheritance.upcast(?*GameInputProcessor, Anonymous37.create(self)));
                        }
                        }
                    }
                    Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*)]), Inheritance.callStatic(GDNode, "create1", .{ </xsl:text><xsl:value-of select="$id31"/><xsl:text> }));
                    return true;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDRGameInputProcessor() { ... }
    pub const Anonymous36 = struct {
        const Self2 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$36";
        base: GDRGameInputProcessor = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        hasPressed: bool = false,

        pub fn create(jouter: ?*Self) *Self2 {
            const this = allocator.create(Self2) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create", .{ });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.hasPressed = false;
            Inheritance.bindOverrides(this);
            return this;
        }
                        

                        // throws Exception
                        pub fn processEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                            const self = jself.jouter.?;
                            _ = &amp;self;
                            _ = &amp;jself;
                            _ = Inheritance.call(Inheritance.fieldPointer(self, "releasedGameInputProcessor").*.?, "processEvent", .{ allbinaryLayerManager, gameKeyEvent });
                            _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*)].?, "process", .{  });
                        }
                        

                        // throws Exception
                        pub fn processReleasedEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                            const self = jself.jouter.?;
                            _ = &amp;self;
                            _ = &amp;jself;
                            _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*)].?, "processReleased", .{  });
                            _ = Inheritance.call(Inheritance.fieldPointer(self, "releasedGameInputProcessor").*.?, "processReleasedEvent", .{ allbinaryLayerManager, gameKeyEvent });
                        }
    };

    // Java anonymous class body: new GameInputProcessor() { ... }
    pub const Anonymous37 = struct {
        const Self2 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$37";
        base: GameInputProcessor = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        hasPressed: bool = false,

        pub fn create(jouter: ?*Self) *Self2 {
            const this = allocator.create(Self2) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create", .{ });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.hasPressed = false;
            Inheritance.bindOverrides(this);
            return this;
        }
                                

                                // throws Exception
                                pub fn processEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = gameKeyEvent;
                                    _ = &amp;self;
                                }
                                

                                // throws Exception
                                pub fn processReleasedEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = gameKeyEvent;
                                    _ = &amp;self;
                                }
                                

                                // throws Exception
                                pub fn process(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, keyAsInteger: ?*Integer) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = keyAsInteger;
                                    _ = &amp;self;
                                }
                                

                                // throws Exception
                                pub fn processReleased(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, keyAsInteger: ?*Integer) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = keyAsInteger;
                                    _ = &amp;self;
                                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous38 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$38";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[33])"/><xsl:text> - </xsl:text><xsl:value-of select="$id32"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    const size: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*.?, "size", .{  });
                    var ShipGDGameLayer: ?*GDGameLayer = null;
                    var Ship: ?*GDObject = null;
                    {
                        var index: i32 = 0;
                        while (index &lt; size) : (index += 1) {
                        ShipGDGameLayer = Inheritance.upcast(@TypeOf(ShipGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*.?, "get", .{ index })));
                        Ship = Inheritance.upcast(@TypeOf(Ship), Inheritance.fieldPointer(ShipGDGameLayer.?, "gdObject").*);
                        if (Inheritance.arithmetic(.greater, Inheritance.call(ShipGDGameLayer.?, "getXP", .{  }), 50)) {
                            return true;
                        }
                        }
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        if (true) {
                            std.debug.panic("{any}", .{error.RuntimeException});
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous39 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$39";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[34])"/><xsl:text> - </xsl:text><xsl:value-of select="$id33"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                    Inheritance.fieldPointer(self.globals.?, "inputProcessorArray").*[@intCast(Inheritance.Declaring(Canvas, "RIGHT").RIGHT)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "inputProcessorArray").*[@intCast(Inheritance.Declaring(Canvas, "RIGHT").RIGHT)]), Inheritance.upcast(?*GDRGameInputProcessor, Anonymous40.create(self)));
                    const size: i32 = Inheritance.fieldPointer(InputFactory.getInstance().?, "MAX").*;
                    {
                        var index: i32 = 0;
                        while (index &lt; size) : (index += 1) {
                        if (index != (jclinit_N131844: { Inheritance.clinit(Canvas); break :jclinit_N131844 Inheritance.Declaring(Canvas, "RIGHT").RIGHT; })) {
                            Inheritance.fieldPointer(self.globals.?, "unmappedInputProcessorArray").*[@intCast(index)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "unmappedInputProcessorArray").*[@intCast(index)]), Inheritance.upcast(?*GameInputProcessor, Anonymous41.create(self)));
                        }
                        }
                    }
                    Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)]), Inheritance.callStatic(GDNode, "create1", .{ </xsl:text><xsl:value-of select="$id33"/><xsl:text> }));
                    return true;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDRGameInputProcessor() { ... }
    pub const Anonymous40 = struct {
        const Self2 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$40";
        base: GDRGameInputProcessor = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        hasPressed: bool = false,

        pub fn create(jouter: ?*Self) *Self2 {
            const this = allocator.create(Self2) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create", .{ });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.hasPressed = false;
            Inheritance.bindOverrides(this);
            return this;
        }
                        

                        // throws Exception
                        pub fn processEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                            const self = jself.jouter.?;
                            _ = &amp;self;
                            _ = &amp;jself;
                            _ = Inheritance.call(Inheritance.fieldPointer(self, "releasedGameInputProcessor").*.?, "processEvent", .{ allbinaryLayerManager, gameKeyEvent });
                            _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*)].?, "process", .{  });
                        }
                        

                        // throws Exception
                        pub fn processReleasedEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                            const self = jself.jouter.?;
                            _ = &amp;self;
                            _ = &amp;jself;
                            _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*)].?, "processReleased", .{  });
                            _ = Inheritance.call(Inheritance.fieldPointer(self, "releasedGameInputProcessor").*.?, "processReleasedEvent", .{ allbinaryLayerManager, gameKeyEvent });
                        }
    };

    // Java anonymous class body: new GameInputProcessor() { ... }
    pub const Anonymous41 = struct {
        const Self2 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$41";
        base: GameInputProcessor = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        hasPressed: bool = false,

        pub fn create(jouter: ?*Self) *Self2 {
            const this = allocator.create(Self2) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create", .{ });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.hasPressed = false;
            Inheritance.bindOverrides(this);
            return this;
        }
                                

                                // throws Exception
                                pub fn processEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = gameKeyEvent;
                                    _ = &amp;self;
                                }
                                

                                // throws Exception
                                pub fn processReleasedEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = gameKeyEvent;
                                    _ = &amp;self;
                                }
                                

                                // throws Exception
                                pub fn process(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, keyAsInteger: ?*Integer) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = keyAsInteger;
                                    _ = &amp;self;
                                }
                                

                                // throws Exception
                                pub fn processReleased(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, keyAsInteger: ?*Integer) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = keyAsInteger;
                                    _ = &amp;self;
                                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous42 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$42";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[35])"/><xsl:text> - </xsl:text><xsl:value-of select="$id34"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    const size: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*.?, "size", .{  });
                    var ShipGDGameLayer: ?*GDGameLayer = null;
                    var Ship: ?*GDObject = null;
                    {
                        var index: i32 = 0;
                        while (index &lt; size) : (index += 1) {
                        ShipGDGameLayer = Inheritance.upcast(@TypeOf(ShipGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*.?, "get", .{ index })));
                        Ship = Inheritance.upcast(@TypeOf(Ship), Inheritance.fieldPointer(ShipGDGameLayer.?, "gdObject").*);
                        if (Inheritance.arithmetic(.less, Inheritance.call(ShipGDGameLayer.?, "getXP", .{  }), Inheritance.arithmetic(.subtract, Inheritance.call(jself.gdUtil.?, "SceneWindowWidth", .{  }), 50))) {
                            return true;
                        }
                        }
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        if (true) {
                            std.debug.panic("{any}", .{error.RuntimeException});
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous43 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$43";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[36])"/><xsl:text> - </xsl:text><xsl:value-of select="$id35"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                    Inheritance.fieldPointer(self.globals.?, "inputProcessorArray").*[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "inputProcessorArray").*[@intCast(Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0)]), Inheritance.upcast(?*GDRGameInputProcessor, Anonymous44.create(self)));
                    const size: i32 = Inheritance.fieldPointer(InputFactory.getInstance().?, "MAX").*;
                    {
                        var index: i32 = 0;
                        while (index &lt; size) : (index += 1) {
                        if (index != (jclinit_N136157: { Inheritance.clinit(Canvas); break :jclinit_N136157 Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0; })) {
                            Inheritance.fieldPointer(self.globals.?, "unmappedInputProcessorArray").*[@intCast(index)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "unmappedInputProcessorArray").*[@intCast(index)]), Inheritance.upcast(?*GameInputProcessor, Anonymous45.create(self)));
                        }
                        }
                    }
                    Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*)]), Inheritance.callStatic(GDNode, "create1", .{ </xsl:text><xsl:value-of select="$id35"/><xsl:text> }));
                    return true;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDRGameInputProcessor() { ... }
    pub const Anonymous44 = struct {
        const Self2 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$44";
        base: GDRGameInputProcessor = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        hasPressed: bool = false,

        pub fn create(jouter: ?*Self) *Self2 {
            const this = allocator.create(Self2) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create", .{ });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.hasPressed = false;
            Inheritance.bindOverrides(this);
            return this;
        }
                        

                        // throws Exception
                        pub fn processEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                            const self = jself.jouter.?;
                            _ = &amp;self;
                            _ = &amp;jself;
                            _ = Inheritance.call(Inheritance.fieldPointer(self, "releasedGameInputProcessor").*.?, "processEvent", .{ allbinaryLayerManager, gameKeyEvent });
                            _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>").*)].?, "process", .{  });
                        }
                        

                        // throws Exception
                        pub fn processReleasedEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                            const self = jself.jouter.?;
                            _ = &amp;self;
                            _ = &amp;jself;
                            _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>").*)].?, "processReleased", .{  });
                            _ = Inheritance.call(Inheritance.fieldPointer(self, "releasedGameInputProcessor").*.?, "processReleasedEvent", .{ allbinaryLayerManager, gameKeyEvent });
                        }
    };

    // Java anonymous class body: new GameInputProcessor() { ... }
    pub const Anonymous45 = struct {
        const Self2 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$45";
        base: GameInputProcessor = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        hasPressed: bool = false,

        pub fn create(jouter: ?*Self) *Self2 {
            const this = allocator.create(Self2) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create", .{ });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.hasPressed = false;
            Inheritance.bindOverrides(this);
            return this;
        }
                                

                                // throws Exception
                                pub fn processEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = gameKeyEvent;
                                    _ = &amp;self;
                                }
                                

                                // throws Exception
                                pub fn processReleasedEvent(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, gameKeyEvent: ?*GameKeyEvent) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = gameKeyEvent;
                                    _ = &amp;self;
                                }
                                

                                // throws Exception
                                pub fn process(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, keyAsInteger: ?*Integer) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = keyAsInteger;
                                    _ = &amp;self;
                                }
                                

                                // throws Exception
                                pub fn processReleased(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, keyAsInteger: ?*Integer) void {
                                    const self = jself.jouter.?;
                                    _ = &amp;self;
                                    _ = &amp;jself;
                                    _ = allbinaryLayerManager;
                                    _ = keyAsInteger;
                                    _ = &amp;self;
                                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous46 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$46";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        groupLayerManagerListener: ?*GroupLayerManagerListener = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.groupLayerManagerListener = Inheritance.upcast(?*GroupLayerManagerListener, GroupLayerManagerListener.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[37])"/><xsl:text> - </xsl:text><xsl:value-of select="$id36"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    const result: bool = Inheritance.call(self, "processC", .{  });
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                // throws Exception
                pub fn processC(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const size: i32 = Inheritance.call(jself.groupLayerManagerListener.?, "getGroupSize", .{ Inheritance.fieldPointer(jself.globals.?, "BulletGroupInterface").* });
                    if (size &lt; 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous47 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$47";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[38])"/><xsl:text> - </xsl:text><xsl:value-of select="$id37"/><xsl:text> type=CollisionNP parameters=Bullet,Enemy,,,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                    const EnemySize3: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "size", .{  });
                    {
                        var EnemyIndex3: i32 = 0;
                        while (EnemyIndex3 &lt; EnemySize3) : (EnemyIndex3 += 1) {
                        const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "get", .{ EnemyIndex3 }))));
                        var index2: i32 = 0;
                        while (index2 &lt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                            const initialSize2: i32 = Inheritance.call(gdGameLayerList2.?, "size", .{  });
                            const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index2 })));
                            var index: i32 = 0;
                            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                                const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                                if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                                    if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                        return result;
                                    }
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)]), gameLayer2);
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(25)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(25)]), gameLayer);
                                    result = true;
                                }
                                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                    index -= 1;
                                }
                                index += 1;
                            }
                            if (initialSize2 &gt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                                index2 -= 1;
                            }
                            index2 += 1;
                        }
                        }
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processIndex(jself: *Self1, index3: i32) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                    const EnemySize3: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "size", .{  });
                    {
                        var EnemyIndex3: i32 = 0;
                        while (EnemyIndex3 &lt; EnemySize3) : (EnemyIndex3 += 1) {
                        const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "get", .{ EnemyIndex3 }))));
                        const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index3 })));
                        var index: i32 = 0;
                        while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                            const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                            if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                                if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                    return result;
                                }
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(25)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(25)]), gameLayer);
                                result = true;
                            }
                            if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                index -= 1;
                            }
                            index += 1;
                        }
                        }
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    var result: bool = false;
                    { // try
                        const BulletGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                        if (Inheritance.call(BulletGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const BulletGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(BulletGDGameLayerList.?, "get", .{ 0 })));
                        const Bullet: ?*Bullet = Inheritance.upcast(?*Bullet, Inheritance.cast(?*Bullet, Inheritance.fieldPointer(BulletGDGameLayer.?, "gdObject").*)); _ = Bullet;
                        const sizeG25: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "size", .{  });
                        {
                            var indexG25: i32 = 0;
                            while (indexG25 &lt; sizeG25) : (indexG25 += 1) {
                            const EnemyGDGameLayerList25: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "get", .{ indexG25 })));
                            if (Inheritance.call(EnemyGDGameLayerList25.?, "size", .{  }) == 0) {
                                return false;
                            }
                            const EnemyGDGameLayer25: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(EnemyGDGameLayerList25.?, "get", .{ 0 })));
                            const Enemy25: ?*Enemy = Inheritance.upcast(?*Enemy, Inheritance.cast(?*Enemy, Inheritance.fieldPointer(EnemyGDGameLayer25.?, "gdObject").*)); _ = Enemy25;
                            if (Inheritance.call(Inheritance.call(EnemyGDGameLayer25.?, "getCollidableInferface", .{  }).?, "isCollision", .{ EnemyGDGameLayer25, BulletGDGameLayer })) {
                                if (Inheritance.call(EnemyGDGameLayer25.?, "isDestroyed", .{  })) {
                                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>, String.literal(" GD Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                    return result;
                                }
                                gameLayerArray[@intCast(9)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(9)]), BulletGDGameLayer);
                                gameLayerArray[@intCast(25)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(25)]), EnemyGDGameLayer25);
                                result = true;
                            }
                            }
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return result;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous48 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$48";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[39])"/><xsl:text> - </xsl:text><xsl:value-of select="$id38"/><xsl:text> type=CollisionNP parameters=Bullet,Bomb,,,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                    const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BombGDGameLayerList").*);
                    var index2: i32 = 0;
                    while (index2 &lt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                        const initialSize2: i32 = Inheritance.call(gdGameLayerList2.?, "size", .{  });
                        const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index2 })));
                        var index: i32 = 0;
                        while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                            const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                            if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                                if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                    return result;
                                }
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(41)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(41)]), gameLayer);
                                result = true;
                            }
                            if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                index -= 1;
                            }
                            index += 1;
                        }
                        if (initialSize2 &gt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                            index2 -= 1;
                        }
                        index2 += 1;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processIndex(jself: *Self1, index3: i32) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                    const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BombGDGameLayerList").*);
                    const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index3 })));
                    var index: i32 = 0;
                    while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                        const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                        const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                        if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                            if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                return result;
                            }
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)]), gameLayer2);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(41)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(41)]), gameLayer);
                            result = true;
                        }
                        if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            index -= 1;
                        }
                        index += 1;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    var result: bool = false;
                    { // try
                        const BulletGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                        if (Inheritance.call(BulletGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const BulletGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(BulletGDGameLayerList.?, "get", .{ 0 })));
                        const Bullet: ?*Bullet = Inheritance.upcast(?*Bullet, Inheritance.cast(?*Bullet, Inheritance.fieldPointer(BulletGDGameLayer.?, "gdObject").*)); _ = Bullet;
                        const BombGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BombGDGameLayerList").*);
                        if (Inheritance.call(BombGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const BombGDGameLayer25: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(BombGDGameLayerList.?, "get", .{ 0 })));
                        const Bomb25: ?*Bomb = Inheritance.upcast(?*Bomb, Inheritance.cast(?*Bomb, Inheritance.fieldPointer(BombGDGameLayer25.?, "gdObject").*)); _ = Bomb25;
                        if (Inheritance.call(Inheritance.call(BombGDGameLayer25.?, "getCollidableInferface", .{  }).?, "isCollision", .{ BombGDGameLayer25, BulletGDGameLayer })) {
                            if (Inheritance.call(BombGDGameLayer25.?, "isDestroyed", .{  })) {
                                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>, String.literal(" GD Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                return result;
                            }
                            gameLayerArray[@intCast(9)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(9)]), BulletGDGameLayer);
                            gameLayerArray[@intCast(41)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(41)]), BombGDGameLayer25);
                            result = true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return result;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous49 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$49";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[40])"/><xsl:text> - </xsl:text><xsl:value-of select="$id39"/><xsl:text> type=CollisionNP parameters=Bullet,Base,,,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                    const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BaseGDGameLayerList").*);
                    var index2: i32 = 0;
                    while (index2 &lt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                        const initialSize2: i32 = Inheritance.call(gdGameLayerList2.?, "size", .{  });
                        const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index2 })));
                        var index: i32 = 0;
                        while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                            const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                            if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                                if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                    return result;
                                }
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)]), gameLayer);
                                result = true;
                            }
                            if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                index -= 1;
                            }
                            index += 1;
                        }
                        if (initialSize2 &gt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                            index2 -= 1;
                        }
                        index2 += 1;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processIndex(jself: *Self1, index3: i32) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                    const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BaseGDGameLayerList").*);
                    const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index3 })));
                    var index: i32 = 0;
                    while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                        const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                        const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                        if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                            if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                return result;
                            }
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)]), gameLayer2);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)]), gameLayer);
                            result = true;
                        }
                        if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            index -= 1;
                        }
                        index += 1;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    var result: bool = false;
                    { // try
                        const BulletGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                        if (Inheritance.call(BulletGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const BulletGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(BulletGDGameLayerList.?, "get", .{ 0 })));
                        const Bullet: ?*Bullet = Inheritance.upcast(?*Bullet, Inheritance.cast(?*Bullet, Inheritance.fieldPointer(BulletGDGameLayer.?, "gdObject").*)); _ = Bullet;
                        const BaseGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BaseGDGameLayerList").*);
                        if (Inheritance.call(BaseGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const BaseGDGameLayer25: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(BaseGDGameLayerList.?, "get", .{ 0 })));
                        const Base25: ?*Base = Inheritance.upcast(?*Base, Inheritance.cast(?*Base, Inheritance.fieldPointer(BaseGDGameLayer25.?, "gdObject").*)); _ = Base25;
                        if (Inheritance.call(Inheritance.call(BaseGDGameLayer25.?, "getCollidableInferface", .{  }).?, "isCollision", .{ BaseGDGameLayer25, BulletGDGameLayer })) {
                            if (Inheritance.call(BaseGDGameLayer25.?, "isDestroyed", .{  })) {
                                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>, String.literal(" GD Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                return result;
                            }
                            gameLayerArray[@intCast(9)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(9)]), BulletGDGameLayer);
                            gameLayerArray[@intCast(44)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(44)]), BaseGDGameLayer25);
                            result = true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return result;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous50 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$50";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[41])"/><xsl:text> - </xsl:text><xsl:value-of select="$id40"/><xsl:text> type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        const BulletGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, gameLayerArray[@intCast(9)]);
                        const Bullet: ?*Bullet = Inheritance.upcast(?*Bullet, Inheritance.cast(?*Bullet, Inheritance.fieldPointer(BulletGDGameLayer.?, "gdObject").*));
                        if (Inheritance.arithmetic(.less, Inheritance.call(BulletGDGameLayer.?, "getYP", .{  }), -Inheritance.call(Bullet.?, "Height", .{ null }))) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous51 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$51";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[42])"/><xsl:text> - </xsl:text><xsl:value-of select="$id41"/><xsl:text> type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        const BombGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, gameLayerArray[@intCast(16)]);
                        const Bomb: ?*Bomb = Inheritance.upcast(?*Bomb, Inheritance.cast(?*Bomb, Inheritance.fieldPointer(BombGDGameLayer.?, "gdObject").*)); _ = Bomb;
                        if (Inheritance.arithmetic(.greater, Inheritance.call(BombGDGameLayer.?, "getYP", .{  }), Inheritance.call(jself.gdUtil.?, "SceneWindowHeight", .{  }))) {
                            return true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return false;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous52 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$52";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[43])"/><xsl:text> - </xsl:text><xsl:value-of select="$id42"/><xsl:text> type=CollisionNP parameters=Bomb,Base,,,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BombGDGameLayerList").*);
                    const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BaseGDGameLayerList").*);
                    var index2: i32 = 0;
                    while (index2 &lt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                        const initialSize2: i32 = Inheritance.call(gdGameLayerList2.?, "size", .{  });
                        const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index2 })));
                        var index: i32 = 0;
                        while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                            const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                            if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                                if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                    return result;
                                }
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(16)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(16)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)]), gameLayer);
                                result = true;
                            }
                            if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                index -= 1;
                            }
                            index += 1;
                        }
                        if (initialSize2 &gt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                            index2 -= 1;
                        }
                        index2 += 1;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processIndex(jself: *Self1, index3: i32) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BombGDGameLayerList").*);
                    const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BaseGDGameLayerList").*);
                    const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index3 })));
                    var index: i32 = 0;
                    while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                        const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                        const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                        if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                            if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                return result;
                            }
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(16)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(16)]), gameLayer2);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(44)]), gameLayer);
                            result = true;
                        }
                        if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            index -= 1;
                        }
                        index += 1;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    var result: bool = false;
                    { // try
                        const BombGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BombGDGameLayerList").*);
                        if (Inheritance.call(BombGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const BombGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(BombGDGameLayerList.?, "get", .{ 0 })));
                        const Bomb: ?*Bomb = Inheritance.upcast(?*Bomb, Inheritance.cast(?*Bomb, Inheritance.fieldPointer(BombGDGameLayer.?, "gdObject").*)); _ = Bomb;
                        const BaseGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BaseGDGameLayerList").*);
                        if (Inheritance.call(BaseGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const BaseGDGameLayer25: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(BaseGDGameLayerList.?, "get", .{ 0 })));
                        const Base25: ?*Base = Inheritance.upcast(?*Base, Inheritance.cast(?*Base, Inheritance.fieldPointer(BaseGDGameLayer25.?, "gdObject").*)); _ = Base25;
                        if (Inheritance.call(Inheritance.call(BaseGDGameLayer25.?, "getCollidableInferface", .{  }).?, "isCollision", .{ BaseGDGameLayer25, BombGDGameLayer })) {
                            if (Inheritance.call(BaseGDGameLayer25.?, "isDestroyed", .{  })) {
                                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>, String.literal(" GD Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                return result;
                            }
                            gameLayerArray[@intCast(16)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(16)]), BombGDGameLayer);
                            gameLayerArray[@intCast(44)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(44)]), BaseGDGameLayer25);
                            result = true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return result;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous53 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$53";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        resources: ?*GD0SpecialAnimationGDResources = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text>: ?*String = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.resources = Inheritance.upcast(?*GD0SpecialAnimationGDResources, GD0SpecialAnimationGDResources.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[74])"/><xsl:text> - </xsl:text><xsl:value-of select="$id73"/><xsl:text> position=29 type=BuiltinCommonInstructions::Standard disable=");
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[44])"/><xsl:text> - </xsl:text><xsl:value-of select="$id43"/><xsl:text> type=Timer parameters=,15,UFOTimer,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    Inheritance.fieldPointer(Inheritance.fieldPointer(jself.globals.?, "UFOTimerTimeDelayHelper").*.?, "delay").* = (1000 * 15);
                    if (Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "UFOTimerTimeDelayHelper").*.?, "isTime", .{ Inheritance.fieldPointer(jself.gameTickTimeDelayHelper.?, "startTime").* })) {
                        return true;
                    } else {
                        return false;
                    }
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous54 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$54";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        groupLayerManagerListener: ?*GroupLayerManagerListener = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.groupLayerManagerListener = Inheritance.upcast(?*GroupLayerManagerListener, GroupLayerManagerListener.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[45])"/><xsl:text> - </xsl:text><xsl:value-of select="$id44"/><xsl:text> type=NbObjet parameters=UFO,&lt;,1,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    const result: bool = Inheritance.call(self, "processC", .{  });
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                // throws Exception
                pub fn processC(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const size: i32 = Inheritance.call(jself.groupLayerManagerListener.?, "getGroupSize", .{ Inheritance.fieldPointer(jself.globals.?, "UFOGroupInterface").* });
                    if (size &lt; 1) {
                        return true;
                    } else {
                        return false;
                    }
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous55 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$55";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[46])"/><xsl:text> - </xsl:text><xsl:value-of select="$id45"/><xsl:text> type=SoundStopped parameters=,5,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    return true;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous56 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$56";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[47])"/><xsl:text> - </xsl:text><xsl:value-of select="$id46"/><xsl:text> type=CollisionNP parameters=UFO,Bullet,,,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "UFOGDGameLayerList").*);
                    const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                    var index2: i32 = 0;
                    while (index2 &lt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                        const initialSize2: i32 = Inheritance.call(gdGameLayerList2.?, "size", .{  });
                        const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index2 })));
                        var index: i32 = 0;
                        while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                            const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                            if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                                if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                    return result;
                                }
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(15)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(15)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(34)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(34)]), gameLayer);
                                result = true;
                            }
                            if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                index -= 1;
                            }
                            index += 1;
                        }
                        if (initialSize2 &gt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                            index2 -= 1;
                        }
                        index2 += 1;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processIndex(jself: *Self1, index3: i32) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "UFOGDGameLayerList").*);
                    const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                    const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index3 })));
                    var index: i32 = 0;
                    while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                        const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                        const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                        if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                            if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                return result;
                            }
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(15)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(15)]), gameLayer2);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(34)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(34)]), gameLayer);
                            result = true;
                        }
                        if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            index -= 1;
                        }
                        index += 1;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    var result: bool = false;
                    { // try
                        const BulletGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BulletGDGameLayerList").*);
                        if (Inheritance.call(BulletGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const BulletGDGameLayer25: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(BulletGDGameLayerList.?, "get", .{ 0 })));
                        const Bullet25: ?*Bullet = Inheritance.upcast(?*Bullet, Inheritance.cast(?*Bullet, Inheritance.fieldPointer(BulletGDGameLayer25.?, "gdObject").*)); _ = Bullet25;
                        const UFOGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "UFOGDGameLayerList").*);
                        if (Inheritance.call(UFOGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const UFOGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(UFOGDGameLayerList.?, "get", .{ 0 })));
                        const UFO: ?*UFO = Inheritance.upcast(?*UFO, Inheritance.cast(?*UFO, Inheritance.fieldPointer(UFOGDGameLayer.?, "gdObject").*)); _ = UFO;
                        if (Inheritance.call(Inheritance.call(BulletGDGameLayer25.?, "getCollidableInferface", .{  }).?, "isCollision", .{ BulletGDGameLayer25, UFOGDGameLayer })) {
                            if (Inheritance.call(BulletGDGameLayer25.?, "isDestroyed", .{  })) {
                                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>, String.literal(" GD Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                return result;
                            }
                            gameLayerArray[@intCast(15)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(15)]), UFOGDGameLayer);
                            gameLayerArray[@intCast(34)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(34)]), BulletGDGameLayer25);
                            result = true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return result;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous57 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$57";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        groupLayerManagerListener: ?*GroupLayerManagerListener = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.groupLayerManagerListener = Inheritance.upcast(?*GroupLayerManagerListener, GroupLayerManagerListener.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[48])"/><xsl:text> - </xsl:text><xsl:value-of select="$id47"/><xsl:text> type=NbObjet parameters=Enemy,=,0,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    const result: bool = Inheritance.call(self, "processC", .{  });
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                // throws Exception
                pub fn processC(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const size: i32 = Inheritance.call(jself.groupLayerManagerListener.?, "getGroupSize", .{ Inheritance.fieldPointer(jself.globals.?, "EnemyGroupInterface").* });
                    if (size == 0) {
                        return true;
                    } else {
                        return false;
                    }
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous58 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$58";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[49])"/><xsl:text> - </xsl:text><xsl:value-of select="$id48"/><xsl:text> type=BuiltinCommonInstructions::Or parameters=");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    if (Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)].?, "process", .{  })) {
                        result = true;
                    }
                    if (result) {
                        _ = Inheritance.call(self, "processSub", .{  });
                        return result;
                    }
                    if (Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)].?, "process", .{  })) {
                        result = true;
                    }
                    if (result) {
                        _ = Inheritance.call(self, "processSub", .{  });
                        return result;
                    }
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    if (Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                        _ = Inheritance.call(self, "processMotionSub", .{ motionGestureEvent, lastMotionGestureInput });
                        return true;
                    }
                    if (Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                        _ = Inheritance.call(self, "processMotionSub", .{ motionGestureEvent, lastMotionGestureInput });
                        return true;
                    }
                    return false;
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    if (Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                        _ = Inheritance.call(self, "processArraySub", .{ gameLayerArray });
                        return true;
                    }
                    if (Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                        _ = Inheritance.call(self, "processArraySub", .{ gameLayerArray });
                        return true;
                    }
                    return false;
                }
                

                // throws Exception
                pub fn processSub(jself: *Self1) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>").*)].?, "process", .{  });
                }
                

                // throws Exception
                pub fn processMotionSub(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                }
                

                // throws Exception
                pub fn processArraySub(jself: *Self1, gameLayerArray: []?*GDGameLayer) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous59 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$59";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[50])"/><xsl:text> - </xsl:text><xsl:value-of select="$id49"/><xsl:text> type=CollisionNP parameters=Ship,Enemy,,,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*);
                    const EnemySize3: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "size", .{  });
                    {
                        var EnemyIndex3: i32 = 0;
                        while (EnemyIndex3 &lt; EnemySize3) : (EnemyIndex3 += 1) {
                        const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "get", .{ EnemyIndex3 }))));
                        var index2: i32 = 0;
                        while (index2 &lt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                            const initialSize2: i32 = Inheritance.call(gdGameLayerList2.?, "size", .{  });
                            const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index2 })));
                            var index: i32 = 0;
                            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                                const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                                if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                                    if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                        return result;
                                    }
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(7)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(7)]), gameLayer2);
                                    Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(25)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(25)]), gameLayer);
                                    result = true;
                                }
                                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                    index -= 1;
                                }
                                index += 1;
                            }
                            if (initialSize2 &gt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                                index2 -= 1;
                            }
                            index2 += 1;
                        }
                        }
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processIndex(jself: *Self1, index3: i32) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*);
                    const EnemySize3: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "size", .{  });
                    {
                        var EnemyIndex3: i32 = 0;
                        while (EnemyIndex3 &lt; EnemySize3) : (EnemyIndex3 += 1) {
                        const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, (Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "get", .{ EnemyIndex3 }))));
                        const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index3 })));
                        var index: i32 = 0;
                        while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                            const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                            if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                                if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                    return result;
                                }
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(7)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(7)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(25)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(25)]), gameLayer);
                                result = true;
                            }
                            if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                index -= 1;
                            }
                            index += 1;
                        }
                        }
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    var result: bool = false;
                    { // try
                        const ShipGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*);
                        if (Inheritance.call(ShipGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const ShipGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(ShipGDGameLayerList.?, "get", .{ 0 })));
                        const Ship: ?*Ship = Inheritance.upcast(?*Ship, Inheritance.cast(?*Ship, Inheritance.fieldPointer(ShipGDGameLayer.?, "gdObject").*)); _ = Ship;
                        const sizeG25: i32 = Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "size", .{  });
                        {
                            var indexG25: i32 = 0;
                            while (indexG25 &lt; sizeG25) : (indexG25 += 1) {
                            const EnemyGDGameLayerList25: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(jself.globals.?, "EnemyGDGameLayerListOfList").*.?, "get", .{ indexG25 })));
                            if (Inheritance.call(EnemyGDGameLayerList25.?, "size", .{  }) == 0) {
                                return false;
                            }
                            const EnemyGDGameLayer25: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(EnemyGDGameLayerList25.?, "get", .{ 0 })));
                            const Enemy25: ?*Enemy = Inheritance.upcast(?*Enemy, Inheritance.cast(?*Enemy, Inheritance.fieldPointer(EnemyGDGameLayer25.?, "gdObject").*)); _ = Enemy25;
                            if (Inheritance.call(Inheritance.call(EnemyGDGameLayer25.?, "getCollidableInferface", .{  }).?, "isCollision", .{ EnemyGDGameLayer25, ShipGDGameLayer })) {
                                if (Inheritance.call(EnemyGDGameLayer25.?, "isDestroyed", .{  })) {
                                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>, String.literal(" GD Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                    return result;
                                }
                                gameLayerArray[@intCast(7)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(7)]), ShipGDGameLayer);
                                gameLayerArray[@intCast(25)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(25)]), EnemyGDGameLayer25);
                                result = true;
                            }
                            }
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return result;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous60 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$60";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[51])"/><xsl:text> - </xsl:text><xsl:value-of select="$id50"/><xsl:text> type=CollisionNP parameters=Ship,Bomb,,,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*);
                    const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BombGDGameLayerList").*);
                    var index2: i32 = 0;
                    while (index2 &lt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                        const initialSize2: i32 = Inheritance.call(gdGameLayerList2.?, "size", .{  });
                        const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index2 })));
                        var index: i32 = 0;
                        while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                            const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                            if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                                if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                    return result;
                                }
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(7)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(7)]), gameLayer2);
                                Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(41)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(41)]), gameLayer);
                                result = true;
                            }
                            if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                                index -= 1;
                            }
                            index += 1;
                        }
                        if (initialSize2 &gt; Inheritance.call(gdGameLayerList2.?, "size", .{  })) {
                            index2 -= 1;
                        }
                        index2 += 1;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processIndex(jself: *Self1, index3: i32) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    var result: bool = false;
                    const gdGameLayerList2: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*);
                    const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BombGDGameLayerList").*);
                    const gameLayer2: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList2.?, "get", .{ index3 })));
                    var index: i32 = 0;
                    while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                        const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                        const gameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                        if (Inheritance.call(Inheritance.call(gameLayer2.?, "getCollidableInferface", .{  }).?, "isCollision", .{ gameLayer2, gameLayer })) {
                            if (Inheritance.call(gameLayer2.?, "isDestroyed", .{  })) {
                                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>, String.literal(" Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                return result;
                            }
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), gameLayer2);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(1)]), gameLayer);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(7)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(7)]), gameLayer2);
                            Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(41)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(jself.gameGlobals.?, "tempGameLayerArray").*[@intCast(41)]), gameLayer);
                            result = true;
                        }
                        if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                            index -= 1;
                        }
                        index += 1;
                    }
                    _ = Inheritance.callSuper(&amp;self.base, "processStatsE", .{  });
                    return result;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    var result: bool = false;
                    { // try
                        const ShipGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "ShipGDGameLayerList").*);
                        if (Inheritance.call(ShipGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const ShipGDGameLayer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(ShipGDGameLayerList.?, "get", .{ 0 })));
                        const Ship: ?*Ship = Inheritance.upcast(?*Ship, Inheritance.cast(?*Ship, Inheritance.fieldPointer(ShipGDGameLayer.?, "gdObject").*)); _ = Ship;
                        const BombGDGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(jself.globals.?, "BombGDGameLayerList").*);
                        if (Inheritance.call(BombGDGameLayerList.?, "size", .{  }) == 0) {
                            return false;
                        }
                        const BombGDGameLayer25: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call(BombGDGameLayerList.?, "get", .{ 0 })));
                        const Bomb25: ?*Bomb = Inheritance.upcast(?*Bomb, Inheritance.cast(?*Bomb, Inheritance.fieldPointer(BombGDGameLayer25.?, "gdObject").*)); _ = Bomb25;
                        if (Inheritance.call(Inheritance.call(BombGDGameLayer25.?, "getCollidableInferface", .{  }).?, "isCollision", .{ BombGDGameLayer25, ShipGDGameLayer })) {
                            if (Inheritance.call(BombGDGameLayer25.?, "isDestroyed", .{  })) {
                                _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>, String.literal(" GD Collision not allowed is already destroyed")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                                return result;
                            }
                            gameLayerArray[@intCast(7)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(7)]), ShipGDGameLayer);
                            gameLayerArray[@intCast(41)] = Inheritance.upcast(@TypeOf(gameLayerArray[@intCast(41)]), BombGDGameLayer25);
                            result = true;
                        }
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return result;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };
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
// const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const Features = @import("org/allbinary/game/configuration/feature/Features.zig").Features;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDRGameInputProcessor = @import("org/allbinary/game/input/GDRGameInputProcessor.zig").GDRGameInputProcessor;
const HighScore = @import("org/allbinary/game/score/HighScore.zig").HighScore;
const HighScores = @import("org/allbinary/game/score/HighScores.zig").HighScores;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDCustomGameLayer = @import("org/allbinary/game/layer/GDCustomGameLayer.zig").GDCustomGameLayer;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDNodes = @import("org/allbinary/game/layout/GDNodes.zig").GDNodes;
const GDNodeUtil = @import("org/allbinary/game/layout/GDNodeUtil.zig").GDNodeUtil;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const GDObjectStrings = @import("org/allbinary/game/layout/GDObjectStrings.zig").GDObjectStrings;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const DisplayPointScalar = @import("org/allbinary/graphics/displayable/screen/DisplayPointScalar.zig").DisplayPointScalar;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const TouchScreenFactory = @import("org/allbinary/input/motion/button/TouchScreenFactory.zig").TouchScreenFactory;
const LayerDistanceUtil = @import("org/allbinary/math/LayerDistanceUtil.zig").LayerDistanceUtil;
const RectangleCollisionUtil = @import("org/allbinary/math/RectangleCollisionUtil.zig").RectangleCollisionUtil;
const NullRunnable = @import("org/allbinary/thread/NullRunnable.zig").NullRunnable;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const VelocityProperties = @import("org/allbinary/game/physics/velocity/VelocityProperties.zig").VelocityProperties;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GenericOperatingSystem = @import("org/allbinary/logic/system/os/GenericOperatingSystem.zig").GenericOperatingSystem;
const OperatingSystemFactory = @import("org/allbinary/logic/system/os/OperatingSystemFactory.zig").OperatingSystemFactory;
const ABRunnable = @import("org/allbinary/thread/ABRunnable.zig").ABRunnable;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GD1SpecialAnimationImageResources = SpecialAnimation.GD1SpecialAnimationImageResources;
const GD1GDObjectsFactory = @import("org/allbinary/game/canvas/GD1GDObjectsFactory.zig").GD1GDObjectsFactory;
const GD1SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.zig").GD1SpecialAnimationGDResources;
const GD1SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.zig").GD1SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

//LayoutCondition name=Title
pub const GD1SpecialAnimationConditionGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes";
    base: SpecialAnimation = undefined,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    stringUtil: ?*StringUtil = null,
    EMPTY_STRING: ?*String = null,
    touchScreenFactory: ?*TouchScreenFactory = null,
    touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
    rectangleCollisionUtil: ?*RectangleCollisionUtil = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    groupLayerManagerListener: ?*GroupLayerManagerListener = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdNodes: ?*GDNodes = null,
    objectStrings: ?*GDObjectStrings = null,
    gdNodeStatsFactory: ?*BaseGDNodeStats = null,
    gameTickTimeDelayHelper: ?*GameTickTimeDelayHelper = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    gdBehaviorUtil: ?*GDBehaviorUtil = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD1SpecialAnimationGlobals = null,
    gdObjectsFactory: ?*GD1GDObjectsFactory = null,
    imageResources: ?*GD1SpecialAnimationImageResources = null,
    resources: ?*GD1SpecialAnimationGDResources = null,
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
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.EMPTY_STRING = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.touchScreenFactory = Inheritance.upcast(?*TouchScreenFactory, TouchScreenFactory.getInstance());
        this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
        this.rectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, RectangleCollisionUtil.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.groupLayerManagerListener = Inheritance.upcast(?*GroupLayerManagerListener, GroupLayerManagerListener.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdNodes = Inheritance.upcast(?*GDNodes, Inheritance.call(GDNodeUtil.getInstance().?, "getOrCreateInstance", .{ 1 }));
        this.objectStrings = Inheritance.upcast(?*GDObjectStrings, GDObjectStrings.getInstance());
        this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
        this.gameTickTimeDelayHelper = Inheritance.upcast(?*GameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.gdBehaviorUtil = Inheritance.upcast(?*GDBehaviorUtil, GDBehaviorUtil.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD1GDObjectsFactory, GD1GDObjectsFactory.getInstance());
        this.imageResources = Inheritance.upcast(?*GD1SpecialAnimationImageResources, GD1SpecialAnimationImageResources.getInstance());
        this.resources = Inheritance.upcast(?*GD1SpecialAnimationGDResources, GD1SpecialAnimationGDResources.getInstance());
    }
    

    pub fn getInstance() ?*GD1SpecialAnimationConditionGDNodes {
        Self.jclinit();
        if (Object.same(GD1SpecialAnimationConditionGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD1SpecialAnimationConditionGDNodes.instance = Inheritance.upcast(@TypeOf(GD1SpecialAnimationConditionGDNodes.instance), GD1SpecialAnimationConditionGDNodes.create());
        }
        return Inheritance.upcast(?*GD1SpecialAnimationConditionGDNodes, Inheritance.upcast(?*GD1SpecialAnimationConditionGDNodes, Inheritance.cast(?*GD1SpecialAnimationConditionGDNodes, GD1SpecialAnimationConditionGDNodes.instance)));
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
            const NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous1.create(this, </xsl:text><xsl:value-of select="$id0"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id0"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous2.create(this, </xsl:text><xsl:value-of select="$id1"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id1"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>);
            const NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>: ?*GDNode = Inheritance.upcast(?*GDNode, Anonymous3.create(this, </xsl:text><xsl:value-of select="$id2"/><xsl:text>));
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id2"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)]), NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>);
            _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "EXCEPTION").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        Inheritance.bindOverrides(this);
    }

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$1";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gameGlobalsFactory: ?*GameGlobalsFactory = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    if (Inheritance.fieldPointer(jself.gameGlobalsFactory.?, "newCanvas").*) {
                        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                        return true;
                    }
                    return false;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$2";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD1SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>: ?*String = null,
        released: bool = false,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=SourisBouton parameters=,Left,");
            this.released = true;
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)].?, "process", .{  });
                    return true;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    if (Object.same(Inheritance.call(motionGestureEvent.?, "getMotionGesture", .{  }), Inheritance.fieldPointer(jself.touchMotionGestureFactory.?, "RELEASED").*)) {
                        jself.released = true;
                        return false;
                    }
                    if (Object.same(Inheritance.call(motionGestureEvent.?, "getMotionGesture", .{  }), Inheritance.fieldPointer(jself.touchMotionGestureFactory.?, "PRESSED").*)) {
                        jself.released = false;
                    }
                    if (jself.released) {
                        return false;
                    }
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                    return true;
                }
                

                // throws Exception
                pub fn processReleased(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.call(self, "processReleasedStats", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)].?, "processReleased", .{  });
                    return true;
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gameLayerArray;
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$3";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD1SpecialAnimationGlobals = null,
        CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>: ?*String = null,

        pub fn create(jouter: ?*Self, a1: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create1", .{ a1 });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
            this.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = String.literal("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=AnyKeyPressed parameters=,");
            Inheritance.bindOverrides(this);
            return this;
        }
                

                // throws Exception
                pub fn process(jself: *Self1) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                    Inheritance.fieldPointer(self.globals.?, "anyKeyProcessorArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "anyKeyProcessorArray").*[@intCast(0)]), Inheritance.upcast(?*GDRGameInputProcessor, Anonymous4.create(self)));
                    Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)]), Inheritance.callStatic(GDNode, "create1", .{ </xsl:text><xsl:value-of select="$id2"/><xsl:text> }));
                    return true;
                }
                

                // throws Exception
                pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = lastMotionGestureInput;
                    _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
                    return Inheritance.call(self, "process", .{  });
                }
                

                // throws Exception
                pub fn processGD(jself: *Self1, gameLayerArray: []?*GDGameLayer) bool {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
                    { // try
                        return Inheritance.call(self, "process", .{  });
                    }
                    // catch (Exception e):
//                         _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, jself.CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
                    return true;
                }
                

                pub fn processGDGameLayer(jself: *Self1, gameLayer: ?*GDGameLayer, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    const gdObject: ?*GDObject = Inheritance.upcast(?*GDObject, Inheritance.fieldPointer(gameLayer.?, "gdObject").*);
                    _ = Inheritance.call(self, "processGDObject", .{ gdObject, x, y });
                }
                

                pub fn processGDObject(jself: *Self1, gdObject: ?*GDObject, x: i32, y: i32) void {
                    const self = jself.jouter.?;
                    _ = &amp;self;
                    _ = &amp;jself;
                    _ = gdObject;
                    _ = x;
                    _ = y;
                    _ = &amp;self;
                    std.debug.panic("{any}", .{error.RuntimeException});
                }
    };

    // Java anonymous class body: new GDRGameInputProcessor() { ... }
    pub const Anonymous4 = struct {
        const Self2 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$4";
        base: GDRGameInputProcessor = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        globals: ?*GD1SpecialAnimationGlobals = null,

        pub fn create(jouter: ?*Self) *Self2 {
            const this = allocator.create(Self2) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&amp;this.base, "create", .{ });
            const self = jouter.?;
            _ = &amp;self;
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
            Inheritance.bindOverrides(this);
            return this;
        }
                        

                        // throws Exception
                        pub fn process(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, keyAsInteger: ?*Integer) void {
                            const self = jself.jouter.?;
                            _ = &amp;self;
                            _ = &amp;jself;
                            _ = Inheritance.call(Inheritance.fieldPointer(self, "releasedGameInputProcessor").*.?, "process", .{ allbinaryLayerManager, keyAsInteger });
                            _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*)].?, "process", .{  });
                        }
                        

                        // throws Exception
                        pub fn processReleased(jself: *Self2, allbinaryLayerManager: ?*AllBinaryLayerManager, keyAsInteger: ?*Integer) void {
                            const self = jself.jouter.?;
                            _ = &amp;self;
                            _ = &amp;jself;
                            _ = Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*)].?, "processReleased", .{  });
                            _ = Inheritance.call(Inheritance.fieldPointer(self, "releasedGameInputProcessor").*.?, "processReleased", .{ allbinaryLayerManager, keyAsInteger });
                        }
    };
};

</xsl:text>
</xsl:template>
</xsl:stylesheet>
