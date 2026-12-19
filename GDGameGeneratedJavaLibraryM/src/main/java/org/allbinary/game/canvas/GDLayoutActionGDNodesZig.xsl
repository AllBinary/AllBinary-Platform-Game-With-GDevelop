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
<xsl:variable name="id0" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($actions[22]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($actions[23]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($actions[24]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($actions[25]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($actions[26]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($actions[27]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($actions[28]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($actions[29]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($actions[30]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($actions[31]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($actions[32]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($actions[33]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($actions[35]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($actions[36]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($actions[37]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($actions[39]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($actions[40]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($actions[41]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($actions[42]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($actions[45]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($actions[46]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($actions[47]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($actions[48]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($actions[49]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($actions[52]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($actions[53]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($actions[54]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($actions[57]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($actions[58]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($actions[59]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($actions[63]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($actions[64]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($actions[65]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($actions[66]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($actions[67]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($actions[68]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($actions[69]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($actions[70]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($actions[71]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($actions[72]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($actions[73]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($actions[74]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[75]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[76]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($actions[78]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($actions[79]),2)) - 65536"/>
<xsl:variable name="id79" select="number(substring(generate-id($actions[80]),2)) - 65536"/>
<xsl:variable name="id80" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id81" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id82" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id83" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id84" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id85" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="id86" select="number(substring(generate-id($actions[87]),2)) - 65536"/>
<xsl:variable name="id87" select="number(substring(generate-id($actions[88]),2)) - 65536"/>
<xsl:variable name="id88" select="number(substring(generate-id($actions[89]),2)) - 65536"/>
<xsl:variable name="id89" select="number(substring(generate-id($actions[90]),2)) - 65536"/>
<xsl:variable name="id90" select="number(substring(generate-id($actions[91]),2)) - 65536"/>
<xsl:variable name="id91" select="number(substring(generate-id($actions[92]),2)) - 65536"/>
<xsl:variable name="id92" select="number(substring(generate-id($actions[93]),2)) - 65536"/>
<xsl:variable name="id93" select="number(substring(generate-id($actions[94]),2)) - 65536"/>
<xsl:variable name="id94" select="number(substring(generate-id($actions[95]),2)) - 65536"/>
<xsl:variable name="id95" select="number(substring(generate-id($actions[96]),2)) - 65536"/>
<xsl:variable name="id96" select="number(substring(generate-id($actions[97]),2)) - 65536"/>
<xsl:variable name="id97" select="number(substring(generate-id($actions[98]),2)) - 65536"/>
<xsl:variable name="id98" select="number(substring(generate-id($actions[99]),2)) - 65536"/>
<xsl:variable name="id99" select="number(substring(generate-id($actions[100]),2)) - 65536"/>
<xsl:variable name="id100" select="number(substring(generate-id($actions[101]),2)) - 65536"/>
<xsl:variable name="id101" select="number(substring(generate-id($actions[102]),2)) - 65536"/>
<xsl:variable name="id102" select="number(substring(generate-id($actions[103]),2)) - 65536"/>
<xsl:variable name="id103" select="number(substring(generate-id($actions[104]),2)) - 65536"/>
<xsl:variable name="id104" select="number(substring(generate-id($actions[105]),2)) - 65536"/>
<xsl:variable name="id105" select="number(substring(generate-id($actions[106]),2)) - 65536"/>
<xsl:variable name="id106" select="number(substring(generate-id($actions[107]),2)) - 65536"/>
<xsl:variable name="id107" select="number(substring(generate-id($actions[108]),2)) - 65536"/>
<xsl:variable name="id108" select="number(substring(generate-id($actions[109]),2)) - 65536"/>
<xsl:variable name="id109" select="number(substring(generate-id($actions[110]),2)) - 65536"/>
<xsl:variable name="id110" select="number(substring(generate-id($actions[111]),2)) - 65536"/>
<xsl:variable name="id111" select="number(substring(generate-id($actions[112]),2)) - 65536"/>
<xsl:variable name="id112" select="number(substring(generate-id($actions[113]),2)) - 65536"/>
<xsl:variable name="id113" select="number(substring(generate-id($actions[114]),2)) - 65536"/>
<xsl:variable name="id114" select="number(substring(generate-id($actions[115]),2)) - 65536"/>
<xsl:variable name="id115" select="number(substring(generate-id($actions[116]),2)) - 65536"/>
<xsl:variable name="id116" select="number(substring(generate-id($actions[117]),2)) - 65536"/>
<xsl:variable name="id117" select="number(substring(generate-id($actions[118]),2)) - 65536"/>
<xsl:variable name="id118" select="number(substring(generate-id($actions[119]),2)) - 65536"/>
<xsl:variable name="id119" select="number(substring(generate-id($actions[120]),2)) - 65536"/>
<xsl:variable name="id120" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="id121" select="number(substring(generate-id($actions[122]),2)) - 65536"/>
<xsl:variable name="id122" select="number(substring(generate-id($actions[123]),2)) - 65536"/>
<xsl:variable name="id123" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:variable name="id124" select="number(substring(generate-id($actions[125]),2)) - 65536"/>
<xsl:variable name="id125" select="number(substring(generate-id($actions[126]),2)) - 65536"/>
<xsl:variable name="id126" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id127" select="number(substring(generate-id($actions[128]),2)) - 65536"/>
<xsl:variable name="id128" select="number(substring(generate-id($actions[129]),2)) - 65536"/>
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
const GameCommandsFactory = @import("org/allbinary/game/commands/GameCommandsFactory.zig").GameCommandsFactory;
const GDGameCommandFactory = @import("org/allbinary/game/GDGameCommandFactory.zig").GDGameCommandFactory;
const GameInfo = @import("org/allbinary/game/GameInfo.zig").GameInfo;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDObjectFactory = @import("org/allbinary/game/layout/GDObjectFactory.zig").GDObjectFactory;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const GDPrimitiveDrawing = @import("org/allbinary/game/layer/GDPrimitiveDrawing.zig").GDPrimitiveDrawing;
const GDRectOnlyPrimitiveDrawing = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.zig").GDRectOnlyPrimitiveDrawing;
const GDPrimitiveDrawingLinesOnly = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.zig").GDPrimitiveDrawingLinesOnly;
const GDPrimitiveDrawingLinesOnlyAnimationFactory = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory.zig").GDPrimitiveDrawingLinesOnlyAnimationFactory;
const GDPrimitiveDrawingAnimationFactory = @import("org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory.zig").GDPrimitiveDrawingAnimationFactory;
const GDRectOnlyPrimitiveDrawingAnimationFactory = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory.zig").GDRectOnlyPrimitiveDrawingAnimationFactory;
const DragVelocityBehavior = @import("org/allbinary/game/physics/velocity/DragVelocityBehavior.zig").DragVelocityBehavior;
const NoDragVelocityBehavior = @import("org/allbinary/game/physics/velocity/NoDragVelocityBehavior.zig").NoDragVelocityBehavior;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const BasicHighScoresFactory = @import("org/allbinary/game/score/BasicHighScoresFactory.zig").BasicHighScoresFactory;
const HighScore = @import("org/allbinary/game/score/HighScore.zig").HighScore;
const HighScoreNamePersistanceSingleton = @import("org/allbinary/game/score/HighScoreNamePersistanceSingleton.zig").HighScoreNamePersistanceSingleton;
const HighScores = @import("org/allbinary/game/score/HighScores.zig").HighScores;
const HighScoresHelperBase = @import("org/allbinary/game/score/HighScoresHelperBase.zig").HighScoresHelperBase;
const HighScoresResultsListener = @import("org/allbinary/game/score/HighScoresResultsListener.zig").HighScoresResultsListener;
const HighScoreUtil = @import("org/allbinary/game/score/displayable/HighScoreUtil.zig").HighScoreUtil;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const MyCanvas = @import("org/allbinary/graphics/displayable/MyCanvas.zig").MyCanvas;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MyCommandsFactory = @import("org/allbinary/graphics/displayable/command/MyCommandsFactory.zig").MyCommandsFactory;
const VirtualKeyboardEventHandler = @import("org/allbinary/input/event/VirtualKeyboardEventHandler.zig").VirtualKeyboardEventHandler;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const NoDecimalTrigTable = @import("org/allbinary/math/NoDecimalTrigTable.zig").NoDecimalTrigTable;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const PlayerComposite = @import("org/allbinary/media/audio/PlayerComposite.zig").PlayerComposite;
const SecondaryThreadPool = @import("org/allbinary/thread/SecondaryThreadPool.zig").SecondaryThreadPool;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const PathFindingBehavior = @import("org/allbinary/game/layer/behavior/PathFindingBehavior.zig").PathFindingBehavior;
const CollidableDestroyableDamageableLayer = @import("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.zig").CollidableDestroyableDamageableLayer;
const PathFindingThreadPool = @import("org/allbinary/thread/PathFindingThreadPool.zig").PathFindingThreadPool;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action1GDNodes.zig").GD0Action1GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GD0Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD0Action0GDNodes.zig").GD0Action0GDNodes;
const GDGlobalSpecialAnimationImageResources = SpecialAnimation.GDGlobalSpecialAnimationImageResources;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

//LayoutAction name=Phase1
pub const GD0SpecialAnimationActionGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationActionGDNodes";
    base: SpecialAnimation = undefined,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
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
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, Inheritance.cast(?*AbeClientInformationInterface, (jclinit_N73630: { Inheritance.clinit(GDGameSoftwareInfo); break :jclinit_N73630 Inheritance.Declaring(GDGameSoftwareInfo, "TEMP_HACK_CLIENT_INFORMATION").TEMP_HACK_CLIENT_INFORMATION; })));
    }
    

    pub fn getInstance() ?*GD0SpecialAnimationActionGDNodes {
        Self.jclinit();
        if (Object.same(GD0SpecialAnimationActionGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD0SpecialAnimationActionGDNodes.instance = Inheritance.upcast(@TypeOf(GD0SpecialAnimationActionGDNodes.instance), GD0SpecialAnimationActionGDNodes.create());
        }
        return Inheritance.upcast(?*GD0SpecialAnimationActionGDNodes, Inheritance.upcast(?*GD0SpecialAnimationActionGDNodes, Inheritance.cast(?*GD0SpecialAnimationActionGDNodes, GD0SpecialAnimationActionGDNodes.instance)));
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
            const globalImageResources: ?*GDGlobalSpecialAnimationImageResources = Inheritance.upcast(?*GDGlobalSpecialAnimationImageResources, GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()); _ = globalImageResources;
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id0"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id1"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id2"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id3"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id4"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id5"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id6"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id7"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id8"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id9"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id10"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id11"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id12"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id13"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id14"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id15"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id16"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id17"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id18"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id19"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id20"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id21"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id22"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id23"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id24"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id25"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id26"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id27"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id28"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id29"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id30"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id31"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id32"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id33"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id34"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id35"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id36"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id37"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id38"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id39"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id40"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id41"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id42"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id43"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id44"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id45"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id46"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id47"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id48"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id49"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id50"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id51"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id52"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id53"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id54"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id55"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id56"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id57"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id58"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id59"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id60"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id61"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id62"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id63"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id64"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id65"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id66"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id67"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id68"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id69"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id70"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id71"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id72"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id73"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id74"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id75"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id76"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id77"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id78"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id79"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id80"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id81"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id82"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id83"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id84"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id85"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id86"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id87"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id88"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id89"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id90"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id91"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id92"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id93"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id94"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id95"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id96"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id97"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id98"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id99"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id100"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id101"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id102"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id103"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id104"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id105"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id106"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id107"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id108"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id109"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id110"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id111"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id112"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id113"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id114"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id115"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id116"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id117"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id118"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id119"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id120"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id121"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id122"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id123"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id124"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id125"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id126"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id127"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id128"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>").*);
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
// const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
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
const GameCommandsFactory = @import("org/allbinary/game/commands/GameCommandsFactory.zig").GameCommandsFactory;
const GDGameCommandFactory = @import("org/allbinary/game/GDGameCommandFactory.zig").GDGameCommandFactory;
const GameInfo = @import("org/allbinary/game/GameInfo.zig").GameInfo;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const AllBinaryGameCanvas = @import("org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.zig").AllBinaryGameCanvas;
const GameInputProcessor = @import("org/allbinary/game/input/GameInputProcessor.zig").GameInputProcessor;
const InputFactory = @import("org/allbinary/game/input/InputFactory.zig").InputFactory;
const GameKeyEvent = @import("org/allbinary/game/input/event/GameKeyEvent.zig").GameKeyEvent;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const GDObjectFactory = @import("org/allbinary/game/layout/GDObjectFactory.zig").GDObjectFactory;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const GDConditionWithGroupActions = @import("org/allbinary/game/layer/special/GDConditionWithGroupActions.zig").GDConditionWithGroupActions;
const GDPrimitiveDrawing = @import("org/allbinary/game/layer/GDPrimitiveDrawing.zig").GDPrimitiveDrawing;
const GDRectOnlyPrimitiveDrawing = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.zig").GDRectOnlyPrimitiveDrawing;
const GDPrimitiveDrawingLinesOnly = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.zig").GDPrimitiveDrawingLinesOnly;
const GDPrimitiveDrawingLinesOnlyAnimationFactory = @import("org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory.zig").GDPrimitiveDrawingLinesOnlyAnimationFactory;
const GDPrimitiveDrawingAnimationFactory = @import("org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory.zig").GDPrimitiveDrawingAnimationFactory;
const GDRectOnlyPrimitiveDrawingAnimationFactory = @import("org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory.zig").GDRectOnlyPrimitiveDrawingAnimationFactory;
const DragVelocityBehavior = @import("org/allbinary/game/physics/velocity/DragVelocityBehavior.zig").DragVelocityBehavior;
const NoDragVelocityBehavior = @import("org/allbinary/game/physics/velocity/NoDragVelocityBehavior.zig").NoDragVelocityBehavior;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const BasicHighScoresFactory = @import("org/allbinary/game/score/BasicHighScoresFactory.zig").BasicHighScoresFactory;
const HighScore = @import("org/allbinary/game/score/HighScore.zig").HighScore;
const HighScoreNamePersistanceSingleton = @import("org/allbinary/game/score/HighScoreNamePersistanceSingleton.zig").HighScoreNamePersistanceSingleton;
const HighScores = @import("org/allbinary/game/score/HighScores.zig").HighScores;
const HighScoresHelperBase = @import("org/allbinary/game/score/HighScoresHelperBase.zig").HighScoresHelperBase;
const HighScoresResultsListener = @import("org/allbinary/game/score/HighScoresResultsListener.zig").HighScoresResultsListener;
const HighScoreUtil = @import("org/allbinary/game/score/displayable/HighScoreUtil.zig").HighScoreUtil;
const PointFactory = @import("org/allbinary/graphics/PointFactory.zig").PointFactory;
const Rectangle = @import("org/allbinary/graphics/Rectangle.zig").Rectangle;
const ProgressCanvasFactory = @import("org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.zig").ProgressCanvasFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const SmallBasicColorCacheFactory = @import("org/allbinary/graphics/color/SmallBasicColorCacheFactory.zig").SmallBasicColorCacheFactory;
const BasicColorUtil = @import("org/allbinary/graphics/color/BasicColorUtil.zig").BasicColorUtil;
const MyCanvas = @import("org/allbinary/graphics/displayable/MyCanvas.zig").MyCanvas;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MyCommandsFactory = @import("org/allbinary/graphics/displayable/command/MyCommandsFactory.zig").MyCommandsFactory;
const VirtualKeyboardEventHandler = @import("org/allbinary/input/event/VirtualKeyboardEventHandler.zig").VirtualKeyboardEventHandler;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const AllBinaryLayerManager = @import("org/allbinary/layer/AllBinaryLayerManager.zig").AllBinaryLayerManager;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const Sound = @import("org/allbinary/media/audio/Sound.zig").Sound;
const NoDecimalTrigTable = @import("org/allbinary/math/NoDecimalTrigTable.zig").NoDecimalTrigTable;
const GameTickTimeDelayHelper = @import("org/allbinary/time/GameTickTimeDelayHelper.zig").GameTickTimeDelayHelper;
const GameTickTimeDelayHelperFactory = @import("org/allbinary/time/GameTickTimeDelayHelperFactory.zig").GameTickTimeDelayHelperFactory;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TsUtil = @import("org/allbinary/TsUtil.zig").TsUtil;
const PlayerComposite = @import("org/allbinary/media/audio/PlayerComposite.zig").PlayerComposite;
const SecondaryThreadPool = @import("org/allbinary/thread/SecondaryThreadPool.zig").SecondaryThreadPool;
const GDBehaviorUtil = @import("org/allbinary/game/layer/behavior/GDBehaviorUtil.zig").GDBehaviorUtil;
const PathFindingBehavior = @import("org/allbinary/game/layer/behavior/PathFindingBehavior.zig").PathFindingBehavior;
const CollidableDestroyableDamageableLayer = @import("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.zig").CollidableDestroyableDamageableLayer;
const PathFindingThreadPool = @import("org/allbinary/thread/PathFindingThreadPool.zig").PathFindingThreadPool;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GD1Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD1Action1GDNodes.zig").GD1Action1GDNodes;
const GD1Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD1Action0GDNodes.zig").GD1Action0GDNodes;
const GD1Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD1Action0GDNodes.zig").GD1Action0GDNodes;
const GD1Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD1Action0GDNodes.zig").GD1Action0GDNodes;
const GD1Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD1Action1GDNodes.zig").GD1Action1GDNodes;
const GD1Action1GDNodes = @import("org/allbinary/game/canvas/node/action/GD1Action1GDNodes.zig").GD1Action1GDNodes;
const GD1Action0GDNodes = @import("org/allbinary/game/canvas/node/action/GD1Action0GDNodes.zig").GD1Action0GDNodes;
const GDGlobalSpecialAnimationImageResources = SpecialAnimation.GDGlobalSpecialAnimationImageResources;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

//LayoutAction name=Title
pub const GD1SpecialAnimationActionGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD1SpecialAnimationActionGDNodes";
    base: SpecialAnimation = undefined,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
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
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, Inheritance.cast(?*AbeClientInformationInterface, (jclinit_N68750: { Inheritance.clinit(GDGameSoftwareInfo); break :jclinit_N68750 Inheritance.Declaring(GDGameSoftwareInfo, "TEMP_HACK_CLIENT_INFORMATION").TEMP_HACK_CLIENT_INFORMATION; })));
    }
    

    pub fn getInstance() ?*GD1SpecialAnimationActionGDNodes {
        Self.jclinit();
        if (Object.same(GD1SpecialAnimationActionGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD1SpecialAnimationActionGDNodes.instance = Inheritance.upcast(@TypeOf(GD1SpecialAnimationActionGDNodes.instance), GD1SpecialAnimationActionGDNodes.create());
        }
        return Inheritance.upcast(?*GD1SpecialAnimationActionGDNodes, Inheritance.upcast(?*GD1SpecialAnimationActionGDNodes, Inheritance.cast(?*GD1SpecialAnimationActionGDNodes, GD1SpecialAnimationActionGDNodes.instance)));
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
            const globalImageResources: ?*GDGlobalSpecialAnimationImageResources = Inheritance.upcast(?*GDGlobalSpecialAnimationImageResources, GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()); _ = globalImageResources;
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id0"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)]), Inheritance.fieldPointer(GD1Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id1"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)]), Inheritance.fieldPointer(GD1Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id2"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)]), Inheritance.fieldPointer(GD1Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id3"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)]), Inheritance.fieldPointer(GD1Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id4"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)]), Inheritance.fieldPointer(GD1Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id5"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)]), Inheritance.fieldPointer(GD1Action1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id6"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)]), Inheritance.fieldPointer(GD1Action0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*);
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
