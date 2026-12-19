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
const GameInputProcessorUtil = @import("org/allbinary/game/input/GameInputProcessorUtil.zig").GameInputProcessorUtil;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const DisplayChangeEvent = @import("org/allbinary/graphics/displayable/event/DisplayChangeEvent.zig").DisplayChangeEvent;
const DisplayChangeEventHandler = @import("org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.zig").DisplayChangeEventHandler;
const DisplayChangeEventListener = @import("org/allbinary/graphics/displayable/event/DisplayChangeEventListener.zig").DisplayChangeEventListener;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const GDInitialVariables = @import("org/allbinary/game/layout/GDInitialVariables.zig").GDInitialVariables;
const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
const GDObjectStrings = @import("org/allbinary/game/layout/GDObjectStrings.zig").GDObjectStrings;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const MyCanvas = @import("org/allbinary/graphics/displayable/MyCanvas.zig").MyCanvas;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>MotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>MotionGestureEventListener.zig").</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>MotionGestureEventListener;
const GDMotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.zig").GDMotionGestureEventListener;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const NullRunnable = @import("org/allbinary/thread/NullRunnable.zig").NullRunnable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = SpecialAnimation.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = SpecialAnimation.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources;
const GDGlobalSpecialAnimationImageResources = SpecialAnimation.GDGlobalSpecialAnimationImageResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GDGlobalsGDObjectsFactory = @import("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.zig").GDGlobalsGDObjectsFactory;
const GDGlobalsGDResources = @import("org/allbinary/game/canvas/GDGlobalsGDResources.zig").GDGlobalsGDResources;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutBuilder name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder";
    base: SpecialAnimation = undefined,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    pointFactory: ?*PointFactory = null,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    objectStrings: ?*GDObjectStrings = null,
    gdNodeStatsFactory: ?*BaseGDNodeStats = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
    gdGlobalsObjectsFactory: ?*GDGlobalsGDObjectsFactory = null,
    gdObjectsFactory: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null,

    fn initFields(this: *Self) void {
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.objectStrings = Inheritance.upcast(?*GDObjectStrings, GDObjectStrings.getInstance());
        this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
        this.gdGlobalsObjectsFactory = Inheritance.upcast(?*GDGlobalsGDObjectsFactory, GDGlobalsGDObjectsFactory.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance());
    }
    

    pub fn createSpecialAnimationImageResources(self: *Self) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, String.literal("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
    }
    

    pub fn createSpecialAnimationTouchImageResources(self: *Self) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, String.literal("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
    }
    

    pub fn createSpecialAnimationGDResources(self: *Self) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
    }
    

    pub fn createGlobalSpecialAnimationImageResources(self: *Self) ?*GDGlobalSpecialAnimationImageResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GDGlobalSpecialAnimationImageResources, GDGlobalSpecialAnimationImageResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, String.literal("GDGlobalSpecialAnimationImageResources")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
    }
    

    pub fn createGlobalsSpecialAnimationGDResources(self: *Self) ?*GDGlobalsGDResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GDGlobalsGDResources, GDGlobalsGDResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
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
        Inheritance.construct(&amp;this.base, "create1", .{ AnimationBehavior.getInstance() });
        this.initFields();
        const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*);
        const scaleLayout: i32 = 1; _ = scaleLayout;
        const scaleTouchButtons: f32 = 1.0; _ = scaleTouchButtons;
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").* }).?, "append", .{ String.literal(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ") }).?, "appendfloat", .{ scale }))), this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        // Java local class MouseBaseMotionGestureEventListener is declared with the class
        Inheritance.fieldPointer(this.globals.?, "eventListenerInterfaceLastPoint").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.globals.?, "eventListenerInterfaceLastPoint").*), Inheritance.createInner(MouseBaseMotionGestureEventListener, "create", .{  }, this));
        Inheritance.fieldPointer(this.globals.?, "lastPointGDNode").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.globals.?, "lastPointGDNode").*), Inheritance.upcast(?*GDNode, Anonymous1.create(this, -14489)));
        Inheritance.fieldPointer(this.globals.?, "mouseButtonGDNode_19564").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.globals.?, "mouseButtonGDNode_19564").*), Inheritance.upcast(?*GDNode, Anonymous2.create(this, -19564)));
        var externalEventNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes = null;
        var externalLayoutNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes = null;
        var externalActionNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes = null;
        var externalConditionNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes = null;
        var externalOtherEventNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes = null;
        var externalObjectEventNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes = null;
        var actionNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes = null;
        var conditionNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes = null;
        var otherEventNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes = null;
        var objectEventNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes = null;
        const nodeArray: []?*GDNode = Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*;
        const size: i32 = @as(i32, @intCast(nodeArray.len)); _ = size;
        const globalImageResources: ?*GDGlobalSpecialAnimationImageResources = Inheritance.upcast(?*GDGlobalSpecialAnimationImageResources, Inheritance.call(this, "createGlobalSpecialAnimationImageResources", .{  })); _ = globalImageResources;
        const imageResources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.call(this, "createSpecialAnimationImageResources", .{  }));
        const touchImageResources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources, Inheritance.call(this, "createSpecialAnimationTouchImageResources", .{  })); _ = touchImageResources;
        const globalResources: ?*GDGlobalsGDResources = Inheritance.upcast(?*GDGlobalsGDResources, Inheritance.call(this, "createGlobalsSpecialAnimationGDResources", .{  })); _ = globalResources;
        const resources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.call(this, "createSpecialAnimationGDResources", .{  }));
        externalEventNodes = Inheritance.upcast(@TypeOf(externalEventNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance());
        externalLayoutNodes = Inheritance.upcast(@TypeOf(externalLayoutNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance());
        externalActionNodes = Inheritance.upcast(@TypeOf(externalActionNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance());
        externalConditionNodes = Inheritance.upcast(@TypeOf(externalConditionNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance());
        externalOtherEventNodes = Inheritance.upcast(@TypeOf(externalOtherEventNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance());
        externalObjectEventNodes = Inheritance.upcast(@TypeOf(externalObjectEventNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance());
        actionNodes = Inheritance.upcast(@TypeOf(actionNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance());
        conditionNodes = Inheritance.upcast(@TypeOf(conditionNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance());
        otherEventNodes = Inheritance.upcast(@TypeOf(otherEventNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance());
        objectEventNodes = Inheritance.upcast(@TypeOf(objectEventNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance());
        { // try
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance.getInstance().?, "init", .{ imageResources, resources });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "EXCEPTION").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        _ = Inheritance.call(this, "build", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        Inheritance.bindOverrides(this);
    }
    

    pub fn build(self: *Self) void {
        { // try
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
            const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*); _ = scale;
            const scaleLayout: i32 = 1; _ = scaleLayout;
            const scaleTouchButtons: f32 = 1.0; _ = scaleTouchButtons;
            const tempGameLayerUtil: ?*TempGameLayerUtil = Inheritance.upcast(?*TempGameLayerUtil, TempGameLayerUtil.getInstance()); _ = tempGameLayerUtil;
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            const nodeList19171: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()); _ = nodeList19171;
            const nodeList20149: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()); _ = nodeList20149;
            const nodeList20263: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()); _ = nodeList20263;
            const nodeList20359: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()); _ = nodeList20359;
            const nodeList20608: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()); _ = nodeList20608;
            const nodeList20882: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()); _ = nodeList20882;
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[465]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[473]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[481]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            if (Object.isNull(Inheritance.fieldPointer(self.globals.?, "anyKeyProcessorArray").*[@intCast(0)])) {
                Inheritance.fieldPointer(self.globals.?, "anyKeyProcessorArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "anyKeyProcessorArray").*[@intCast(0)]), GameInputProcessor.getInstance());
            }
            _ = Inheritance.callStatic(GameInputProcessorUtil, "init", .{ Inheritance.fieldPointer(self.globals.?, "inputProcessorArray").* });
            _ = Inheritance.callStatic(GameInputProcessorUtil, "init", .{ Inheritance.fieldPointer(self.globals.?, "unmappedInputProcessorArray").* });
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("DepartScene - completed newCanvas is now false"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
            Inheritance.fieldPointer(self.gameGlobalsFactory.?, "newCanvas").* = false;
            Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").*.?, "initialized").* = true;
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "END").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
    }

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder$1";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,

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
            Inheritance.bindOverrides(this);
            return this;
        }
            

            // throws Exception
            pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                _ = motionGestureEvent;
                _ = lastMotionGestureInput;
                _ = &amp;self;
                return true;
            }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder$2";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,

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
            Inheritance.bindOverrides(this);
            return this;
        }
            

            // throws Exception
            pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                return Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2))-65536"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            

            // throws Exception
            pub fn processReleased(jself: *Self1) bool {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                return Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2))-65536"/><xsl:text>").*)].?, "processReleased", .{  });
            }
    };

            const MouseBaseMotionGestureEventListener = struct {
            const Self1 = @This();
            pub const java_name = "org.allbinary.game.canvas.MouseBaseMotionGestureEventListener";
            base: GDMotionGestureEventListener = undefined,
            jouter: ?*Self = null,
            gameGlobalsFactory: ?*GameGlobalsFactory = null,
            globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,

    fn initFields(this: *Self1) void {
                this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
                this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
    }

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
            

            pub fn onMotionGestureEvent(self: *Self1, motionGestureEvent: ?*MotionGestureEvent) void {
                { // try
                    if (!Inheritance.fieldPointer(self, "initialized").*) {
                        return;
                    }
                    Inheritance.fieldPointer(self.gameGlobalsFactory.?, "point").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobalsFactory.?, "point").*), Inheritance.call(motionGestureEvent.?, "getCurrentPoint", .{  }));
                    _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "motionEventListOfList").*[@intCast(Inheritance.fieldPointer(self.globals.?, "inUseMotionEventListIndex").*)].?, "add", .{ motionGestureEvent });
                }
                // catch (Exception e):
//                     const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance()); _ = logUtil;
//                     const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                     _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "PROCESS").*, e });
            }
            

            pub fn onScrolledMotionGestureEvent(self: *Self1, motionGestureEvent: ?*MotionGestureEvent) void {
                _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "scrollingMotionEventListOfList").*[@intCast(Inheritance.fieldPointer(self.globals.?, "inUseScrollingMotionEventListIndex").*)].?, "add", .{ motionGestureEvent });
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
const GameInputProcessorUtil = @import("org/allbinary/game/input/GameInputProcessorUtil.zig").GameInputProcessorUtil;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const DisplayChangeEvent = @import("org/allbinary/graphics/displayable/event/DisplayChangeEvent.zig").DisplayChangeEvent;
const DisplayChangeEventHandler = @import("org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.zig").DisplayChangeEventHandler;
const DisplayChangeEventListener = @import("org/allbinary/graphics/displayable/event/DisplayChangeEventListener.zig").DisplayChangeEventListener;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const BaseGDNodeStats = @import("org/allbinary/game/layout/BaseGDNodeStats.zig").BaseGDNodeStats;
const GDInitialVariables = @import("org/allbinary/game/layout/GDInitialVariables.zig").GDInitialVariables;
const GDNodeStatsFactory = @import("org/allbinary/game/layout/GDNodeStatsFactory.zig").GDNodeStatsFactory;
const GDObjectStrings = @import("org/allbinary/game/layout/GDObjectStrings.zig").GDObjectStrings;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const MyCanvas = @import("org/allbinary/graphics/displayable/MyCanvas.zig").MyCanvas;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const BaseMotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.zig").BaseMotionGestureEventListener;
const GDMotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.zig").GDMotionGestureEventListener;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AllBinaryEventObject = @import("org/allbinary/logic/util/event/AllBinaryEventObject.zig").AllBinaryEventObject;
const NullRunnable = @import("org/allbinary/thread/NullRunnable.zig").NullRunnable;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = SpecialAnimation.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = SpecialAnimation.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources;
const GDGlobalSpecialAnimationImageResources = SpecialAnimation.GDGlobalSpecialAnimationImageResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes;
const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes = @import("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.zig").GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GDGlobalsGDObjectsFactory = @import("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.zig").GDGlobalsGDObjectsFactory;
const GDGlobalsGDResources = @import("org/allbinary/game/canvas/GDGlobalsGDResources.zig").GDGlobalsGDResources;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutBuilder name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder";
    base: SpecialAnimation = undefined,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    pointFactory: ?*PointFactory = null,
    basicColorUtil: ?*BasicColorUtil = null,
    smallBasicColorCacheFactory: ?*SmallBasicColorCacheFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    objectStrings: ?*GDObjectStrings = null,
    gdNodeStatsFactory: ?*BaseGDNodeStats = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,
    gdGlobalsObjectsFactory: ?*GDGlobalsGDObjectsFactory = null,
    gdObjectsFactory: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = null,

    fn initFields(this: *Self) void {
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.basicColorUtil = Inheritance.upcast(?*BasicColorUtil, BasicColorUtil.getInstance());
        this.smallBasicColorCacheFactory = Inheritance.upcast(?*SmallBasicColorCacheFactory, SmallBasicColorCacheFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.objectStrings = Inheritance.upcast(?*GDObjectStrings, GDObjectStrings.getInstance());
        this.gdNodeStatsFactory = Inheritance.upcast(?*BaseGDNodeStats, GDNodeStatsFactory.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
        this.gdGlobalsObjectsFactory = Inheritance.upcast(?*GDGlobalsGDObjectsFactory, GDGlobalsGDObjectsFactory.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance());
    }
    

    pub fn createSpecialAnimationImageResources(self: *Self) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, String.literal("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
    }
    

    pub fn createSpecialAnimationTouchImageResources(self: *Self) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, String.literal("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
    }
    

    pub fn createSpecialAnimationGDResources(self: *Self) ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
    }
    

    pub fn createGlobalSpecialAnimationImageResources(self: *Self) ?*GDGlobalSpecialAnimationImageResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GDGlobalSpecialAnimationImageResources, GDGlobalSpecialAnimationImageResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ String.plus(Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION_LABEL").*, String.literal("GDGlobalSpecialAnimationImageResources")), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
    }
    

    pub fn createGlobalsSpecialAnimationGDResources(self: *Self) ?*GDGlobalsGDResources {
        _ = &amp;self;
        { // try
            return Inheritance.upcast(?*GDGlobalsGDResources, GDGlobalsGDResources.getInstanceOrCreate());
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        return null;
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
        Inheritance.construct(&amp;this.base, "create1", .{ AnimationBehavior.getInstance() });
        this.initFields();
        const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*);
        const scaleLayout: i32 = 1; _ = scaleLayout;
        const scaleTouchButtons: f32 = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 }); _ = scaleTouchButtons;
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "START").* }).?, "append", .{ String.literal(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ") }).?, "appendfloat", .{ scale }))), this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        // Java local class MouseBaseMotionGestureEventListener is declared with the class
        Inheritance.fieldPointer(this.globals.?, "eventListenerInterfaceLastPoint").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.globals.?, "eventListenerInterfaceLastPoint").*), Inheritance.createInner(MouseBaseMotionGestureEventListener, "create", .{  }, this));
        Inheritance.fieldPointer(this.globals.?, "lastPointGDNode").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.globals.?, "lastPointGDNode").*), Inheritance.upcast(?*GDNode, Anonymous1.create(this, -21310)));
        Inheritance.fieldPointer(this.globals.?, "mouseButtonGDNode_22392").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.globals.?, "mouseButtonGDNode_22392").*), Inheritance.upcast(?*GDNode, Anonymous2.create(this, -22392)));
        var externalEventNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes = null;
        var externalLayoutNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes = null;
        var externalActionNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes = null;
        var externalConditionNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes = null;
        var externalOtherEventNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes = null;
        var externalObjectEventNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes = null;
        var actionNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes = null;
        var conditionNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes = null;
        var otherEventNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes = null;
        var objectEventNodes: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes = null;
        const nodeArray: []?*GDNode = Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*;
        const size: i32 = @as(i32, @intCast(nodeArray.len)); _ = size;
        const globalImageResources: ?*GDGlobalSpecialAnimationImageResources = Inheritance.upcast(?*GDGlobalSpecialAnimationImageResources, Inheritance.call(this, "createGlobalSpecialAnimationImageResources", .{  })); _ = globalImageResources;
        const imageResources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, Inheritance.call(this, "createSpecialAnimationImageResources", .{  }));
        const touchImageResources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources, Inheritance.call(this, "createSpecialAnimationTouchImageResources", .{  })); _ = touchImageResources;
        const globalResources: ?*GDGlobalsGDResources = Inheritance.upcast(?*GDGlobalsGDResources, Inheritance.call(this, "createGlobalsSpecialAnimationGDResources", .{  })); _ = globalResources;
        const resources: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, Inheritance.call(this, "createSpecialAnimationGDResources", .{  }));
        externalEventNodes = Inheritance.upcast(@TypeOf(externalEventNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance());
        externalLayoutNodes = Inheritance.upcast(@TypeOf(externalLayoutNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance());
        externalActionNodes = Inheritance.upcast(@TypeOf(externalActionNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance());
        externalConditionNodes = Inheritance.upcast(@TypeOf(externalConditionNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance());
        externalOtherEventNodes = Inheritance.upcast(@TypeOf(externalOtherEventNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance());
        externalObjectEventNodes = Inheritance.upcast(@TypeOf(externalObjectEventNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance());
        actionNodes = Inheritance.upcast(@TypeOf(actionNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance());
        conditionNodes = Inheritance.upcast(@TypeOf(conditionNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance());
        otherEventNodes = Inheritance.upcast(@TypeOf(otherEventNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance());
        objectEventNodes = Inheritance.upcast(@TypeOf(objectEventNodes), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance());
        { // try
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance().?, "init", .{ imageResources, resources });
            _ = Inheritance.call(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance().?, "init", .{ imageResources, resources });
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "EXCEPTION").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        _ = Inheritance.call(this, "build", .{  });
        _ = Inheritance.call(Inheritance.fieldPointer(this, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "END").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").* });
        Inheritance.bindOverrides(this);
    }
    

    pub fn build(self: *Self) void {
        { // try
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "START").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
            const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*); _ = scale;
            const scaleLayout: i32 = 1; _ = scaleLayout;
            const scaleTouchButtons: f32 = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 }); _ = scaleTouchButtons;
            const tempGameLayerUtil: ?*TempGameLayerUtil = Inheritance.upcast(?*TempGameLayerUtil, TempGameLayerUtil.getInstance()); _ = tempGameLayerUtil;
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[717]),2))-65536"/><xsl:text>").*)].?, "process", .{  });
            if (Object.isNull(Inheritance.fieldPointer(self.globals.?, "anyKeyProcessorArray").*[@intCast(0)])) {
                Inheritance.fieldPointer(self.globals.?, "anyKeyProcessorArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.globals.?, "anyKeyProcessorArray").*[@intCast(0)]), GameInputProcessor.getInstance());
            }
            _ = Inheritance.callStatic(GameInputProcessorUtil, "init", .{ Inheritance.fieldPointer(self.globals.?, "inputProcessorArray").* });
            _ = Inheritance.callStatic(GameInputProcessorUtil, "init", .{ Inheritance.fieldPointer(self.globals.?, "unmappedInputProcessorArray").* });
            _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.literal("DepartScene - completed newCanvas is now false"), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
            Inheritance.fieldPointer(self.gameGlobalsFactory.?, "newCanvas").* = false;
            Inheritance.fieldPointer(Inheritance.fieldPointer(self.globals.?, "eventListenerInterfaceLastPoint").*.?, "initialized").* = true;
        }
        // catch (Exception e):
//             _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "END").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
    }

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder$1";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,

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
            Inheritance.bindOverrides(this);
            return this;
        }
            

            // throws Exception
            pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                _ = motionGestureEvent;
                _ = lastMotionGestureInput;
                _ = &amp;self;
                return true;
            }
    };

    // Java anonymous class body: new GDNode() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder$2";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,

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
            Inheritance.bindOverrides(this);
            return this;
        }
            

            // throws Exception
            pub fn processMotion(jself: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                return Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2))-65536"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            

            // throws Exception
            pub fn processReleased(jself: *Self1) bool {
                const self = jself.jouter.?;
                _ = &amp;self;
                _ = &amp;jself;
                return Inheritance.call(Inheritance.fieldPointer(jself.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(jself.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2))-65536"/><xsl:text>").*)].?, "processReleased", .{  });
            }
    };

            const MouseBaseMotionGestureEventListener = struct {
            const Self1 = @This();
            pub const java_name = "org.allbinary.game.canvas.MouseBaseMotionGestureEventListener";
            base: GDMotionGestureEventListener = undefined,
            jouter: ?*Self = null,
            gameGlobalsFactory: ?*GameGlobalsFactory = null,
            globals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,

    fn initFields(this: *Self1) void {
                this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
                this.globals = Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance());
    }

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
        this.initFields();
        Inheritance.bindOverrides(this);
    }
            

            pub fn onMotionGestureEvent(self: *Self1, motionGestureEvent: ?*MotionGestureEvent) void {
                { // try
                    if (!Inheritance.fieldPointer(self, "initialized").*) {
                        return;
                    }
                    Inheritance.fieldPointer(self.gameGlobalsFactory.?, "point").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobalsFactory.?, "point").*), Inheritance.call(motionGestureEvent.?, "getCurrentPoint", .{  }));
                    _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "motionEventListOfList").*[@intCast(Inheritance.fieldPointer(self.globals.?, "inUseMotionEventListIndex").*)].?, "add", .{ motionGestureEvent });
                }
                // catch (Exception e):
//                     const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance()); _ = logUtil;
//                     const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                     _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "PROCESS").*, e });
            }
            

            pub fn onScrolledMotionGestureEvent(self: *Self1, motionGestureEvent: ?*MotionGestureEvent) void {
                _ = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "scrollingMotionEventListOfList").*[@intCast(Inheritance.fieldPointer(self.globals.?, "inUseScrollingMotionEventListIndex").*)].?, "add", .{ motionGestureEvent });
            }
        };
};</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown scene structure</xsl:message></xsl:otherwise></xsl:choose>
</xsl:template>
</xsl:stylesheet>
