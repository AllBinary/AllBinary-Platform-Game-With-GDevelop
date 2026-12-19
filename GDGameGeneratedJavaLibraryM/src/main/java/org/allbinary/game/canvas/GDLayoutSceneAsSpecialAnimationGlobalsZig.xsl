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
<xsl:text>//game
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const JSONTokener = @import("org/json/me/JSONTokener.zig").JSONTokener;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const CustomTextAnimation = @import("org/allbinary/animation/text/CustomTextAnimation.zig").CustomTextAnimation;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const GroupFactory = @import("org/allbinary/game/identification/GroupFactory.zig").GroupFactory;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const DestroyOutsideBehavior = @import("org/allbinary/game/layer/behavior/DestroyOutsideBehavior.zig").DestroyOutsideBehavior;
const GDBehavior = @import("org/allbinary/game/layer/behavior/GDBehavior.zig").GDBehavior;
const SWTUtil = @import("org/allbinary/game/layer/SWTUtil.zig").SWTUtil;
const GDGameLayerStrings = @import("org/allbinary/game/layer/GDGameLayerStrings.zig").GDGameLayerStrings;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDNodes = @import("org/allbinary/game/layout/GDNodes.zig").GDNodes;
const GDNodeUtil = @import("org/allbinary/game/layout/GDNodeUtil.zig").GDNodeUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>MotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>MotionGestureEventListener.zig").</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>MotionGestureEventListener;
const GDMotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.zig").GDMotionGestureEventListener;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const LayerManagerEvent = @import("org/allbinary/layer/event/LayerManagerEvent.zig").LayerManagerEvent;
const LayerManagerEventHandler = @import("org/allbinary/layer/event/LayerManagerEventHandler.zig").LayerManagerEventHandler;
const LayerManagerEventListener = @import("org/allbinary/layer/event/LayerManagerEventListener.zig").LayerManagerEventListener;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const EventListenerInterface = @import("org/allbinary/logic/util/event/EventListenerInterface.zig").EventListenerInterface;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutGlobals name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals";
    base: GDSceneGlobals = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    stringUtil: ?*StringUtil = null,
    EMPTY_STRING: ?*String = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    groupFactory: ?*GroupFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    pointFactory: ?*PointFactory = null,
    gdNodeUtil: ?*GDNodeUtil = null,
    touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
    PROCESS_RELEASE: ?*String = null,
    highscoreSubmissionComplete: bool = false,
    </xsl:text><xsl:value-of select="/game/externalLayouts[1]/name"/><xsl:text>GDNode: ?*GDNode = null,
    </xsl:text><xsl:value-of select="/game/externalLayouts[2]/name"/><xsl:text>GDNode: ?*GDNode = null,
    graphics: ?*Graphics = null,
    </xsl:text><xsl:value-of select="translate($scene/objectsGroups[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_GROUPS_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerListOfList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerRemoveListOfList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>CacheGDGameLayerListOfList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDConditionWithGroupActionsList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    INVADER: ?*String = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>: ?*String = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    destroyOutsideBehavior: ?*GDBehavior = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    SPRITE: ?*String = null,
    TEXTOBJECT__TEXT: ?*String = null,
    </xsl:text><xsl:value-of select="$scene/variables[1]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="$scene/variables[2]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="$scene/variables[3]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="$scene/variables[4]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="$scene/variables[5]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="$scene/variables[6]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="$scene/variables[7]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="$scene/variables[8]/name"/><xsl:text>: i64 = 0,
    </xsl:text><xsl:value-of select="$scene/variables[9]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="$scene/variables[10]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="$scene/variables[11]/name"/><xsl:text>: i32 = 0,
    </xsl:text><xsl:value-of select="$scene/variables[12]/name"/><xsl:text>: i32 = 0,
    InvaderTimerTimeDelayHelper: ?*TimeDelayHelper = null,
    mouseButtonGDNode_19564: ?*GDNode = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>TimerTimeDelayHelper: ?*TimeDelayHelper = null,
    eventListenerInterfaceLastPoint: ?*GDMotionGestureEventListener = null,
    lastPointGDNode: ?*GDNode = null,
    inUseMotionEventListIndex: i32 = 0,
    processingMotionEventListIndex: i32 = 0,
    motionEventListOfList: []?*BasicArrayList = &amp;.{},
    inUseScrollingMotionEventListIndex: i32 = 0,
    processingScrollingMotionEventListIndex: i32 = 0,
    scrollingMotionEventListOfList: []?*BasicArrayList = &amp;.{},
    lastMotionGestureInput: ?*MotionGestureInput = null,
    lastScrollingMotionGestureInput: ?*MotionGestureInput = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    layerManagerEventListener: ?*LayerManagerEventListener = null,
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
        Inheritance.clinit(GDSceneGlobals);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.EMPTY_STRING = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.groupFactory = Inheritance.upcast(?*GroupFactory, GroupFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.gdNodeUtil = Inheritance.upcast(?*GDNodeUtil, GDNodeUtil.getInstance());
        this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
        this.PROCESS_RELEASE = String.literal("processReleased");
        this.highscoreSubmissionComplete = false;
        this.</xsl:text><xsl:value-of select="/game/externalLayouts[1]/name"/><xsl:text>GDNode = Inheritance.upcast(?*GDNode, Inheritance.fieldPointer(this.gdNodeUtil.?, "NULL_GDNODE").*);
        this.</xsl:text><xsl:value-of select="/game/externalLayouts[2]/name"/><xsl:text>GDNode = Inheritance.upcast(?*GDNode, Inheritance.fieldPointer(this.gdNodeUtil.?, "NULL_GDNODE").*);
        this.graphics = Graphics.create();
        this.</xsl:text><xsl:value-of select="translate($scene/objectsGroups[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_GROUPS_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GroupInterface = Inheritance.upcast(?*Group, Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objectsGroups[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_GROUPS_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerListOfList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerRemoveListOfList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>CacheGDGameLayerListOfList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDConditionWithGroupActionsList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.INVADER = String.literal("Invader");
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text> = String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.destroyOutsideBehavior = Inheritance.upcast(?*GDBehavior, DestroyOutsideBehavior.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>");
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.SPRITE = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gameGlobals.?, "SPRITE").*);
        this.TEXTOBJECT__TEXT = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gameGlobals.?, "TEXTOBJECT__TEXT").*);
        this.</xsl:text><xsl:value-of select="$scene/variables[1]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[1]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="$scene/variables[2]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[2]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="$scene/variables[3]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[3]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="$scene/variables[4]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[4]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="$scene/variables[5]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[5]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="$scene/variables[6]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[6]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="$scene/variables[7]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[7]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="$scene/variables[8]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[8]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="$scene/variables[9]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[9]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="$scene/variables[10]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[10]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="$scene/variables[11]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[11]/value"/><xsl:text>;
        this.</xsl:text><xsl:value-of select="$scene/variables[12]/name"/><xsl:text> = </xsl:text><xsl:value-of select="$scene/variables[12]/value"/><xsl:text>;
        this.InvaderTimerTimeDelayHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ Inheritance.number(i32, (Inheritance.divide(Inheritance.arithmetic(.multiply, 1000, Inheritance.call(this.gdUtil.?, "Variable", .{ this.</xsl:text><xsl:value-of select="$scene/variables[3]/name"/><xsl:text> })), Inheritance.call(this.gdUtil.?, "GlobalVariable", .{ Inheritance.fieldPointer(this.gameGlobals.?, "</xsl:text><xsl:value-of select="/game/variables[3]/name"/><xsl:text>").* })))) });
        this.mouseButtonGDNode_19564 = Inheritance.upcast(?*GDNode, Inheritance.fieldPointer(this.gdNodeUtil.?, "NULL_GDNODE").*);
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>TimerTimeDelayHelper = Inheritance.callStatic(TimeDelayHelper, "create1", .{ (1000 * 15) });
        this.eventListenerInterfaceLastPoint = Inheritance.upcast(?*GDMotionGestureEventListener, (jclinit_N74842: { Inheritance.clinit(GDMotionGestureEventListener); break :jclinit_N74842 Inheritance.Declaring(GDMotionGestureEventListener, "NULL_GD_MOTION_GESTURE_EVENT_LISTENER").NULL_GD_MOTION_GESTURE_EVENT_LISTENER; }));
        this.lastPointGDNode = Inheritance.upcast(?*GDNode, Inheritance.fieldPointer(this.gdNodeUtil.?, "NULL_GDNODE").*);
        this.inUseMotionEventListIndex = 0;
        this.processingMotionEventListIndex = 0;
        this.motionEventListOfList = (allocator.dupe(?*BasicArrayList, &amp;[_]?*BasicArrayList{ Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()) }) catch unreachable);
        this.inUseScrollingMotionEventListIndex = 0;
        this.processingScrollingMotionEventListIndex = 0;
        this.scrollingMotionEventListOfList = (allocator.dupe(?*BasicArrayList, &amp;[_]?*BasicArrayList{ Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()) }) catch unreachable);
        this.lastMotionGestureInput = Inheritance.upcast(?*MotionGestureInput, Inheritance.fieldPointer(this.touchMotionGestureFactory.?, "NO_MOTION").*);
        this.lastScrollingMotionGestureInput = Inheritance.upcast(?*MotionGestureInput, Inheritance.fieldPointer(this.touchMotionGestureFactory.?, "NO_MOTION").*);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        
    }
    

    pub fn getInstanceOrCreate() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals {
        Self.jclinit();
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.create());
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance)));
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance)));
    }
    

    pub fn reset(self: *Self) void {
        self.</xsl:text><xsl:value-of select="$scene/variables[1]/name"/><xsl:text> = 0;
        self.</xsl:text><xsl:value-of select="$scene/variables[2]/name"/><xsl:text> = 0;
        self.</xsl:text><xsl:value-of select="$scene/variables[3]/name"/><xsl:text> = 0;
        self.</xsl:text><xsl:value-of select="$scene/variables[4]/name"/><xsl:text> = 0;
        self.</xsl:text><xsl:value-of select="$scene/variables[5]/name"/><xsl:text> = 0;
        self.</xsl:text><xsl:value-of select="$scene/variables[6]/name"/><xsl:text> = 0;
        self.</xsl:text><xsl:value-of select="$scene/variables[7]/name"/><xsl:text> = 0;
        self.</xsl:text><xsl:value-of select="$scene/variables[8]/name"/><xsl:text> = 0;
        self.</xsl:text><xsl:value-of select="$scene/variables[9]/name"/><xsl:text> = 0;
        self.</xsl:text><xsl:value-of select="$scene/variables[10]/name"/><xsl:text> = 0;
        self.</xsl:text><xsl:value-of select="$scene/variables[11]/name"/><xsl:text> = 0;
        self.</xsl:text><xsl:value-of select="$scene/variables[12]/name"/><xsl:text> = 0;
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
        Inheritance.construct(&amp;this.base, "create", .{});
        this.initFields();
        const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*); _ = scale;
        const scaleLayout: i32 = 1; _ = scaleLayout;
        const scaleTouchButtons: f32 = 1.0; _ = scaleTouchButtons;
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerListOfList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerRemoveListOfList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RemoveList });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>CacheGDGameLayerListOfList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>CacheGDGameLayerList });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerListOfList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerRemoveListOfList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RemoveList });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>CacheGDGameLayerListOfList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CacheGDGameLayerList });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerListOfList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>GDGameLayerRemoveListOfList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RemoveList });
        _ = Inheritance.call(this.</xsl:text><xsl:value-of select="$scene/objectsGroups[1]/name"/><xsl:text>CacheGDGameLayerListOfList.?, "add", .{ this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CacheGDGameLayerList });
        const layerManagerEventHandler: ?*LayerManagerEventHandler = Inheritance.upcast(?*LayerManagerEventHandler, LayerManagerEventHandler.getInstance());
        // Java local class LayoutSceneLayerManagerEventListener is declared with the class
        this.layerManagerEventListener = Inheritance.upcast(@TypeOf(this.layerManagerEventListener), Inheritance.createInner(LayoutSceneLayerManagerEventListener, "create1", .{ this }, this));
        _ = Inheritance.call(layerManagerEventHandler.?, "addListener", .{ this.layerManagerEventListener });
        Inheritance.bindOverrides(this);
    }
    

    pub fn layerManagerEventListenerRemove(self: *Self, layerInterface: ?*AllBinaryLayer) void {
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
    }

            const LayoutSceneLayerManagerEventListener = struct {
            const Self1 = @This();
            pub const java_name = "org.allbinary.game.canvas.LayoutSceneLayerManagerEventListener";
            base: LayerManagerEventListener = undefined,
            jouter: ?*Self = null,
            gdGameGlobals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,

    fn initFields(this: *Self1) void {
        _ = this;
                
    }
            

            pub fn create1(gdGameGlobals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals) *Self1 {
                const this = allocator.create(Self1) catch unreachable;
                this.* = .{};
                Inheritance.setDynamic(this);
                this.jinit1(gdGameGlobals);
                return this;
            }

            pub fn jinit1(this: *Self1, gdGameGlobals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals) void {
                _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
                this.initFields();
                this.gdGameGlobals = gdGameGlobals;
                Inheritance.bindOverrides(this);
            }
            

            // throws Exception
            pub fn onDeleteLayerManagerEvent(self: *Self1, layerManagerEvent: ?*LayerManagerEvent) void {
                const layerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(layerManagerEvent.?, "getLayerInterface", .{  }));
                _ = Inheritance.call(self.gdGameGlobals.?, "layerManagerEventListenerRemove", .{ layerInterface });
            }
        };
};</xsl:text></xsl:when>
<xsl:when test="$index=1">
<xsl:text>//game
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Font = @import("javax/microedition/lcdui/Font.zig").Font;
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const JSONTokener = @import("org/json/me/JSONTokener.zig").JSONTokener;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const CustomTextAnimation = @import("org/allbinary/animation/text/CustomTextAnimation.zig").CustomTextAnimation;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const Group = @import("org/allbinary/game/identification/Group.zig").Group;
const GroupFactory = @import("org/allbinary/game/identification/GroupFactory.zig").GroupFactory;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const DestroyOutsideBehavior = @import("org/allbinary/game/layer/behavior/DestroyOutsideBehavior.zig").DestroyOutsideBehavior;
const GDBehavior = @import("org/allbinary/game/layer/behavior/GDBehavior.zig").GDBehavior;
const SWTUtil = @import("org/allbinary/game/layer/SWTUtil.zig").SWTUtil;
const GDGameLayerStrings = @import("org/allbinary/game/layer/GDGameLayerStrings.zig").GDGameLayerStrings;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDNodes = @import("org/allbinary/game/layout/GDNodes.zig").GDNodes;
const GDNodeUtil = @import("org/allbinary/game/layout/GDNodeUtil.zig").GDNodeUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const BaseMotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.zig").BaseMotionGestureEventListener;
const GDMotionGestureEventListener = @import("org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.zig").GDMotionGestureEventListener;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const LayerManagerEvent = @import("org/allbinary/layer/event/LayerManagerEvent.zig").LayerManagerEvent;
const LayerManagerEventHandler = @import("org/allbinary/layer/event/LayerManagerEventHandler.zig").LayerManagerEventHandler;
const LayerManagerEventListener = @import("org/allbinary/layer/event/LayerManagerEventListener.zig").LayerManagerEventListener;
const TouchMotionGestureFactory = @import("org/allbinary/input/motion/gesture/TouchMotionGestureFactory.zig").TouchMotionGestureFactory;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const EventListenerInterface = @import("org/allbinary/logic/util/event/EventListenerInterface.zig").EventListenerInterface;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;

//LayoutGlobals name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals";
    base: GDSceneGlobals = undefined,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    stringUtil: ?*StringUtil = null,
    EMPTY_STRING: ?*String = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    groupFactory: ?*GroupFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    pointFactory: ?*PointFactory = null,
    gdNodeUtil: ?*GDNodeUtil = null,
    touchMotionGestureFactory: ?*TouchMotionGestureFactory = null,
    PROCESS_RELEASE: ?*String = null,
    highscoreSubmissionComplete: bool = false,
    graphics: ?*Graphics = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RemoveList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDInstanceGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CacheGDGameLayerList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME: ?*String = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    SPRITE: ?*String = null,
    TEXTOBJECT__TEXT: ?*String = null,
    mouseButtonGDNode_22392: ?*GDNode = null,
    eventListenerInterfaceLastPoint: ?*GDMotionGestureEventListener = null,
    lastPointGDNode: ?*GDNode = null,
    inUseMotionEventListIndex: i32 = 0,
    processingMotionEventListIndex: i32 = 0,
    motionEventListOfList: []?*BasicArrayList = &amp;.{},
    inUseScrollingMotionEventListIndex: i32 = 0,
    processingScrollingMotionEventListIndex: i32 = 0,
    scrollingMotionEventListOfList: []?*BasicArrayList = &amp;.{},
    lastMotionGestureInput: ?*MotionGestureInput = null,
    lastScrollingMotionGestureInput: ?*MotionGestureInput = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GroupInterface: ?*Group = null,
    </xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    </xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerDestroyedList: ?*BasicArrayList = null,
    layerManagerEventListener: ?*LayerManagerEventListener = null,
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
        Inheritance.clinit(GDSceneGlobals);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.EMPTY_STRING = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.stringUtil.?, "EMPTY_STRING").*);
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.groupFactory = Inheritance.upcast(?*GroupFactory, GroupFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.pointFactory = Inheritance.upcast(?*PointFactory, PointFactory.getInstance());
        this.gdNodeUtil = Inheritance.upcast(?*GDNodeUtil, GDNodeUtil.getInstance());
        this.touchMotionGestureFactory = Inheritance.upcast(?*TouchMotionGestureFactory, TouchMotionGestureFactory.getInstance());
        this.PROCESS_RELEASE = String.literal("processReleased");
        this.highscoreSubmissionComplete = false;
        this.graphics = Graphics.create();
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RemoveList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>RectangleList = Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create());
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDInstanceGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>CacheGDGameLayerList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>");
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.SPRITE = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gameGlobals.?, "SPRITE").*);
        this.TEXTOBJECT__TEXT = Inheritance.upcast(?*String, Inheritance.fieldPointer(this.gameGlobals.?, "TEXTOBJECT__TEXT").*);
        this.mouseButtonGDNode_22392 = Inheritance.upcast(?*GDNode, Inheritance.fieldPointer(this.gdNodeUtil.?, "NULL_GDNODE").*);
        this.eventListenerInterfaceLastPoint = Inheritance.upcast(?*GDMotionGestureEventListener, (jclinit_N70170: { Inheritance.clinit(GDMotionGestureEventListener); break :jclinit_N70170 Inheritance.Declaring(GDMotionGestureEventListener, "NULL_GD_MOTION_GESTURE_EVENT_LISTENER").NULL_GD_MOTION_GESTURE_EVENT_LISTENER; }));
        this.lastPointGDNode = Inheritance.upcast(?*GDNode, Inheritance.fieldPointer(this.gdNodeUtil.?, "NULL_GDNODE").*);
        this.inUseMotionEventListIndex = 0;
        this.processingMotionEventListIndex = 0;
        this.motionEventListOfList = (allocator.dupe(?*BasicArrayList, &amp;[_]?*BasicArrayList{ Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()) }) catch unreachable);
        this.inUseScrollingMotionEventListIndex = 0;
        this.processingScrollingMotionEventListIndex = 0;
        this.scrollingMotionEventListOfList = (allocator.dupe(?*BasicArrayList, &amp;[_]?*BasicArrayList{ Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()), Inheritance.upcast(?*BasicArrayList, BasicArrayListD.create()) }) catch unreachable);
        this.lastMotionGestureInput = Inheritance.upcast(?*MotionGestureInput, Inheritance.fieldPointer(this.touchMotionGestureFactory.?, "NO_MOTION").*);
        this.lastScrollingMotionGestureInput = Inheritance.upcast(?*MotionGestureInput, Inheritance.fieldPointer(this.touchMotionGestureFactory.?, "NO_MOTION").*);
        
        
        
        
        
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GDGameLayerDestroyedList = Inheritance.callStatic(BasicArrayList, "create1", .{ Inheritance.fieldPointer(this.nullUtil.?, "NULL_OBJECT_ARRAY").* });
        
    }
    

    pub fn getInstanceOrCreate() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals {
        Self.jclinit();
        if (Object.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance = Inheritance.upcast(@TypeOf(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.create());
        }
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance)));
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, Inheritance.cast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance)));
    }
    

    pub fn reset(self: *Self) void {
        _ = &amp;self;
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
        Inheritance.construct(&amp;this.base, "create", .{});
        this.initFields();
        const scale: f32 = Inheritance.number(f32, Inheritance.fieldPointer(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().?, "scale").*); _ = scale;
        const scaleLayout: i32 = 1; _ = scaleLayout;
        const scaleTouchButtons: f32 = Inheritance.call(GDConfig.getInstance().?, "getGameScale", .{ 1.0, 1.0, 1.0 }); _ = scaleTouchButtons;
        this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GroupInterface = Inheritance.upcast(@TypeOf(this.</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>GroupInterface), Inheritance.call(this.groupFactory.?, "getNextGroupByName", .{ this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_OBJECT_NAME }));
        const layerManagerEventHandler: ?*LayerManagerEventHandler = Inheritance.upcast(?*LayerManagerEventHandler, LayerManagerEventHandler.getInstance());
        // Java local class LayoutSceneLayerManagerEventListener is declared with the class
        this.layerManagerEventListener = Inheritance.upcast(@TypeOf(this.layerManagerEventListener), Inheritance.createInner(LayoutSceneLayerManagerEventListener, "create1", .{ this }, this));
        _ = Inheritance.call(layerManagerEventHandler.?, "addListener", .{ this.layerManagerEventListener });
        Inheritance.bindOverrides(this);
    }
    

    pub fn layerManagerEventListenerRemove(self: *Self, layerInterface: ?*AllBinaryLayer) void {
        if (Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerDestroyedList.?, "contains", .{ layerInterface })) {
            _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>GDGameLayerDestroyedList.?, "remove", .{ layerInterface });
            if (!Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>CacheGDGameLayerList.?, "contains", .{ layerInterface })) {
                _ = Inheritance.call(self.</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>CacheGDGameLayerList.?, "add", .{ layerInterface });
            } else {
            }
        }
    }

            const LayoutSceneLayerManagerEventListener = struct {
            const Self1 = @This();
            pub const java_name = "org.allbinary.game.canvas.LayoutSceneLayerManagerEventListener";
            base: LayerManagerEventListener = undefined,
            jouter: ?*Self = null,
            gdGameGlobals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null,

    fn initFields(this: *Self1) void {
        _ = this;
                
    }
            

            pub fn create1(gdGameGlobals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals) *Self1 {
                const this = allocator.create(Self1) catch unreachable;
                this.* = .{};
                Inheritance.setDynamic(this);
                this.jinit1(gdGameGlobals);
                return this;
            }

            pub fn jinit1(this: *Self1, gdGameGlobals: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals) void {
                _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create", .{});
                this.initFields();
                this.gdGameGlobals = gdGameGlobals;
                Inheritance.bindOverrides(this);
            }
            

            // throws Exception
            pub fn onDeleteLayerManagerEvent(self: *Self1, layerManagerEvent: ?*LayerManagerEvent) void {
                const layerInterface: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, Inheritance.call(layerManagerEvent.?, "getLayerInterface", .{  }));
                _ = Inheritance.call(self.gdGameGlobals.?, "layerManagerEventListenerRemove", .{ layerInterface });
            }
        };
};</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown scene structure</xsl:message></xsl:otherwise></xsl:choose>
</xsl:template>
</xsl:stylesheet>
