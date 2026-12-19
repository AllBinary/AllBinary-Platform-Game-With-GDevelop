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
<xsl:variable name="id0" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($events[12]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($events[13]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($events[16]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($events[17]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($events[18]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($events[19]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($events[20]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($events[21]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($events[28]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($events[29]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($events[31]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($events[33]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($events[34]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($events[36]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($events[37]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($events[38]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($events[39]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($events[41]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($events[68]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($events[71]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[75]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[77]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($events[4]),2)) - 65536"/>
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
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDObjectStrings = @import("org/allbinary/game/layout/GDObjectStrings.zig").GDObjectStrings;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.zig").GD0BuiltIn0GDNodes;
const GD0BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.zig").GD0BuiltIn1GDNodes;
const GD0SpecialAnimationImageResources = SpecialAnimation.GD0SpecialAnimationImageResources;
const GD0GDObjectsFactory = @import("org/allbinary/game/canvas/GD0GDObjectsFactory.zig").GD0GDObjectsFactory;
const GD0SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.zig").GD0SpecialAnimationGDResources;
const GD0SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.zig").GD0SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

//LayoutOtherEvent name=Phase1
pub const GD0SpecialAnimationOtherEventGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD0SpecialAnimationOtherEventGDNodes";
    base: SpecialAnimation = undefined,
    stringUtil: ?*StringUtil = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    objectStrings: ?*GDObjectStrings = null,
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
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.objectStrings = Inheritance.upcast(?*GDObjectStrings, GDObjectStrings.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD0GDObjectsFactory, GD0GDObjectsFactory.getInstance());
        this.imageResources = Inheritance.upcast(?*GD0SpecialAnimationImageResources, GD0SpecialAnimationImageResources.getInstance());
        this.resources = Inheritance.upcast(?*GD0SpecialAnimationGDResources, GD0SpecialAnimationGDResources.getInstance());
    }
    

    pub fn getInstance() ?*GD0SpecialAnimationOtherEventGDNodes {
        Self.jclinit();
        if (Object.same(GD0SpecialAnimationOtherEventGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD0SpecialAnimationOtherEventGDNodes.instance = Inheritance.upcast(@TypeOf(GD0SpecialAnimationOtherEventGDNodes.instance), GD0SpecialAnimationOtherEventGDNodes.create());
        }
        return Inheritance.upcast(?*GD0SpecialAnimationOtherEventGDNodes, Inheritance.upcast(?*GD0SpecialAnimationOtherEventGDNodes, Inheritance.cast(?*GD0SpecialAnimationOtherEventGDNodes, GD0SpecialAnimationOtherEventGDNodes.instance)));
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
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id0"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id1"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id2"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id3"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id4"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id5"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id6"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id7"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id8"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id9"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id10"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id11"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id12"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id13"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id14"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id15"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id16"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id17"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id18"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id19"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id20"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id21"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id22"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id23"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id24"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id25"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id26"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id27"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id28"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id29"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id30"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id31"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id32"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id33"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id34"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id35"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id36"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id37"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id38"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id39"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id40"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id41"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id42"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id43"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id44"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id45"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id46"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id47"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id48"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id49"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id50"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id51"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id52"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id53"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id54"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id55"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id56"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id57"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id58"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id59"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id60"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id61"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id62"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id63"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id64"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id65"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id66"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id67"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id68"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id69"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id70"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id71"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id72"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id73"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id74"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id75"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id76"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*)]), Inheritance.fieldPointer(GD0BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*);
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
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const AndroidUtil = @import("org/allbinary/AndroidUtil.zig").AndroidUtil;
const J2MEUtil = @import("org/allbinary/J2MEUtil.zig").J2MEUtil;
const GDConfig = @import("org/allbinary/game/layout/GDConfig.zig").GDConfig;
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDGameLayerFactory = @import("org/allbinary/game/layer/GDGameLayerFactory.zig").GDGameLayerFactory;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const TempGameLayerUtil = @import("org/allbinary/game/layer/special/TempGameLayerUtil.zig").TempGameLayerUtil;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDObjectStrings = @import("org/allbinary/game/layout/GDObjectStrings.zig").GDObjectStrings;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const GroupLayerManagerListener = @import("org/allbinary/game/layer/identification/GroupLayerManagerListener.zig").GroupLayerManagerListener;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GD1BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes.zig").GD1BuiltIn0GDNodes;
const GD1BuiltIn1GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD1BuiltIn1GDNodes.zig").GD1BuiltIn1GDNodes;
const GD1BuiltIn0GDNodes = @import("org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes.zig").GD1BuiltIn0GDNodes;
const GD1SpecialAnimationImageResources = SpecialAnimation.GD1SpecialAnimationImageResources;
const GD1GDObjectsFactory = @import("org/allbinary/game/canvas/GD1GDObjectsFactory.zig").GD1GDObjectsFactory;
const GD1SpecialAnimationGDResources = @import("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.zig").GD1SpecialAnimationGDResources;
const GD1SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.zig").GD1SpecialAnimationGlobals;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

//LayoutOtherEvent name=Title
pub const GD1SpecialAnimationOtherEventGDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD1SpecialAnimationOtherEventGDNodes";
    base: SpecialAnimation = undefined,
    stringUtil: ?*StringUtil = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    objectStrings: ?*GDObjectStrings = null,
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
        this.stringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.objectStrings = Inheritance.upcast(?*GDObjectStrings, GDObjectStrings.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD1GDObjectsFactory, GD1GDObjectsFactory.getInstance());
        this.imageResources = Inheritance.upcast(?*GD1SpecialAnimationImageResources, GD1SpecialAnimationImageResources.getInstance());
        this.resources = Inheritance.upcast(?*GD1SpecialAnimationGDResources, GD1SpecialAnimationGDResources.getInstance());
    }
    

    pub fn getInstance() ?*GD1SpecialAnimationOtherEventGDNodes {
        Self.jclinit();
        if (Object.same(GD1SpecialAnimationOtherEventGDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD1SpecialAnimationOtherEventGDNodes.instance = Inheritance.upcast(@TypeOf(GD1SpecialAnimationOtherEventGDNodes.instance), GD1SpecialAnimationOtherEventGDNodes.create());
        }
        return Inheritance.upcast(?*GD1SpecialAnimationOtherEventGDNodes, Inheritance.upcast(?*GD1SpecialAnimationOtherEventGDNodes, Inheritance.cast(?*GD1SpecialAnimationOtherEventGDNodes, GD1SpecialAnimationOtherEventGDNodes.instance)));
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
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id0"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*)]), Inheritance.fieldPointer(GD1BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id77"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>").*)]), Inheritance.fieldPointer(GD1BuiltIn1GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>").*);
            if (!Object.isNull(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>").*)])) {
                std.debug.panic("{any}", .{exception: { _ = .{ String.literal("</xsl:text><xsl:value-of select="$id78"/><xsl:text>") }; break :exception error.RuntimeException; }});
            }
            Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>").*)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(this.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(this.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>").*)]), Inheritance.fieldPointer(GD1BuiltIn0GDNodes.getInstance().?, "NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>").*);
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
