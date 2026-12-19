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
<xsl:variable name="id51" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGDResources
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_1
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_2
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_3
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_4
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_5
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_6
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_7
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_8
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_9
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_10
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_11
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_12
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_13
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_14
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_15
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_16
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_17
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_18
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_19
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_20
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_21
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_22
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_23
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_24
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_25
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_26
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_27
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_28
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_29
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_30
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_31
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_32
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_33
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_34
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_35
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_36
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_37
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_38
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_39
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_40
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_41
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_42
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_43
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_44
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_45
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_46
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_47
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_48
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_49
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_50
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_51

-module('GD0SpecialAnimationConditionGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'nullUtil_pGD0SpecialAnimationConditionGDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD0SpecialAnimationConditionGDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGD0SpecialAnimationConditionGDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'EMPTY_STRING_pGD0SpecialAnimationConditionGDNodes'}, erlang:get({erlang:get({This, 'stringUtil_pGD0SpecialAnimationConditionGDNodes'}), 'EMPTY_STRING'})),
    erlang:put({This, 'touchScreenFactory_pGD0SpecialAnimationConditionGDNodes'}, 'TouchScreenFactory':getInstance()),
    erlang:put({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes'}, 'TouchMotionGestureFactory':getInstance()),
    erlang:put({This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes'}, 'RectangleCollisionUtil':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD0SpecialAnimationConditionGDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes'}, 'GroupLayerManagerListener':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD0SpecialAnimationConditionGDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdNodes_pGD0SpecialAnimationConditionGDNodes'}, (fun(Target_N69496) -&gt; (erlang:get({Target_N69496, '$class'})):getOrCreateInstance(Target_N69496, 0) end)('GDNodeUtil':getInstance())),
    erlang:put({This, 'objectStrings_pGD0SpecialAnimationConditionGDNodes'}, 'GDObjectStrings':getInstance()),
    erlang:put({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes'}, 'GDNodeStatsFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD0SpecialAnimationConditionGDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD0SpecialAnimationConditionGDNodes'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD0SpecialAnimationConditionGDNodes'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD0SpecialAnimationConditionGDNodes'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD0SpecialAnimationConditionGDNodes'}, 'GD0SpecialAnimationGDResources':getInstance()),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD0SpecialAnimationConditionGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD0SpecialAnimationConditionGDNodes', instance), 'GD0SpecialAnimationConditionGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD0SpecialAnimationConditionGDNodes', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        try
            (fun(Target_N70185) -&gt; (erlang:get({Target_N70185, '$class'})):putF(Target_N70185, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            Scale = erlang:get({'GD0LayoutUtil':getInstance(), scale}),
            ScaleLayout = 1,
            ScaleTouchButtons = 1.0,
            NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_1':new(</xsl:text><xsl:value-of select="$id0"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_2':new(</xsl:text><xsl:value-of select="$id1"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_3':new(</xsl:text><xsl:value-of select="$id2"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_4':new(</xsl:text><xsl:value-of select="$id3"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id3"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_5':new(</xsl:text><xsl:value-of select="$id4"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id4"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_6':new(</xsl:text><xsl:value-of select="$id5"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id5"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_7':new(</xsl:text><xsl:value-of select="$id6"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id6"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_8':new(</xsl:text><xsl:value-of select="$id7"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id7"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_9':new(</xsl:text><xsl:value-of select="$id8"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id8"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_10':new(</xsl:text><xsl:value-of select="$id9"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id9"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_11':new(</xsl:text><xsl:value-of select="$id10"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id10"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_12':new(</xsl:text><xsl:value-of select="$id11"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id11"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_13':new(</xsl:text><xsl:value-of select="$id12"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id12"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_14':new(</xsl:text><xsl:value-of select="$id13"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id13"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_15':new(</xsl:text><xsl:value-of select="$id14"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id14"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_16':new(</xsl:text><xsl:value-of select="$id15"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id15"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_17':new(</xsl:text><xsl:value-of select="$id16"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id16"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_18':new(</xsl:text><xsl:value-of select="$id17"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id17"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_19':new(</xsl:text><xsl:value-of select="$id18"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id18"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_20':new(</xsl:text><xsl:value-of select="$id19"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id19"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_21':new(</xsl:text><xsl:value-of select="$id20"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id20"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_22':new(</xsl:text><xsl:value-of select="$id21"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id21"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_23':new(</xsl:text><xsl:value-of select="$id22"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id22"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_24':new(</xsl:text><xsl:value-of select="$id23"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id23"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_25':new(</xsl:text><xsl:value-of select="$id24"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id24"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_26':new(</xsl:text><xsl:value-of select="$id25"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id25"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            (fun(Target_N75582) -&gt; (erlang:get({Target_N75582, '$class'})):add(Target_N75582, array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))) end)(erlang:get({erlang:get({This, 'gdNodes_pGD0SpecialAnimationConditionGDNodes'}), runnableList})),
            NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_27':new(</xsl:text><xsl:value-of select="$id26"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id26"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_28':new(</xsl:text><xsl:value-of select="$id27"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id27"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            (fun(Target_N76058) -&gt; (erlang:get({Target_N76058, '$class'})):add(Target_N76058, array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))) end)(erlang:get({erlang:get({This, 'gdNodes_pGD0SpecialAnimationConditionGDNodes'}), runnableList})),
            NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_29':new(</xsl:text><xsl:value-of select="$id28"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id28"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_30':new(</xsl:text><xsl:value-of select="$id29"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id29"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            (fun(Target_N76534) -&gt; (erlang:get({Target_N76534, '$class'})):add(Target_N76534, array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))) end)(erlang:get({erlang:get({This, 'gdNodes_pGD0SpecialAnimationConditionGDNodes'}), runnableList})),
            NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_31':new(</xsl:text><xsl:value-of select="$id30"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id30"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_32':new(</xsl:text><xsl:value-of select="$id31"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id31"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_33':new(</xsl:text><xsl:value-of select="$id32"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id32"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_34':new(</xsl:text><xsl:value-of select="$id33"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id33"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_35':new(</xsl:text><xsl:value-of select="$id34"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id34"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_36':new(</xsl:text><xsl:value-of select="$id35"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id35"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_37':new(</xsl:text><xsl:value-of select="$id36"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id36"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_38':new(</xsl:text><xsl:value-of select="$id37"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id37"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_39':new(</xsl:text><xsl:value-of select="$id38"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id38"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_40':new(</xsl:text><xsl:value-of select="$id39"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id39"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_41':new(</xsl:text><xsl:value-of select="$id40"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id40"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_42':new(</xsl:text><xsl:value-of select="$id41"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id41"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_43':new(</xsl:text><xsl:value-of select="$id42"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id42"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_44':new(</xsl:text><xsl:value-of select="$id43"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id43"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_45':new(</xsl:text><xsl:value-of select="$id44"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id44"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_46':new(</xsl:text><xsl:value-of select="$id45"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id45"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_47':new(</xsl:text><xsl:value-of select="$id46"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id46"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_48':new(</xsl:text><xsl:value-of select="$id47"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id47"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_49':new(</xsl:text><xsl:value-of select="$id48"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id48"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_50':new(</xsl:text><xsl:value-of select="$id49"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id49"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = 'GD0SpecialAnimationConditionGDNodes_Anon_init_51':new(</xsl:text><xsl:value-of select="$id50"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id50"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes'}), nodeArray}))),
            (fun(Target_N80810) -&gt; (erlang:get({Target_N80810, '$class'})):putF(Target_N80810, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N80893) -&gt; (erlang:get({Target_N80893, '$class'})):put(Target_N80893, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_1
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_1').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gameGlobalsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_1', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gameGlobalsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_1'}, 'GameGlobalsFactory':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_1'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case erlang:get({erlang:get({This, 'gameGlobalsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_1'}), newCanvas}) of
            true -&gt;
            (fun(Target_N67767) -&gt; (erlang:get({Target_N67767, '$class'})):putF(Target_N67767, erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_1'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68028', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68039 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68028', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68051 -&gt; erlang:put({local, ?MODULE, 'N68028', gameLayerArray}, OutArray_N68051), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68051) end, OutArrayCall_N68039 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68104) -&gt; (erlang:get({Target_N68104, '$class'})):put(Target_N68104, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_1'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_10
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_10').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_10', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_10', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[10])"/><xsl:text> - </xsl:text><xsl:value-of select="$id9"/><xsl:text> type=BuiltinCommonInstructions::And parameters=").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67872', result}, true),
        case (not (fun(Target_N67929) -&gt; (erlang:get({Target_N67929, '$class'})):process(Target_N67929) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N67872', result}, false);
            false -&gt; ok
        end,
        case (not (fun(Target_N68020) -&gt; (erlang:get({Target_N68020, '$class'})):process(Target_N68020) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N67872', result}, false);
            false -&gt; ok
        end,
        case erlang:get({local, ?MODULE, 'N67872', result}) of
            true -&gt;
            (erlang:get({This, '$class'})):processSub(This);
            false -&gt; ok
        end,
        erlang:get({local, ?MODULE, 'N67872', result}).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        erlang:put({local, ?MODULE, 'N68193', result}, true),
        case (not (fun(Target_N68261) -&gt; (erlang:get({Target_N68261, '$class'})):processMotion(Target_N68261, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68193', result}, false);
            false -&gt; ok
        end,
        case (not (fun(Target_N68371) -&gt; (erlang:get({Target_N68371, '$class'})):processMotion(Target_N68371, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68193', result}, false);
            false -&gt; ok
        end,
        case erlang:get({local, ?MODULE, 'N68193', result}) of
            true -&gt;
            (erlang:get({This, '$class'})):processMotionSub(This, MotionGestureEvent, LastMotionGestureInput);
            false -&gt; ok
        end,
        erlang:get({local, ?MODULE, 'N68193', result}).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68640 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68652 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68652), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68652) end, OutArrayCall_N68640 end,
        erlang:put({local, ?MODULE, 'N68629', result}, true),
        case (not begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68697 = (fun(Target_N68697) -&gt; (erlang:get({Target_N68697, '$class'})):processGD(Target_N68697, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68748 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68748), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68748) end, OutArrayCall_N68697 end) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68629', result}, false);
            false -&gt; ok
        end,
        case (not begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68799 = (fun(Target_N68799) -&gt; (erlang:get({Target_N68799, '$class'})):processGD(Target_N68799, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68850 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68850), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68850) end, OutArrayCall_N68799 end) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68629', result}, false);
            false -&gt; ok
        end,
        case erlang:get({local, ?MODULE, 'N68629', result}) of
            true -&gt;
            (erlang:get({This, '$class'})):processArraySub(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray}));
            false -&gt; ok
        end,
        erlang:get({local, ?MODULE, 'N68629', result});
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processSub(This) -&gt;
        (fun(Target_N69033) -&gt; (erlang:get({Target_N69033, '$class'})):processCreate(Target_N69033) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))),
        (fun(Target_N69091) -&gt; (erlang:get({Target_N69091, '$class'})):process(Target_N69091) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))),
        (fun(Target_N69149) -&gt; (erlang:get({Target_N69149, '$class'})):processEnd(Target_N69149) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))).

% throws Exception
processMotionSub(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        (fun(Target_N69253) -&gt; (erlang:get({Target_N69253, '$class'})):processCreate(Target_N69253) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))),
        (fun(Target_N69311) -&gt; (erlang:get({Target_N69311, '$class'})):processMotion(Target_N69311, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))),
        (fun(Target_N69388) -&gt; (erlang:get({Target_N69388, '$class'})):processEnd(Target_N69388) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))).

% throws Exception
processArraySub(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N69532', gameLayerArray}, GameLayerArray),
        (fun(Target_N69543) -&gt; (erlang:get({Target_N69543, '$class'})):processGD(Target_N69543, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))),
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69623 = (fun(Target_N69623) -&gt; (erlang:get({Target_N69623, '$class'})):processGD(Target_N69623, erlang:get({local, ?MODULE, 'N69532', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69674 -&gt; erlang:put({local, ?MODULE, 'N69532', gameLayerArray}, OutArray_N69674), erlang:put({'$out_array', 'processArraySub', 1, 1}, OutArray_N69674) end, OutArrayCall_N69623 end,
        (fun(Target_N69692) -&gt; (erlang:get({Target_N69692, '$class'})):processEnd(Target_N69692) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray})));
processArraySub(This, Argument1) -&gt;
    'GDNode':processArraySub(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_11
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Invader2
% import org.allbinary.game.canvas.GD0GDObjectsFactory

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_11').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_11', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_11', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_11', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_11', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_11'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_11'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_11'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_11'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[11])"/><xsl:text> - </xsl:text><xsl:value-of select="$id10"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_11'}), bombCount}) &lt; (fun(Target_N67962) -&gt; (erlang:get({Target_N67962, '$class'})):'Variable'(Target_N67962, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_11'}), 'BOMB_MAX'})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_11'}))) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68263 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68275 -&gt; erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, OutArray_N68275), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68275) end, OutArrayCall_N68263 end,
        try
            Invader2GDGameLayer = array:get(5, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})),
            Invader2 = erlang:get({Invader2GDGameLayer, gdObject}),
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_11'}), bombCount}) &lt; (fun(Target_N68452) -&gt; (erlang:get({Target_N68452, '$class'})):'Variable'(Target_N68452, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_11'}), 'BOMB_MAX'})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_11'}))) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68533) -&gt; (erlang:get({Target_N68533, '$class'})):put(Target_N68533, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_11'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_12
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Invader2
% import org.allbinary.game.canvas.GD0GDObjectsFactory

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_12').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_12', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_12', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_12', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_12', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_12'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_12'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_12'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_12'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[12])"/><xsl:text> - </xsl:text><xsl:value-of select="$id11"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_12'}), randomValue}) &lt; (fun(Target_N67962) -&gt; (erlang:get({Target_N67962, '$class'})):'Variable'(Target_N67962, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_12'}), bombFrequency})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_12'}))) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68263 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68275 -&gt; erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, OutArray_N68275), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68275) end, OutArrayCall_N68263 end,
        try
            Invader2GDGameLayer = array:get(5, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})),
            Invader2 = erlang:get({Invader2GDGameLayer, gdObject}),
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_12'}), randomValue}) &lt; (fun(Target_N68452) -&gt; (erlang:get({Target_N68452, '$class'})):'Variable'(Target_N68452, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_12'}), bombFrequency})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_12'}))) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68533) -&gt; (erlang:get({Target_N68533, '$class'})):put(Target_N68533, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_12'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_13
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_13').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_13', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_13', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[13])"/><xsl:text> - </xsl:text><xsl:value-of select="$id12"/><xsl:text> type=BuiltinCommonInstructions::And parameters=").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67872', result}, true),
        case (not (fun(Target_N67929) -&gt; (erlang:get({Target_N67929, '$class'})):process(Target_N67929) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N67872', result}, false);
            false -&gt; ok
        end,
        case (not (fun(Target_N68020) -&gt; (erlang:get({Target_N68020, '$class'})):process(Target_N68020) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N67872', result}, false);
            false -&gt; ok
        end,
        case erlang:get({local, ?MODULE, 'N67872', result}) of
            true -&gt;
            (erlang:get({This, '$class'})):processSub(This);
            false -&gt; ok
        end,
        erlang:get({local, ?MODULE, 'N67872', result}).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        erlang:put({local, ?MODULE, 'N68193', result}, true),
        case (not (fun(Target_N68261) -&gt; (erlang:get({Target_N68261, '$class'})):processMotion(Target_N68261, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68193', result}, false);
            false -&gt; ok
        end,
        case (not (fun(Target_N68371) -&gt; (erlang:get({Target_N68371, '$class'})):processMotion(Target_N68371, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68193', result}, false);
            false -&gt; ok
        end,
        case erlang:get({local, ?MODULE, 'N68193', result}) of
            true -&gt;
            (erlang:get({This, '$class'})):processMotionSub(This, MotionGestureEvent, LastMotionGestureInput);
            false -&gt; ok
        end,
        erlang:get({local, ?MODULE, 'N68193', result}).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68640 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68652 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68652), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68652) end, OutArrayCall_N68640 end,
        erlang:put({local, ?MODULE, 'N68629', result}, true),
        case (not begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68697 = (fun(Target_N68697) -&gt; (erlang:get({Target_N68697, '$class'})):processGD(Target_N68697, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68748 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68748), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68748) end, OutArrayCall_N68697 end) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68629', result}, false);
            false -&gt; ok
        end,
        case (not begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68799 = (fun(Target_N68799) -&gt; (erlang:get({Target_N68799, '$class'})):processGD(Target_N68799, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68850 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68850), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68850) end, OutArrayCall_N68799 end) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68629', result}, false);
            false -&gt; ok
        end,
        case erlang:get({local, ?MODULE, 'N68629', result}) of
            true -&gt;
            (erlang:get({This, '$class'})):processArraySub(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray}));
            false -&gt; ok
        end,
        erlang:get({local, ?MODULE, 'N68629', result});
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processSub(This) -&gt;
        (fun(Target_N69033) -&gt; (erlang:get({Target_N69033, '$class'})):processCreate(Target_N69033) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))),
        (fun(Target_N69091) -&gt; (erlang:get({Target_N69091, '$class'})):process(Target_N69091) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))),
        (fun(Target_N69149) -&gt; (erlang:get({Target_N69149, '$class'})):process(Target_N69149) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))),
        (fun(Target_N69207) -&gt; (erlang:get({Target_N69207, '$class'})):processEnd(Target_N69207) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))).

% throws Exception
processMotionSub(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        (fun(Target_N69311) -&gt; (erlang:get({Target_N69311, '$class'})):processCreate(Target_N69311) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))),
        (fun(Target_N69369) -&gt; (erlang:get({Target_N69369, '$class'})):processMotion(Target_N69369, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))),
        (fun(Target_N69446) -&gt; (erlang:get({Target_N69446, '$class'})):processMotion(Target_N69446, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))),
        (fun(Target_N69523) -&gt; (erlang:get({Target_N69523, '$class'})):processEnd(Target_N69523) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))).

% throws Exception
processArraySub(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N69667', gameLayerArray}, GameLayerArray),
        (fun(Target_N69678) -&gt; (erlang:get({Target_N69678, '$class'})):processGD(Target_N69678, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))),
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69758 = (fun(Target_N69758) -&gt; (erlang:get({Target_N69758, '$class'})):processGD(Target_N69758, erlang:get({local, ?MODULE, 'N69667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69809 -&gt; erlang:put({local, ?MODULE, 'N69667', gameLayerArray}, OutArray_N69809), erlang:put({'$out_array', 'processArraySub', 1, 1}, OutArray_N69809) end, OutArrayCall_N69758 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69827 = (fun(Target_N69827) -&gt; (erlang:get({Target_N69827, '$class'})):processGD(Target_N69827, erlang:get({local, ?MODULE, 'N69667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69878 -&gt; erlang:put({local, ?MODULE, 'N69667', gameLayerArray}, OutArray_N69878), erlang:put({'$out_array', 'processArraySub', 1, 1}, OutArray_N69878) end, OutArrayCall_N69827 end,
        (fun(Target_N69896) -&gt; (erlang:get({Target_N69896, '$class'})):processEnd(Target_N69896) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_13'}), nodeArray})));
processArraySub(This, Argument1) -&gt;
    'GDNode':processArraySub(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_14
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Invader3
% import org.allbinary.game.canvas.GD0GDObjectsFactory

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_14').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_14', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_14', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_14', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_14', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_14'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_14'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_14'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_14'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[14])"/><xsl:text> - </xsl:text><xsl:value-of select="$id13"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_14'}), bombCount}) &lt; (fun(Target_N67962) -&gt; (erlang:get({Target_N67962, '$class'})):'Variable'(Target_N67962, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_14'}), 'BOMB_MAX'})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_14'}))) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68263 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68275 -&gt; erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, OutArray_N68275), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68275) end, OutArrayCall_N68263 end,
        try
            Invader3GDGameLayer = array:get(6, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})),
            Invader3 = erlang:get({Invader3GDGameLayer, gdObject}),
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_14'}), bombCount}) &lt; (fun(Target_N68452) -&gt; (erlang:get({Target_N68452, '$class'})):'Variable'(Target_N68452, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_14'}), 'BOMB_MAX'})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_14'}))) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68533) -&gt; (erlang:get({Target_N68533, '$class'})):put(Target_N68533, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_14'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_15
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Invader3
% import org.allbinary.game.canvas.GD0GDObjectsFactory

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_15').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_15', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_15', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_15', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_15', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_15'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_15'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_15'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_15'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[15])"/><xsl:text> - </xsl:text><xsl:value-of select="$id14"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_15'}), randomValue}) &lt; (fun(Target_N67962) -&gt; (erlang:get({Target_N67962, '$class'})):'Variable'(Target_N67962, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_15'}), bombFrequency})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_15'}))) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68263 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68275 -&gt; erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, OutArray_N68275), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68275) end, OutArrayCall_N68263 end,
        try
            Invader3GDGameLayer = array:get(6, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})),
            Invader3 = erlang:get({Invader3GDGameLayer, gdObject}),
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_15'}), randomValue}) &lt; (fun(Target_N68452) -&gt; (erlang:get({Target_N68452, '$class'})):'Variable'(Target_N68452, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_15'}), bombFrequency})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_15'}))) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68533) -&gt; (erlang:get({Target_N68533, '$class'})):put(Target_N68533, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_15'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_16
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Enemy
% import org.allbinary.game.canvas.GD0GDObjectsFactory

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_16').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_16', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_16', undefined),
    allbinary_java:init_field(This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_16', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_16', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_16', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_16'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_16'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_16'}, 'GDExtensionGDNodes':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_16'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_16'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[16])"/><xsl:text> - </xsl:text><xsl:value-of select="$id15"/><xsl:text> type=PosX parameters=Enemy,&lt;,60,").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        'GDNode':processStatsE(This),
        false.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68220 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68232 -&gt; erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, OutArray_N68232), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68232) end, OutArrayCall_N68220 end,
        try
            EnemyGDGameLayer = array:get(0, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})),
            Enemy = erlang:get({EnemyGDGameLayer, gdObject}),
            case ((erlang:get({EnemyGDGameLayer, '$class'})):getXP(EnemyGDGameLayer) &lt; 60) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68450) -&gt; (erlang:get({Target_N68450, '$class'})):put(Target_N68450, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_16'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_17
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Enemy
% import org.allbinary.game.canvas.GD0GDObjectsFactory

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_17').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_17', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_17', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_17', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_17', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_17'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_17'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_17'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_17'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[17])"/><xsl:text> - </xsl:text><xsl:value-of select="$id16"/><xsl:text> type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_17'}), delayNominator}) &gt; 0.1) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68226 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68238 -&gt; erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, OutArray_N68238), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68238) end, OutArrayCall_N68226 end,
        try
            EnemyGDGameLayer = array:get(0, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})),
            Enemy = erlang:get({EnemyGDGameLayer, gdObject}),
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_17'}), delayNominator}) &gt; 0.1) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68459) -&gt; (erlang:get({Target_N68459, '$class'})):put(Target_N68459, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_17'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_18
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Enemy
% import org.allbinary.game.canvas.GD0GDObjectsFactory

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_18').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_18', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_18', undefined),
    allbinary_java:init_field(This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_18', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_18', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_18', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_18'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_18'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_18'}, 'GDExtensionGDNodes':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_18'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_18'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[18])"/><xsl:text> - </xsl:text><xsl:value-of select="$id17"/><xsl:text> type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        'GDNode':processStatsE(This),
        false.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68220 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68232 -&gt; erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, OutArray_N68232), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68232) end, OutArrayCall_N68220 end,
        try
            EnemyGDGameLayer = array:get(0, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})),
            Enemy = erlang:get({EnemyGDGameLayer, gdObject}),
            case ((erlang:get({EnemyGDGameLayer, '$class'})):getXP(EnemyGDGameLayer) &gt; (fun(Target_N68406) -&gt; (erlang:get({Target_N68406, '$class'})):'SceneWindowWidth'(Target_N68406) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_18'}))) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68465) -&gt; (erlang:get({Target_N68465, '$class'})):put(Target_N68465, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_18'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_19
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Base
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Enemy

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_19').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_19', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_19', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[19])"/><xsl:text> - </xsl:text><xsl:value-of select="$id18"/><xsl:text> type=CollisionNP parameters=Enemy,Base,,,").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67935'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67935', result}, {local, ?MODULE, 'N67935', index2}, {local, ?MODULE, 'N67935', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67935', result}, false),
        EnemySize2 = (fun(Target_N68003) -&gt; (erlang:get({Target_N68003, '$class'})):size(Target_N68003) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), 'EnemyGDGameLayerListOfList'})),
        lists:foreach(fun(EnemyIndex2) -&gt;
            GdGameLayerList2 = ((fun(Target_N68078) -&gt; (erlang:get({Target_N68078, '$class'})):get(Target_N68078, EnemyIndex2) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), 'EnemyGDGameLayerListOfList'}))),
            GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), 'BaseGDGameLayerList'}),
            erlang:put({local, ?MODULE, 'N67935', index2}, 0),
            (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index2}) &lt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of true -&gt;
                InitialSize2 = (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2),
                GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, erlang:get({local, ?MODULE, 'N67935', index2})),
                erlang:put({local, ?MODULE, 'N67935', index}, 0),
                (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
                    InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                    GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67935', index})),
                    case (fun(Target_N68522) -&gt; (erlang:get({Target_N68522, '$class'})):isCollision(Target_N68522, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                        true -&gt;
                        case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                            true -&gt;
                            (fun(Target_N68597) -&gt; (erlang:get({Target_N68597, '$class'})):putF(Target_N68597, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                            throw({'$return', erlang:get({local, ?MODULE, 'N67935', result})});
                            false -&gt; ok
                        end,
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}, array:set(44, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}))),
                        erlang:put({local, ?MODULE, 'N67935', result}, true);
                        false -&gt; ok
                    end,
                    case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                        true -&gt;
                        erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) - 1);
                        false -&gt; ok
                    end,
                    erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) + 1),
                    Loop();
                false -&gt; ok end end)(),
                case (InitialSize2 &gt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) - 1);
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) + 1),
                Loop();
            false -&gt; ok end end)()
        end, allbinary_java:seq(0, EnemySize2 - 1)),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N67935', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69241'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69241'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N69241', result}, {local, ?MODULE, 'N69241', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N69241', result}, false),
        EnemySize2 = (fun(Target_N69309) -&gt; (erlang:get({Target_N69309, '$class'})):size(Target_N69309) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), 'EnemyGDGameLayerListOfList'})),
        lists:foreach(fun(EnemyIndex2) -&gt;
            GdGameLayerList2 = ((fun(Target_N69384) -&gt; (erlang:get({Target_N69384, '$class'})):get(Target_N69384, EnemyIndex2) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), 'EnemyGDGameLayerListOfList'}))),
            GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), 'BaseGDGameLayerList'}),
            GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, Index3),
            erlang:put({local, ?MODULE, 'N69241', index}, 0),
            (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N69241', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
                InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N69241', index})),
                case (fun(Target_N69747) -&gt; (erlang:get({Target_N69747, '$class'})):isCollision(Target_N69747, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                    true -&gt;
                    case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                        true -&gt;
                        (fun(Target_N69822) -&gt; (erlang:get({Target_N69822, '$class'})):putF(Target_N69822, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N69241', result})});
                        false -&gt; ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}, array:set(44, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), tempGameLayerArray}))),
                    erlang:put({local, ?MODULE, 'N69241', result}, true);
                    false -&gt; ok
                end,
                case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N69241', index}, erlang:get({local, ?MODULE, 'N69241', index}) - 1);
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N69241', index}, erlang:get({local, ?MODULE, 'N69241', index}) + 1),
                Loop();
            false -&gt; ok end end)()
        end, allbinary_java:seq(0, EnemySize2 - 1)),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N69241', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69241'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70522'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70522'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N70522', result}, {local, ?MODULE, 'N70522', gameLayerArray}]] end,
        try
        erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, GameLayerArray),
        try
        erlang:put({local, ?MODULE, 'N70522', result}, false),
        try
            BaseGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), 'BaseGDGameLayerList'}),
            case ((erlang:get({BaseGDGameLayerList, '$class'})):size(BaseGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            BaseGDGameLayer25 = (erlang:get({BaseGDGameLayerList, '$class'})):get(BaseGDGameLayerList, 0),
            Base25 = erlang:get({BaseGDGameLayer25, gdObject}),
            SizeG = (fun(Target_N70835) -&gt; (erlang:get({Target_N70835, '$class'})):size(Target_N70835) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), 'EnemyGDGameLayerListOfList'})),
            lists:foreach(fun(IndexG) -&gt;
                EnemyGDGameLayerList = (fun(Target_N70907) -&gt; (erlang:get({Target_N70907, '$class'})):get(Target_N70907, IndexG) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), 'EnemyGDGameLayerListOfList'})),
                case ((erlang:get({EnemyGDGameLayerList, '$class'})):size(EnemyGDGameLayerList) =:= 0) of
                    true -&gt;
                    throw({'$return', false});
                    false -&gt; ok
                end,
                EnemyGDGameLayer = (erlang:get({EnemyGDGameLayerList, '$class'})):get(EnemyGDGameLayerList, 0),
                Enemy = erlang:get({EnemyGDGameLayer, gdObject}),
                case (fun(Target_N71168) -&gt; (erlang:get({Target_N71168, '$class'})):isCollision(Target_N71168, BaseGDGameLayer25, EnemyGDGameLayer) end)((erlang:get({BaseGDGameLayer25, '$class'})):getCollidableInferface(BaseGDGameLayer25)) of
                    true -&gt;
                    case (erlang:get({BaseGDGameLayer25, '$class'})):isDestroyed(BaseGDGameLayer25) of
                        true -&gt;
                        (fun(Target_N71243) -&gt; (erlang:get({Target_N71243, '$class'})):putF(Target_N71243, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'}), " GD Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N70522', result})});
                        false -&gt; ok
                    end,
                    erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, array:set(0, EnemyGDGameLayer, erlang:get({local, ?MODULE, 'N70522', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})),
                    erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, array:set(44, BaseGDGameLayer25, erlang:get({local, ?MODULE, 'N70522', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})),
                    erlang:put({local, ?MODULE, 'N70522', result}, true);
                    false -&gt; ok
                end
            end, allbinary_java:seq(0, SizeG - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N71498) -&gt; (erlang:get({Target_N71498, '$class'})):put(Target_N71498, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_19'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({local, ?MODULE, 'N70522', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue
        after
            case erlang:get({'$out_array_taking', 'processGD', 1, 1}) of true -&gt; ok; _ -&gt; allbinary_java:publish_array_update(GameLayerArray, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})) end,
            ok end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70522'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_2
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_2').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_2', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_2', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_2', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_2', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_2'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_2'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_2'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_2'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_2'}), invader1Count}) &lt; 9) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68185 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68174', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68197 -&gt; erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, OutArray_N68197), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68197) end, OutArrayCall_N68185 end,
        try
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_2'}), invader1Count}) &lt; 9) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68286) -&gt; (erlang:get({Target_N68286, '$class'})):put(Target_N68286, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_2'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_20
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_20').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_20', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_20', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_20', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_20', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_20'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_20'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_20'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_20'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[20])"/><xsl:text> - </xsl:text><xsl:value-of select="$id19"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,3,: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_20'}), enemyCount}) &lt; 3) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68185 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68174', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68197 -&gt; erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, OutArray_N68197), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68197) end, OutArrayCall_N68185 end,
        try
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_20'}), enemyCount}) &lt; 3) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68286) -&gt; (erlang:get({Target_N68286, '$class'})):put(Target_N68286, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_20'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_21
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_21').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_21', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_21', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_21', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_21', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_21'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_21'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_21'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_21'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[21])"/><xsl:text> - </xsl:text><xsl:value-of select="$id20"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,7,: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_21'}), enemyCount}) &lt; 7) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68185 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68174', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68197 -&gt; erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, OutArray_N68197), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68197) end, OutArrayCall_N68185 end,
        try
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_21'}), enemyCount}) &lt; 7) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68286) -&gt; (erlang:get({Target_N68286, '$class'})):put(Target_N68286, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_21'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_22
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_22').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_22', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_22', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_22', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_22', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_22'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_22'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_22'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_22'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[22])"/><xsl:text> - </xsl:text><xsl:value-of select="$id21"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,12,: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_22'}), enemyCount}) &lt; 12) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68185 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68174', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68197 -&gt; erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, OutArray_N68197), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68197) end, OutArrayCall_N68185 end,
        try
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_22'}), enemyCount}) &lt; 12) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68286) -&gt; (erlang:get({Target_N68286, '$class'})):put(Target_N68286, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_22'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_23
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_23').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_23', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_23', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_23', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_23', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_23'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_23'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_23'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_23'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[23])"/><xsl:text> - </xsl:text><xsl:value-of select="$id22"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,18,: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_23'}), enemyCount}) &lt; 18) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68185 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68174', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68197 -&gt; erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, OutArray_N68197), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68197) end, OutArrayCall_N68185 end,
        try
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_23'}), enemyCount}) &lt; 18) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68286) -&gt; (erlang:get({Target_N68286, '$class'})):put(Target_N68286, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_23'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_24
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_24').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_24', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_24', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_24', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_24', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_24'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_24'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_24'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_24'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[24])"/><xsl:text> - </xsl:text><xsl:value-of select="$id23"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,23,: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_24'}), enemyCount}) &lt; 23) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68185 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68174', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68197 -&gt; erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, OutArray_N68197), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68197) end, OutArrayCall_N68185 end,
        try
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_24'}), enemyCount}) &lt; 23) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68286) -&gt; (erlang:get({Target_N68286, '$class'})):put(Target_N68286, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_24'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_25
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_25').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', undefined),
    allbinary_java:init_field(This, 'released_pGD0SpecialAnimationConditionGDNodes_Anon_init_25', false),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, 'TouchMotionGestureFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[25])"/><xsl:text> - </xsl:text><xsl:value-of select="$id24"/><xsl:text> type=SourisBouton parameters=,Left,"),
        erlang:put({This, 'released_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, true).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67973) -&gt; (erlang:get({Target_N67973, '$class'})):process(Target_N67973) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68031) -&gt; (erlang:get({Target_N68031, '$class'})):process(Target_N68031) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68089) -&gt; (erlang:get({Target_N68089, '$class'})):process(Target_N68089) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68147) -&gt; (erlang:get({Target_N68147, '$class'})):process(Target_N68147) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68205) -&gt; (erlang:get({Target_N68205, '$class'})):process(Target_N68205) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68263) -&gt; (erlang:get({Target_N68263, '$class'})):process(Target_N68263) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68321) -&gt; (erlang:get({Target_N68321, '$class'})):process(Target_N68321) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68379) -&gt; (erlang:get({Target_N68379, '$class'})):process(Target_N68379) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        try
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case ((erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'RELEASED'})) of
            true -&gt;
            erlang:put({This, 'released_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, true),
            throw({'$return', false});
            false -&gt; ok
        end,
        case ((erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'PRESSED'})) of
            true -&gt;
            erlang:put({This, 'released_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}, false);
            false -&gt; ok
        end,
        case erlang:get({This, 'released_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}) of
            true -&gt;
            throw({'$return', false});
            false -&gt; ok
        end,
        (fun(Target_N68747) -&gt; (erlang:get({Target_N68747, '$class'})):processMotion(Target_N68747, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68824) -&gt; (erlang:get({Target_N68824, '$class'})):processMotion(Target_N68824, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68901) -&gt; (erlang:get({Target_N68901, '$class'})):processMotion(Target_N68901, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N68978) -&gt; (erlang:get({Target_N68978, '$class'})):processMotion(Target_N68978, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69055) -&gt; (erlang:get({Target_N69055, '$class'})):processMotion(Target_N69055, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69132) -&gt; (erlang:get({Target_N69132, '$class'})):processMotion(Target_N69132, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69209) -&gt; (erlang:get({Target_N69209, '$class'})):processMotion(Target_N69209, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69286) -&gt; (erlang:get({Target_N69286, '$class'})):processMotion(Target_N69286, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processReleased(This) -&gt;
        (erlang:get({This, '$class'})):processReleasedStats(This),
        (fun(Target_N69473) -&gt; (erlang:get({Target_N69473, '$class'})):processReleased(Target_N69473) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69531) -&gt; (erlang:get({Target_N69531, '$class'})):processReleased(Target_N69531) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69589) -&gt; (erlang:get({Target_N69589, '$class'})):processReleased(Target_N69589) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69647) -&gt; (erlang:get({Target_N69647, '$class'})):processReleased(Target_N69647) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69705) -&gt; (erlang:get({Target_N69705, '$class'})):processReleased(Target_N69705) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69763) -&gt; (erlang:get({Target_N69763, '$class'})):processReleased(Target_N69763) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69821) -&gt; (erlang:get({Target_N69821, '$class'})):processReleased(Target_N69821) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        (fun(Target_N69879) -&gt; (erlang:get({Target_N69879, '$class'})):processReleased(Target_N69879) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), 'NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        try
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N70020) -&gt; (erlang:get({Target_N70020, '$class'})):put(Target_N70020, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_25'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_26
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_26.GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_26').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26', undefined),
    allbinary_java:init_field(This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_26', undefined),
    allbinary_java:init_field(This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_26', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}, 'TouchMotionGestureFactory':getInstance()),
        erlang:put({This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}, 'RectangleCollisionUtil':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id25"/><xsl:text> type=SourisSurObjet parameters=Left,,yes,,"),
        erlang:put({This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}, 'GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1':new()).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        erlang:put({This, currentRunnable}, erlang:get({This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'})),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68190'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68190'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N68190', gameLayer}]] end,
        try
        try
        'GDNode':processMotionStats(This, MotionGestureEvent),
        Size = (fun(Target_N68242) -&gt; (erlang:get({Target_N68242, '$class'})):size(Target_N68242) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}), 'LeftGDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N68190', gameLayer}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N68190', gameLayer}, (fun(Target_N68342) -&gt; (erlang:get({Target_N68342, '$class'})):get(Target_N68342, Index) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}), 'LeftGDGameLayerList'}))),
            Point = (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent),
            case (fun(Target_N68452) -&gt; (erlang:get({Target_N68452, '$class'})):isInside(Target_N68452, (fun(Target_N68472) -&gt; (erlang:get({Target_N68472, '$class'})):getXP(Target_N68472) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})), ((fun(Target_N68492) -&gt; (erlang:get({Target_N68492, '$class'})):getYP(Target_N68492) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})) - 2), (fun(Target_N68513) -&gt; (erlang:get({Target_N68513, '$class'})):getX2(Target_N68513) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})), ((fun(Target_N68533) -&gt; (erlang:get({Target_N68533, '$class'})):getY2(Target_N68533) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})) + 2), (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)(erlang:get({This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'})) of
                true -&gt;
                case (LastMotionGestureInput =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}), 'PRESSED'})) of
                    true -&gt;
                    throw({'$return', (erlang:get({This, '$class'})):process(This)});
                    false -&gt;
                    case (LastMotionGestureInput =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}), 'RELEASED'})) of
                    true -&gt;
                    (erlang:get({This, '$class'})):processReleased(This);
                    false -&gt; ok
                end
                end;
                false -&gt;
                (erlang:get({This, '$class'})):processReleased(This)
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68190'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        case (erlang:get({This, currentRunnable}) =/= 'NullRunnable':getInstance()) of
            true -&gt;
            erlang:put({This, currentRunnable}, 'NullRunnable':getInstance()),
            (fun(Target_N69035) -&gt; (erlang:get({Target_N69035, '$class'})):processReleased(Target_N69035) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}), 'NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'}), nodeArray})));
            false -&gt;
            ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N69140', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N69151 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N69140', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N69163 -&gt; erlang:put({local, ?MODULE, 'N69140', gameLayerArray}, OutArray_N69163), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69163) end, OutArrayCall_N69151 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N69216) -&gt; (erlang:get({Target_N69216, '$class'})):put(Target_N69216, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_26'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_26/GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_26
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_26
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_26').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABRunnable']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('ABRunnable', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1', undefined),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'ABRunnable':'$init'(This),
        init_fields(This),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'LogUtil':getInstance()),
        erlang:put({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'CommonStrings':getInstance()),
        erlang:put({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'GDNodeStatsFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}, 'GDGameGlobals':getInstance()).

run(This) -&gt;
        try
            (fun(Target_N68016) -&gt; (erlang:get({Target_N68016, '$class'})):push(Target_N68016, 0, </xsl:text><xsl:value-of select="$id25"/><xsl:text>) end)(erlang:get({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'})),
            (fun(Target_N68054) -&gt; (erlang:get({Target_N68054, '$class'})):process(Target_N68054) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}), 'NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}), nodeArray}))),
            (fun(Target_N68112) -&gt; (erlang:get({Target_N68112, '$class'})):push(Target_N68112, 1, </xsl:text><xsl:value-of select="$id25"/><xsl:text>) end)(erlang:get({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68158) -&gt; (erlang:get({Target_N68158, '$class'})):put(Target_N68158, allbinary_java:string_concat([erlang:get({erlang:get({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}), 'EXCEPTION_LABEL'}), "Runnable"]), This, erlang:get({erlang:get({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}), 'RUN'}), E) end)(erlang:get({This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1'}))
        end.


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_27
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_27').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_27', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_27', undefined),
    allbinary_java:init_field(This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_27', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_27', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_27', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_27'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_27'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_27'}, 'GDExtensionGDNodes':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_27'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_27'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[27])"/><xsl:text> - </xsl:text><xsl:value-of select="$id26"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67932'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67932'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, {local, ?MODULE, 'N67932', 'Ship'}]] end,
        try
        try
        'GDNode':processStats(This),
        Size = (fun(Target_N67973) -&gt; (erlang:get({Target_N67973, '$class'})):size(Target_N67973) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_27'}), 'ShipGDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67932', 'Ship'}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, (fun(Target_N68096) -&gt; (erlang:get({Target_N68096, '$class'})):get(Target_N68096, Index) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_27'}), 'ShipGDGameLayerList'}))),
            erlang:put({local, ?MODULE, 'N67932', 'Ship'}, erlang:get({erlang:get({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}), gdObject})),
            case ((fun(Target_N68185) -&gt; (erlang:get({Target_N68185, '$class'})):getXP(Target_N68185) end)(erlang:get({local, ?MODULE, 'N67932', 'ShipGDGameLayer'})) &gt; 50) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67932'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68505', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68516 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68505', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68528 -&gt; erlang:put({local, ?MODULE, 'N68505', gameLayerArray}, OutArray_N68528), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68528) end, OutArrayCall_N68516 end,
        try
            case true of
                true -&gt;
                erlang:error({'RuntimeException'});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68590) -&gt; (erlang:get({Target_N68590, '$class'})):put(Target_N68590, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_27'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_28
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_28.GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_28').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    allbinary_java:init_field(This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_28', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'TouchMotionGestureFactory':getInstance()),
        erlang:put({This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'RectangleCollisionUtil':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[28])"/><xsl:text> - </xsl:text><xsl:value-of select="$id27"/><xsl:text> type=SourisSurObjet parameters=Right,,yes,,"),
        erlang:put({This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}, 'GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1':new()).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        erlang:put({This, currentRunnable}, erlang:get({This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'})),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68190'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68190'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N68190', gameLayer}]] end,
        try
        try
        'GDNode':processMotionStats(This, MotionGestureEvent),
        Size = (fun(Target_N68242) -&gt; (erlang:get({Target_N68242, '$class'})):size(Target_N68242) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), 'RightGDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N68190', gameLayer}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N68190', gameLayer}, (fun(Target_N68342) -&gt; (erlang:get({Target_N68342, '$class'})):get(Target_N68342, Index) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), 'RightGDGameLayerList'}))),
            Point = (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent),
            case (fun(Target_N68452) -&gt; (erlang:get({Target_N68452, '$class'})):isInside(Target_N68452, (fun(Target_N68472) -&gt; (erlang:get({Target_N68472, '$class'})):getXP(Target_N68472) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})), ((fun(Target_N68492) -&gt; (erlang:get({Target_N68492, '$class'})):getYP(Target_N68492) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})) - 2), (fun(Target_N68513) -&gt; (erlang:get({Target_N68513, '$class'})):getX2(Target_N68513) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})), ((fun(Target_N68533) -&gt; (erlang:get({Target_N68533, '$class'})):getY2(Target_N68533) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})) + 2), (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)(erlang:get({This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'})) of
                true -&gt;
                case (LastMotionGestureInput =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), 'PRESSED'})) of
                    true -&gt;
                    throw({'$return', (erlang:get({This, '$class'})):process(This)});
                    false -&gt;
                    case (LastMotionGestureInput =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), 'RELEASED'})) of
                    true -&gt;
                    (erlang:get({This, '$class'})):processReleased(This);
                    false -&gt; ok
                end
                end;
                false -&gt;
                (erlang:get({This, '$class'})):processReleased(This)
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68190'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        case (erlang:get({This, currentRunnable}) =/= 'NullRunnable':getInstance()) of
            true -&gt;
            erlang:put({This, currentRunnable}, 'NullRunnable':getInstance()),
            (fun(Target_N69035) -&gt; (erlang:get({Target_N69035, '$class'})):processReleased(Target_N69035) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), 'NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'}), nodeArray})));
            false -&gt;
            ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N69140', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N69151 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N69140', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N69163 -&gt; erlang:put({local, ?MODULE, 'N69140', gameLayerArray}, OutArray_N69163), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69163) end, OutArrayCall_N69151 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N69216) -&gt; (erlang:get({Target_N69216, '$class'})):put(Target_N69216, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_28'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_28/GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_28
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_28
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_28').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABRunnable']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('ABRunnable', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1', undefined),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'ABRunnable':'$init'(This),
        init_fields(This),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}, 'LogUtil':getInstance()),
        erlang:put({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}, 'CommonStrings':getInstance()),
        erlang:put({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}, 'GDNodeStatsFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}, 'GDGameGlobals':getInstance()).

run(This) -&gt;
        try
            (fun(Target_N68016) -&gt; (erlang:get({Target_N68016, '$class'})):push(Target_N68016, 0, </xsl:text><xsl:value-of select="$id27"/><xsl:text>) end)(erlang:get({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'})),
            (fun(Target_N68054) -&gt; (erlang:get({Target_N68054, '$class'})):process(Target_N68054) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}), 'NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}), nodeArray}))),
            (fun(Target_N68112) -&gt; (erlang:get({Target_N68112, '$class'})):push(Target_N68112, 1, </xsl:text><xsl:value-of select="$id27"/><xsl:text>) end)(erlang:get({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68158) -&gt; (erlang:get({Target_N68158, '$class'})):put(Target_N68158, allbinary_java:string_concat([erlang:get({erlang:get({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}), 'EXCEPTION_LABEL'}), "Runnable"]), This, erlang:get({erlang:get({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}), 'RUN'}), E) end)(erlang:get({This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1'}))
        end.


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_29
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_29').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_29', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_29', undefined),
    allbinary_java:init_field(This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_29', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_29', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_29', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_29'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_29'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_29'}, 'GDExtensionGDNodes':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_29'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_29'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[29])"/><xsl:text> - </xsl:text><xsl:value-of select="$id28"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67932'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67932'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, {local, ?MODULE, 'N67932', 'Ship'}]] end,
        try
        try
        'GDNode':processStats(This),
        Size = (fun(Target_N67973) -&gt; (erlang:get({Target_N67973, '$class'})):size(Target_N67973) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_29'}), 'ShipGDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67932', 'Ship'}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, (fun(Target_N68096) -&gt; (erlang:get({Target_N68096, '$class'})):get(Target_N68096, Index) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_29'}), 'ShipGDGameLayerList'}))),
            erlang:put({local, ?MODULE, 'N67932', 'Ship'}, erlang:get({erlang:get({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}), gdObject})),
            case ((fun(Target_N68185) -&gt; (erlang:get({Target_N68185, '$class'})):getXP(Target_N68185) end)(erlang:get({local, ?MODULE, 'N67932', 'ShipGDGameLayer'})) &lt; (fun(Target_N68201) -&gt; (erlang:get({Target_N68201, '$class'})):'SceneWindowWidth'(Target_N68201) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_29'}))) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67932'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68520', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68531 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68520', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68543 -&gt; erlang:put({local, ?MODULE, 'N68520', gameLayerArray}, OutArray_N68543), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68543) end, OutArrayCall_N68531 end,
        try
            case true of
                true -&gt;
                erlang:error({'RuntimeException'});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68605) -&gt; (erlang:get({Target_N68605, '$class'})):put(Target_N68605, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_29'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_3
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_3').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_3', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_3', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_3', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_3', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_3'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_3'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_3'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_3'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_3'}), invader1Count}) &lt; 9) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68185 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68174', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68197 -&gt; erlang:put({local, ?MODULE, 'N68174', gameLayerArray}, OutArray_N68197), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68197) end, OutArrayCall_N68185 end,
        try
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_3'}), invader1Count}) &lt; 9) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68286) -&gt; (erlang:get({Target_N68286, '$class'})):put(Target_N68286, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_3'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_30
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_30.GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_30').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_30', undefined),
    allbinary_java:init_field(This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_30', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_30', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_30', undefined),
    allbinary_java:init_field(This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_30', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}, 'TouchMotionGestureFactory':getInstance()),
        erlang:put({This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}, 'RectangleCollisionUtil':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[30])"/><xsl:text> - </xsl:text><xsl:value-of select="$id29"/><xsl:text> type=SourisSurObjet parameters=Fire,,yes,,"),
        erlang:put({This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}, 'GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1':new()).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        erlang:put({This, currentRunnable}, erlang:get({This, 'runnable_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'})),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68190'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68190'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N68190', gameLayer}]] end,
        try
        try
        'GDNode':processMotionStats(This, MotionGestureEvent),
        Size = (fun(Target_N68242) -&gt; (erlang:get({Target_N68242, '$class'})):size(Target_N68242) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}), 'FireGDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N68190', gameLayer}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N68190', gameLayer}, (fun(Target_N68342) -&gt; (erlang:get({Target_N68342, '$class'})):get(Target_N68342, Index) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}), 'FireGDGameLayerList'}))),
            Point = (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent),
            case (fun(Target_N68452) -&gt; (erlang:get({Target_N68452, '$class'})):isInside(Target_N68452, (fun(Target_N68472) -&gt; (erlang:get({Target_N68472, '$class'})):getXP(Target_N68472) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})), ((fun(Target_N68492) -&gt; (erlang:get({Target_N68492, '$class'})):getYP(Target_N68492) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})) - 2), (fun(Target_N68513) -&gt; (erlang:get({Target_N68513, '$class'})):getX2(Target_N68513) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})), ((fun(Target_N68533) -&gt; (erlang:get({Target_N68533, '$class'})):getY2(Target_N68533) end)(erlang:get({local, ?MODULE, 'N68190', gameLayer})) + 2), (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)(erlang:get({This, 'rectangleCollisionUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'})) of
                true -&gt;
                case (LastMotionGestureInput =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}), 'PRESSED'})) of
                    true -&gt;
                    throw({'$return', (erlang:get({This, '$class'})):process(This)});
                    false -&gt;
                    case (LastMotionGestureInput =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}), 'RELEASED'})) of
                    true -&gt;
                    (erlang:get({This, '$class'})):processReleased(This);
                    false -&gt; ok
                end
                end;
                false -&gt;
                (erlang:get({This, '$class'})):processReleased(This)
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68190'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processReleased(This) -&gt;
        'GDNode':processReleasedStats(This),
        case (erlang:get({This, currentRunnable}) =/= 'NullRunnable':getInstance()) of
            true -&gt;
            erlang:put({This, currentRunnable}, 'NullRunnable':getInstance()),
            (fun(Target_N69035) -&gt; (erlang:get({Target_N69035, '$class'})):processReleased(Target_N69035) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}), 'NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'}), nodeArray})));
            false -&gt;
            ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N69140', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N69151 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N69140', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N69163 -&gt; erlang:put({local, ?MODULE, 'N69140', gameLayerArray}, OutArray_N69163), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69163) end, OutArrayCall_N69151 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N69216) -&gt; (erlang:get({Target_N69216, '$class'})):put(Target_N69216, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_30'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_30/GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_30
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_30
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_30').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABRunnable']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('ABRunnable', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1', undefined),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'ABRunnable':'$init'(This),
        init_fields(This),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}, 'LogUtil':getInstance()),
        erlang:put({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}, 'CommonStrings':getInstance()),
        erlang:put({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}, 'GDNodeStatsFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}, 'GDGameGlobals':getInstance()).

run(This) -&gt;
        try
            (fun(Target_N68016) -&gt; (erlang:get({Target_N68016, '$class'})):push(Target_N68016, 0, </xsl:text><xsl:value-of select="$id29"/><xsl:text>) end)(erlang:get({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'})),
            (fun(Target_N68054) -&gt; (erlang:get({Target_N68054, '$class'})):process(Target_N68054) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}), 'NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}), nodeArray}))),
            (fun(Target_N68112) -&gt; (erlang:get({Target_N68112, '$class'})):push(Target_N68112, 1, </xsl:text><xsl:value-of select="$id29"/><xsl:text>) end)(erlang:get({This, 'gdNodeStatsFactory_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68158) -&gt; (erlang:get({Target_N68158, '$class'})):put(Target_N68158, allbinary_java:string_concat([erlang:get({erlang:get({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}), 'EXCEPTION_LABEL'}), "Runnable"]), This, erlang:get({erlang:get({This, 'commonStrings_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}), 'RUN'}), E) end)(erlang:get({This, 'logUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1'}))
        end.


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_31
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_31').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_31', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_31', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_31', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_31', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_31', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_31'}, 'GroupLayerManagerListener':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_31'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_31'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_31'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_31'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[31])"/><xsl:text> - </xsl:text><xsl:value-of select="$id30"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        Result = (erlang:get({This, '$class'})):processC(This),
        'GDNode':processStatsE(This),
        Result.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68220 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68232 -&gt; erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, OutArray_N68232), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68232) end, OutArrayCall_N68220 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68285) -&gt; (erlang:get({Target_N68285, '$class'})):put(Target_N68285, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_31'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processC(This) -&gt;
        try
        Size = (fun(Target_N68500) -&gt; (erlang:get({Target_N68500, '$class'})):getGroupSize(Target_N68500, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_31'}), 'BulletGroupInterface'})) end)(erlang:get({This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_31'})),
        case (Size &lt; 1) of
            true -&gt;
            throw({'$return', true});
            false -&gt;
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_32
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_32.GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_32.GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_32').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_32', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_32', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[32])"/><xsl:text> - </xsl:text><xsl:value-of select="$id31"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67948) -&gt; (erlang:get({Target_N67948, '$class'})):putF(Target_N67948, erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        erlang:put({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}), inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), 'GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1':new(), erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}), inputProcessorArray}))),
        Size = erlang:get({'InputFactory':getInstance(), 'MAX'}),
        lists:foreach(fun(Index) -&gt;
            case (Index =/= erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}), unmappedInputProcessorArray}, array:set(Index, 'GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2':new(), erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}), unmappedInputProcessorArray})));
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}), 'NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>'}), 'GDNode':new(</xsl:text><xsl:value-of select="$id31"/><xsl:text>), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'}), nodeArray}))),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68558', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68569 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68558', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68581 -&gt; erlang:put({local, ?MODULE, 'N68558', gameLayerArray}, OutArray_N68581), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68581) end, OutArrayCall_N68569 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68634) -&gt; (erlang:get({Target_N68634, '$class'})):put(Target_N68634, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_32'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_32/GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_32
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_32
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_32').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDRGameInputProcessor']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDRGameInputProcessor', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1', undefined),
    allbinary_java:init_field(This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1', false),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'GDRGameInputProcessor':'$init'(This),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1'}, false).

% throws Exception
processEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        (fun(Target_N67868) -&gt; (erlang:get({Target_N67868, '$class'})):processEvent(Target_N67868, AllbinaryLayerManager, GameKeyEvent) end)(erlang:get({This, releasedGameInputProcessor})),
        (fun(Target_N67910) -&gt; (erlang:get({Target_N67910, '$class'})):process(Target_N67910) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1'}), 'NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1'}), nodeArray}))).

% throws Exception
processReleasedEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        (fun(Target_N68065) -&gt; (erlang:get({Target_N68065, '$class'})):processReleased(Target_N68065) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1'}), 'NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1'}), nodeArray}))),
        (fun(Target_N68123) -&gt; (erlang:get({Target_N68123, '$class'})):processReleasedEvent(Target_N68123, AllbinaryLayerManager, GameKeyEvent) end)(erlang:get({This, releasedGameInputProcessor})).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_32/GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_32
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_32
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_32').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameInputProcessor']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GameInputProcessor', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2', undefined),
    allbinary_java:init_field(This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2', false),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'GameInputProcessor':'$init'(This),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2'}, false).

% throws Exception
processEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        ok.

% throws Exception
processReleasedEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        ok.

% throws Exception
process(This, AllbinaryLayerManager, KeyAsInteger) -&gt;
        ok.

% throws Exception
processReleased(This, AllbinaryLayerManager, KeyAsInteger) -&gt;
        ok.


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_33
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_33').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_33', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_33', undefined),
    allbinary_java:init_field(This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_33', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_33', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_33', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_33'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_33'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_33'}, 'GDExtensionGDNodes':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_33'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_33'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[33])"/><xsl:text> - </xsl:text><xsl:value-of select="$id32"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67932'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67932'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, {local, ?MODULE, 'N67932', 'Ship'}]] end,
        try
        try
        'GDNode':processStats(This),
        Size = (fun(Target_N67973) -&gt; (erlang:get({Target_N67973, '$class'})):size(Target_N67973) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_33'}), 'ShipGDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67932', 'Ship'}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, (fun(Target_N68096) -&gt; (erlang:get({Target_N68096, '$class'})):get(Target_N68096, Index) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_33'}), 'ShipGDGameLayerList'}))),
            erlang:put({local, ?MODULE, 'N67932', 'Ship'}, erlang:get({erlang:get({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}), gdObject})),
            case ((fun(Target_N68185) -&gt; (erlang:get({Target_N68185, '$class'})):getXP(Target_N68185) end)(erlang:get({local, ?MODULE, 'N67932', 'ShipGDGameLayer'})) &gt; 50) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67932'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68505', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68516 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68505', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68528 -&gt; erlang:put({local, ?MODULE, 'N68505', gameLayerArray}, OutArray_N68528), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68528) end, OutArrayCall_N68516 end,
        try
            case true of
                true -&gt;
                erlang:error({'RuntimeException'});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68590) -&gt; (erlang:get({Target_N68590, '$class'})):put(Target_N68590, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_33'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_34
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_34.GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_34.GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_34').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_34', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_34', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[34])"/><xsl:text> - </xsl:text><xsl:value-of select="$id33"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67948) -&gt; (erlang:get({Target_N67948, '$class'})):putF(Target_N67948, erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        erlang:put({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}), inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), 'GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1':new(), erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}), inputProcessorArray}))),
        Size = erlang:get({'InputFactory':getInstance(), 'MAX'}),
        lists:foreach(fun(Index) -&gt;
            case (Index =/= erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}), unmappedInputProcessorArray}, array:set(Index, 'GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2':new(), erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}), unmappedInputProcessorArray})));
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), 'GDNode':new(</xsl:text><xsl:value-of select="$id33"/><xsl:text>), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'}), nodeArray}))),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68558', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68569 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68558', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68581 -&gt; erlang:put({local, ?MODULE, 'N68558', gameLayerArray}, OutArray_N68581), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68581) end, OutArrayCall_N68569 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68634) -&gt; (erlang:get({Target_N68634, '$class'})):put(Target_N68634, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_34'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_34/GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_34
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_34
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_34').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDRGameInputProcessor']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDRGameInputProcessor', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1', undefined),
    allbinary_java:init_field(This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1', false),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'GDRGameInputProcessor':'$init'(This),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1'}, false).

% throws Exception
processEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        (fun(Target_N67868) -&gt; (erlang:get({Target_N67868, '$class'})):processEvent(Target_N67868, AllbinaryLayerManager, GameKeyEvent) end)(erlang:get({This, releasedGameInputProcessor})),
        (fun(Target_N67910) -&gt; (erlang:get({Target_N67910, '$class'})):process(Target_N67910) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1'}), 'NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1'}), nodeArray}))).

% throws Exception
processReleasedEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        (fun(Target_N68065) -&gt; (erlang:get({Target_N68065, '$class'})):processReleased(Target_N68065) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1'}), 'NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1'}), nodeArray}))),
        (fun(Target_N68123) -&gt; (erlang:get({Target_N68123, '$class'})):processReleasedEvent(Target_N68123, AllbinaryLayerManager, GameKeyEvent) end)(erlang:get({This, releasedGameInputProcessor})).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_34/GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_34
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_34
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_34').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameInputProcessor']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GameInputProcessor', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2', undefined),
    allbinary_java:init_field(This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2', false),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'GameInputProcessor':'$init'(This),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2'}, false).

% throws Exception
processEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        ok.

% throws Exception
processReleasedEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        ok.

% throws Exception
process(This, AllbinaryLayerManager, KeyAsInteger) -&gt;
        ok.

% throws Exception
processReleased(This, AllbinaryLayerManager, KeyAsInteger) -&gt;
        ok.


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_35
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_35').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_35', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35', undefined),
    allbinary_java:init_field(This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_35', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_35', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}, 'GDExtensionGDNodes':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[35])"/><xsl:text> - </xsl:text><xsl:value-of select="$id34"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67932'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67932'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, {local, ?MODULE, 'N67932', 'Ship'}]] end,
        try
        try
        'GDNode':processStats(This),
        Size = (fun(Target_N67973) -&gt; (erlang:get({Target_N67973, '$class'})):size(Target_N67973) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}), 'ShipGDGameLayerList'})),
        erlang:put({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67932', 'Ship'}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}, (fun(Target_N68096) -&gt; (erlang:get({Target_N68096, '$class'})):get(Target_N68096, Index) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'}), 'ShipGDGameLayerList'}))),
            erlang:put({local, ?MODULE, 'N67932', 'Ship'}, erlang:get({erlang:get({local, ?MODULE, 'N67932', 'ShipGDGameLayer'}), gdObject})),
            case ((fun(Target_N68185) -&gt; (erlang:get({Target_N68185, '$class'})):getXP(Target_N68185) end)(erlang:get({local, ?MODULE, 'N67932', 'ShipGDGameLayer'})) &lt; ((fun(Target_N68205) -&gt; (erlang:get({Target_N68205, '$class'})):'SceneWindowWidth'(Target_N68205) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'})) - 50)) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67932'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68529', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68540 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68529', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68552 -&gt; erlang:put({local, ?MODULE, 'N68529', gameLayerArray}, OutArray_N68552), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68552) end, OutArrayCall_N68540 end,
        try
            case true of
                true -&gt;
                erlang:error({'RuntimeException'});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68614) -&gt; (erlang:get({Target_N68614, '$class'})):put(Target_N68614, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_35'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_36
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_36.GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_36.GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_36').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_36', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_36', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[36])"/><xsl:text> - </xsl:text><xsl:value-of select="$id35"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67948) -&gt; (erlang:get({Target_N67948, '$class'})):putF(Target_N67948, erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        erlang:put({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}), inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')), 'GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1':new(), erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}), inputProcessorArray}))),
        Size = erlang:get({'InputFactory':getInstance(), 'MAX'}),
        lists:foreach(fun(Index) -&gt;
            case (Index =/= erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0'))) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}), unmappedInputProcessorArray}, array:set(Index, 'GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2':new(), erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}), unmappedInputProcessorArray})));
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}), 'NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>'}), 'GDNode':new(</xsl:text><xsl:value-of select="$id35"/><xsl:text>), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'}), nodeArray}))),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68558', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68569 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68558', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68581 -&gt; erlang:put({local, ?MODULE, 'N68558', gameLayerArray}, OutArray_N68581), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68581) end, OutArrayCall_N68569 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68634) -&gt; (erlang:get({Target_N68634, '$class'})):put(Target_N68634, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_36'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_36/GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_36
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_36
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_36').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDRGameInputProcessor']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDRGameInputProcessor', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1', undefined),
    allbinary_java:init_field(This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1', false),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'GDRGameInputProcessor':'$init'(This),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1'}, false).

% throws Exception
processEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        (fun(Target_N67868) -&gt; (erlang:get({Target_N67868, '$class'})):processEvent(Target_N67868, AllbinaryLayerManager, GameKeyEvent) end)(erlang:get({This, releasedGameInputProcessor})),
        (fun(Target_N67910) -&gt; (erlang:get({Target_N67910, '$class'})):process(Target_N67910) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1'}), 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1'}), nodeArray}))).

% throws Exception
processReleasedEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        (fun(Target_N68065) -&gt; (erlang:get({Target_N68065, '$class'})):processReleased(Target_N68065) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1'}), 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1'}), nodeArray}))),
        (fun(Target_N68123) -&gt; (erlang:get({Target_N68123, '$class'})):processReleasedEvent(Target_N68123, AllbinaryLayerManager, GameKeyEvent) end)(erlang:get({This, releasedGameInputProcessor})).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_36/GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_36
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_36
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_36').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameInputProcessor']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GameInputProcessor', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2', undefined),
    allbinary_java:init_field(This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2', false),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'GameInputProcessor':'$init'(This),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'hasPressed_pGD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2'}, false).

% throws Exception
processEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        ok.

% throws Exception
processReleasedEvent(This, AllbinaryLayerManager, GameKeyEvent) -&gt;
        ok.

% throws Exception
process(This, AllbinaryLayerManager, KeyAsInteger) -&gt;
        ok.

% throws Exception
processReleased(This, AllbinaryLayerManager, KeyAsInteger) -&gt;
        ok.


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_37
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_37').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_37', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_37', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_37', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_37', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_37', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_37'}, 'GroupLayerManagerListener':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_37'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_37'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_37'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_37'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[37])"/><xsl:text> - </xsl:text><xsl:value-of select="$id36"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        Result = (erlang:get({This, '$class'})):processC(This),
        'GDNode':processStatsE(This),
        Result.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68220 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68232 -&gt; erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, OutArray_N68232), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68232) end, OutArrayCall_N68220 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68285) -&gt; (erlang:get({Target_N68285, '$class'})):put(Target_N68285, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_37'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processC(This) -&gt;
        try
        Size = (fun(Target_N68500) -&gt; (erlang:get({Target_N68500, '$class'})):getGroupSize(Target_N68500, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_37'}), 'BulletGroupInterface'})) end)(erlang:get({This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_37'})),
        case (Size &lt; 1) of
            true -&gt;
            throw({'$return', true});
            false -&gt;
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_38
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Bullet
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Enemy

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_38').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_38', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_38', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[38])"/><xsl:text> - </xsl:text><xsl:value-of select="$id37"/><xsl:text> type=CollisionNP parameters=Bullet,Enemy,,,").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67935'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67935', result}, {local, ?MODULE, 'N67935', index2}, {local, ?MODULE, 'N67935', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67935', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'BulletGDGameLayerList'}),
        EnemySize3 = (fun(Target_N68060) -&gt; (erlang:get({Target_N68060, '$class'})):size(Target_N68060) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'})),
        lists:foreach(fun(EnemyIndex3) -&gt;
            GdGameLayerList = ((fun(Target_N68135) -&gt; (erlang:get({Target_N68135, '$class'})):get(Target_N68135, EnemyIndex3) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'}))),
            erlang:put({local, ?MODULE, 'N67935', index2}, 0),
            (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index2}) &lt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of true -&gt;
                InitialSize2 = (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2),
                GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, erlang:get({local, ?MODULE, 'N67935', index2})),
                erlang:put({local, ?MODULE, 'N67935', index}, 0),
                (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
                    InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                    GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67935', index})),
                    case (fun(Target_N68522) -&gt; (erlang:get({Target_N68522, '$class'})):isCollision(Target_N68522, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                        true -&gt;
                        case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                            true -&gt;
                            (fun(Target_N68597) -&gt; (erlang:get({Target_N68597, '$class'})):putF(Target_N68597, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                            throw({'$return', erlang:get({local, ?MODULE, 'N67935', result})});
                            false -&gt; ok
                        end,
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(9, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(25, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                        erlang:put({local, ?MODULE, 'N67935', result}, true);
                        false -&gt; ok
                    end,
                    case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                        true -&gt;
                        erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) - 1);
                        false -&gt; ok
                    end,
                    erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) + 1),
                    Loop();
                false -&gt; ok end end)(),
                case (InitialSize2 &gt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) - 1);
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) + 1),
                Loop();
            false -&gt; ok end end)()
        end, allbinary_java:seq(0, EnemySize3 - 1)),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N67935', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69241'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69241'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N69241', result}, {local, ?MODULE, 'N69241', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N69241', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'BulletGDGameLayerList'}),
        EnemySize3 = (fun(Target_N69366) -&gt; (erlang:get({Target_N69366, '$class'})):size(Target_N69366) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'})),
        lists:foreach(fun(EnemyIndex3) -&gt;
            GdGameLayerList = ((fun(Target_N69441) -&gt; (erlang:get({Target_N69441, '$class'})):get(Target_N69441, EnemyIndex3) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'}))),
            GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, Index3),
            erlang:put({local, ?MODULE, 'N69241', index}, 0),
            (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N69241', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
                InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N69241', index})),
                case (fun(Target_N69747) -&gt; (erlang:get({Target_N69747, '$class'})):isCollision(Target_N69747, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                    true -&gt;
                    case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                        true -&gt;
                        (fun(Target_N69822) -&gt; (erlang:get({Target_N69822, '$class'})):putF(Target_N69822, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N69241', result})});
                        false -&gt; ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(9, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}, array:set(25, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), tempGameLayerArray}))),
                    erlang:put({local, ?MODULE, 'N69241', result}, true);
                    false -&gt; ok
                end,
                case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N69241', index}, erlang:get({local, ?MODULE, 'N69241', index}) - 1);
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N69241', index}, erlang:get({local, ?MODULE, 'N69241', index}) + 1),
                Loop();
            false -&gt; ok end end)()
        end, allbinary_java:seq(0, EnemySize3 - 1)),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N69241', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69241'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70522'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70522'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N70522', result}, {local, ?MODULE, 'N70522', gameLayerArray}]] end,
        try
        erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, GameLayerArray),
        try
        erlang:put({local, ?MODULE, 'N70522', result}, false),
        try
            BulletGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'BulletGDGameLayerList'}),
            case ((erlang:get({BulletGDGameLayerList, '$class'})):size(BulletGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            BulletGDGameLayer = (erlang:get({BulletGDGameLayerList, '$class'})):get(BulletGDGameLayerList, 0),
            Bullet = erlang:get({BulletGDGameLayer, gdObject}),
            SizeG25 = (fun(Target_N70835) -&gt; (erlang:get({Target_N70835, '$class'})):size(Target_N70835) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'})),
            lists:foreach(fun(IndexG25) -&gt;
                EnemyGDGameLayerList25 = (fun(Target_N70907) -&gt; (erlang:get({Target_N70907, '$class'})):get(Target_N70907, IndexG25) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), 'EnemyGDGameLayerListOfList'})),
                case ((erlang:get({EnemyGDGameLayerList25, '$class'})):size(EnemyGDGameLayerList25) =:= 0) of
                    true -&gt;
                    throw({'$return', false});
                    false -&gt; ok
                end,
                EnemyGDGameLayer25 = (erlang:get({EnemyGDGameLayerList25, '$class'})):get(EnemyGDGameLayerList25, 0),
                Enemy25 = erlang:get({EnemyGDGameLayer25, gdObject}),
                case (fun(Target_N71168) -&gt; (erlang:get({Target_N71168, '$class'})):isCollision(Target_N71168, EnemyGDGameLayer25, BulletGDGameLayer) end)((erlang:get({EnemyGDGameLayer25, '$class'})):getCollidableInferface(EnemyGDGameLayer25)) of
                    true -&gt;
                    case (erlang:get({EnemyGDGameLayer25, '$class'})):isDestroyed(EnemyGDGameLayer25) of
                        true -&gt;
                        (fun(Target_N71243) -&gt; (erlang:get({Target_N71243, '$class'})):putF(Target_N71243, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'}), " GD Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N70522', result})});
                        false -&gt; ok
                    end,
                    erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, array:set(9, BulletGDGameLayer, erlang:get({local, ?MODULE, 'N70522', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})),
                    erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, array:set(25, EnemyGDGameLayer25, erlang:get({local, ?MODULE, 'N70522', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})),
                    erlang:put({local, ?MODULE, 'N70522', result}, true);
                    false -&gt; ok
                end
            end, allbinary_java:seq(0, SizeG25 - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N71498) -&gt; (erlang:get({Target_N71498, '$class'})):put(Target_N71498, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_38'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({local, ?MODULE, 'N70522', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue
        after
            case erlang:get({'$out_array_taking', 'processGD', 1, 1}) of true -&gt; ok; _ -&gt; allbinary_java:publish_array_update(GameLayerArray, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})) end,
            ok end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70522'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_39
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Bullet
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Bomb

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_39').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_39', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_39', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[39])"/><xsl:text> - </xsl:text><xsl:value-of select="$id38"/><xsl:text> type=CollisionNP parameters=Bullet,Bomb,,,").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67935'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67935', result}, {local, ?MODULE, 'N67935', index2}, {local, ?MODULE, 'N67935', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67935', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), 'BulletGDGameLayerList'}),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), 'BombGDGameLayerList'}),
        erlang:put({local, ?MODULE, 'N67935', index2}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index2}) &lt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of true -&gt;
            InitialSize2 = (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2),
            GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, erlang:get({local, ?MODULE, 'N67935', index2})),
            erlang:put({local, ?MODULE, 'N67935', index}, 0),
            (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
                InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67935', index})),
                case (fun(Target_N68418) -&gt; (erlang:get({Target_N68418, '$class'})):isCollision(Target_N68418, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                    true -&gt;
                    case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                        true -&gt;
                        (fun(Target_N68493) -&gt; (erlang:get({Target_N68493, '$class'})):putF(Target_N68493, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N67935', result})});
                        false -&gt; ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}, array:set(9, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}, array:set(41, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}))),
                    erlang:put({local, ?MODULE, 'N67935', result}, true);
                    false -&gt; ok
                end,
                case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) - 1);
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) + 1),
                Loop();
            false -&gt; ok end end)(),
            case (InitialSize2 &gt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) + 1),
            Loop();
        false -&gt; ok end end)(),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N67935', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69071'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69071'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N69071', result}, {local, ?MODULE, 'N69071', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N69071', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), 'BulletGDGameLayerList'}),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), 'BombGDGameLayerList'}),
        GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, Index3),
        erlang:put({local, ?MODULE, 'N69071', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N69071', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N69071', index})),
            case (fun(Target_N69473) -&gt; (erlang:get({Target_N69473, '$class'})):isCollision(Target_N69473, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                true -&gt;
                case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                    true -&gt;
                    (fun(Target_N69548) -&gt; (erlang:get({Target_N69548, '$class'})):putF(Target_N69548, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                    throw({'$return', erlang:get({local, ?MODULE, 'N69071', result})});
                    false -&gt; ok
                end,
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}, array:set(9, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}, array:set(41, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), tempGameLayerArray}))),
                erlang:put({local, ?MODULE, 'N69071', result}, true);
                false -&gt; ok
            end,
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N69071', index}, erlang:get({local, ?MODULE, 'N69071', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N69071', index}, erlang:get({local, ?MODULE, 'N69071', index}) + 1),
            Loop();
        false -&gt; ok end end)(),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N69071', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69071'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, GameLayerArray),
        try
        erlang:put({local, ?MODULE, 'N70182', result}, false),
        try
            BulletGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), 'BulletGDGameLayerList'}),
            case ((erlang:get({BulletGDGameLayerList, '$class'})):size(BulletGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            BulletGDGameLayer = (erlang:get({BulletGDGameLayerList, '$class'})):get(BulletGDGameLayerList, 0),
            Bullet = erlang:get({BulletGDGameLayer, gdObject}),
            BombGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), 'BombGDGameLayerList'}),
            case ((erlang:get({BombGDGameLayerList, '$class'})):size(BombGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            BombGDGameLayer25 = (erlang:get({BombGDGameLayerList, '$class'})):get(BombGDGameLayerList, 0),
            Bomb25 = erlang:get({BombGDGameLayer25, gdObject}),
            case (fun(Target_N70732) -&gt; (erlang:get({Target_N70732, '$class'})):isCollision(Target_N70732, BombGDGameLayer25, BulletGDGameLayer) end)((erlang:get({BombGDGameLayer25, '$class'})):getCollidableInferface(BombGDGameLayer25)) of
                true -&gt;
                case (erlang:get({BombGDGameLayer25, '$class'})):isDestroyed(BombGDGameLayer25) of
                    true -&gt;
                    (fun(Target_N70807) -&gt; (erlang:get({Target_N70807, '$class'})):putF(Target_N70807, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'}), " GD Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                    throw({'$return', erlang:get({local, ?MODULE, 'N70182', result})});
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, array:set(9, BulletGDGameLayer, erlang:get({local, ?MODULE, 'N70182', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})),
                erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, array:set(41, BombGDGameLayer25, erlang:get({local, ?MODULE, 'N70182', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})),
                erlang:put({local, ?MODULE, 'N70182', result}, true);
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N70996) -&gt; (erlang:get({Target_N70996, '$class'})):put(Target_N70996, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_39'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({local, ?MODULE, 'N70182', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue
        after
            case erlang:get({'$out_array_taking', 'processGD', 1, 1}) of true -&gt; ok; _ -&gt; allbinary_java:publish_array_update(GameLayerArray, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})) end,
            ok end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_4
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_4').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_4', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_4', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_4', undefined),
    allbinary_java:init_field(This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_4', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_4', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_4', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_4'}, 'GameTickTimeDelayHelperFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_4'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_4'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_4'}, 'GDExtensionGDNodes':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_4'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_4'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[4])"/><xsl:text> - </xsl:text><xsl:value-of select="$id3"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,=,-1,").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67992', result}, false),
        case (erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_4'}), controlsTimeoutTime}) =:= (-1)) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N67992', result}, true);
            false -&gt;
            ok
        end,
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N67992', result}).

% throws Exception
processIndex(This, Index) when is_integer(Index) -&gt;
        'GDNode':processIndexStats(This, Index),
        (erlang:get({This, '$class'})):process(This);
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68446', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68457 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68446', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68469 -&gt; erlang:put({local, ?MODULE, 'N68446', gameLayerArray}, OutArray_N68469), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68469) end, OutArrayCall_N68457 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68522) -&gt; (erlang:get({Target_N68522, '$class'})):put(Target_N68522, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_4'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_40
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Bullet
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Base

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_40').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_40', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_40', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[40])"/><xsl:text> - </xsl:text><xsl:value-of select="$id39"/><xsl:text> type=CollisionNP parameters=Bullet,Base,,,").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67935'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67935', result}, {local, ?MODULE, 'N67935', index2}, {local, ?MODULE, 'N67935', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67935', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), 'BulletGDGameLayerList'}),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), 'BaseGDGameLayerList'}),
        erlang:put({local, ?MODULE, 'N67935', index2}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index2}) &lt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of true -&gt;
            InitialSize2 = (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2),
            GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, erlang:get({local, ?MODULE, 'N67935', index2})),
            erlang:put({local, ?MODULE, 'N67935', index}, 0),
            (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
                InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67935', index})),
                case (fun(Target_N68418) -&gt; (erlang:get({Target_N68418, '$class'})):isCollision(Target_N68418, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                    true -&gt;
                    case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                        true -&gt;
                        (fun(Target_N68493) -&gt; (erlang:get({Target_N68493, '$class'})):putF(Target_N68493, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N67935', result})});
                        false -&gt; ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}, array:set(9, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}, array:set(44, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}))),
                    erlang:put({local, ?MODULE, 'N67935', result}, true);
                    false -&gt; ok
                end,
                case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) - 1);
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) + 1),
                Loop();
            false -&gt; ok end end)(),
            case (InitialSize2 &gt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) + 1),
            Loop();
        false -&gt; ok end end)(),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N67935', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69071'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69071'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N69071', result}, {local, ?MODULE, 'N69071', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N69071', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), 'BulletGDGameLayerList'}),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), 'BaseGDGameLayerList'}),
        GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, Index3),
        erlang:put({local, ?MODULE, 'N69071', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N69071', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N69071', index})),
            case (fun(Target_N69473) -&gt; (erlang:get({Target_N69473, '$class'})):isCollision(Target_N69473, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                true -&gt;
                case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                    true -&gt;
                    (fun(Target_N69548) -&gt; (erlang:get({Target_N69548, '$class'})):putF(Target_N69548, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                    throw({'$return', erlang:get({local, ?MODULE, 'N69071', result})});
                    false -&gt; ok
                end,
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}, array:set(9, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}, array:set(44, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), tempGameLayerArray}))),
                erlang:put({local, ?MODULE, 'N69071', result}, true);
                false -&gt; ok
            end,
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N69071', index}, erlang:get({local, ?MODULE, 'N69071', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N69071', index}, erlang:get({local, ?MODULE, 'N69071', index}) + 1),
            Loop();
        false -&gt; ok end end)(),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N69071', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69071'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, GameLayerArray),
        try
        erlang:put({local, ?MODULE, 'N70182', result}, false),
        try
            BulletGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), 'BulletGDGameLayerList'}),
            case ((erlang:get({BulletGDGameLayerList, '$class'})):size(BulletGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            BulletGDGameLayer = (erlang:get({BulletGDGameLayerList, '$class'})):get(BulletGDGameLayerList, 0),
            Bullet = erlang:get({BulletGDGameLayer, gdObject}),
            BaseGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), 'BaseGDGameLayerList'}),
            case ((erlang:get({BaseGDGameLayerList, '$class'})):size(BaseGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            BaseGDGameLayer25 = (erlang:get({BaseGDGameLayerList, '$class'})):get(BaseGDGameLayerList, 0),
            Base25 = erlang:get({BaseGDGameLayer25, gdObject}),
            case (fun(Target_N70732) -&gt; (erlang:get({Target_N70732, '$class'})):isCollision(Target_N70732, BaseGDGameLayer25, BulletGDGameLayer) end)((erlang:get({BaseGDGameLayer25, '$class'})):getCollidableInferface(BaseGDGameLayer25)) of
                true -&gt;
                case (erlang:get({BaseGDGameLayer25, '$class'})):isDestroyed(BaseGDGameLayer25) of
                    true -&gt;
                    (fun(Target_N70807) -&gt; (erlang:get({Target_N70807, '$class'})):putF(Target_N70807, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'}), " GD Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                    throw({'$return', erlang:get({local, ?MODULE, 'N70182', result})});
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, array:set(9, BulletGDGameLayer, erlang:get({local, ?MODULE, 'N70182', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})),
                erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, array:set(44, BaseGDGameLayer25, erlang:get({local, ?MODULE, 'N70182', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})),
                erlang:put({local, ?MODULE, 'N70182', result}, true);
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N70996) -&gt; (erlang:get({Target_N70996, '$class'})):put(Target_N70996, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_40'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({local, ?MODULE, 'N70182', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue
        after
            case erlang:get({'$out_array_taking', 'processGD', 1, 1}) of true -&gt; ok; _ -&gt; allbinary_java:publish_array_update(GameLayerArray, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})) end,
            ok end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_41
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Bullet
% import org.allbinary.game.canvas.GD0GDObjectsFactory

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_41').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_41', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_41', undefined),
    allbinary_java:init_field(This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_41', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_41', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_41', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_41'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_41'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_41'}, 'GDExtensionGDNodes':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_41'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_41'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[41])"/><xsl:text> - </xsl:text><xsl:value-of select="$id40"/><xsl:text> type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        'GDNode':processStatsE(This),
        false.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68220 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68232 -&gt; erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, OutArray_N68232), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68232) end, OutArrayCall_N68220 end,
        try
            BulletGDGameLayer = array:get(9, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})),
            Bullet = erlang:get({BulletGDGameLayer, gdObject}),
            case ((erlang:get({BulletGDGameLayer, '$class'})):getYP(BulletGDGameLayer) &lt; (-(erlang:get({Bullet, '$class'})):'Height'(Bullet, undefined))) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68473) -&gt; (erlang:get({Target_N68473, '$class'})):put(Target_N68473, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_41'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_42
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Bomb
% import org.allbinary.game.canvas.GD0GDObjectsFactory

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_42').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_42', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_42', undefined),
    allbinary_java:init_field(This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_42', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_42', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_42', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_42'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_42'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_42'}, 'GDExtensionGDNodes':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_42'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_42'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[42])"/><xsl:text> - </xsl:text><xsl:value-of select="$id41"/><xsl:text> type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        'GDNode':processStatsE(This),
        false.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68220 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68232 -&gt; erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, OutArray_N68232), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68232) end, OutArrayCall_N68220 end,
        try
            BombGDGameLayer = array:get(16, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})),
            Bomb = erlang:get({BombGDGameLayer, gdObject}),
            case ((erlang:get({BombGDGameLayer, '$class'})):getYP(BombGDGameLayer) &gt; (fun(Target_N68406) -&gt; (erlang:get({Target_N68406, '$class'})):'SceneWindowHeight'(Target_N68406) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_42'}))) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68465) -&gt; (erlang:get({Target_N68465, '$class'})):put(Target_N68465, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_42'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_43
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Bomb
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Base

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_43').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_43', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_43', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[43])"/><xsl:text> - </xsl:text><xsl:value-of select="$id42"/><xsl:text> type=CollisionNP parameters=Bomb,Base,,,").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67935'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67935', result}, {local, ?MODULE, 'N67935', index2}, {local, ?MODULE, 'N67935', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67935', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), 'BombGDGameLayerList'}),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), 'BaseGDGameLayerList'}),
        erlang:put({local, ?MODULE, 'N67935', index2}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index2}) &lt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of true -&gt;
            InitialSize2 = (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2),
            GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, erlang:get({local, ?MODULE, 'N67935', index2})),
            erlang:put({local, ?MODULE, 'N67935', index}, 0),
            (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
                InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67935', index})),
                case (fun(Target_N68418) -&gt; (erlang:get({Target_N68418, '$class'})):isCollision(Target_N68418, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                    true -&gt;
                    case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                        true -&gt;
                        (fun(Target_N68493) -&gt; (erlang:get({Target_N68493, '$class'})):putF(Target_N68493, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N67935', result})});
                        false -&gt; ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}, array:set(16, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}, array:set(44, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}))),
                    erlang:put({local, ?MODULE, 'N67935', result}, true);
                    false -&gt; ok
                end,
                case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) - 1);
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) + 1),
                Loop();
            false -&gt; ok end end)(),
            case (InitialSize2 &gt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) + 1),
            Loop();
        false -&gt; ok end end)(),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N67935', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69071'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69071'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N69071', result}, {local, ?MODULE, 'N69071', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N69071', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), 'BombGDGameLayerList'}),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), 'BaseGDGameLayerList'}),
        GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, Index3),
        erlang:put({local, ?MODULE, 'N69071', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N69071', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N69071', index})),
            case (fun(Target_N69473) -&gt; (erlang:get({Target_N69473, '$class'})):isCollision(Target_N69473, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                true -&gt;
                case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                    true -&gt;
                    (fun(Target_N69548) -&gt; (erlang:get({Target_N69548, '$class'})):putF(Target_N69548, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                    throw({'$return', erlang:get({local, ?MODULE, 'N69071', result})});
                    false -&gt; ok
                end,
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}, array:set(16, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}, array:set(44, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), tempGameLayerArray}))),
                erlang:put({local, ?MODULE, 'N69071', result}, true);
                false -&gt; ok
            end,
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N69071', index}, erlang:get({local, ?MODULE, 'N69071', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N69071', index}, erlang:get({local, ?MODULE, 'N69071', index}) + 1),
            Loop();
        false -&gt; ok end end)(),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N69071', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69071'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, GameLayerArray),
        try
        erlang:put({local, ?MODULE, 'N70182', result}, false),
        try
            BombGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), 'BombGDGameLayerList'}),
            case ((erlang:get({BombGDGameLayerList, '$class'})):size(BombGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            BombGDGameLayer = (erlang:get({BombGDGameLayerList, '$class'})):get(BombGDGameLayerList, 0),
            Bomb = erlang:get({BombGDGameLayer, gdObject}),
            BaseGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), 'BaseGDGameLayerList'}),
            case ((erlang:get({BaseGDGameLayerList, '$class'})):size(BaseGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            BaseGDGameLayer25 = (erlang:get({BaseGDGameLayerList, '$class'})):get(BaseGDGameLayerList, 0),
            Base25 = erlang:get({BaseGDGameLayer25, gdObject}),
            case (fun(Target_N70732) -&gt; (erlang:get({Target_N70732, '$class'})):isCollision(Target_N70732, BaseGDGameLayer25, BombGDGameLayer) end)((erlang:get({BaseGDGameLayer25, '$class'})):getCollidableInferface(BaseGDGameLayer25)) of
                true -&gt;
                case (erlang:get({BaseGDGameLayer25, '$class'})):isDestroyed(BaseGDGameLayer25) of
                    true -&gt;
                    (fun(Target_N70807) -&gt; (erlang:get({Target_N70807, '$class'})):putF(Target_N70807, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'}), " GD Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                    throw({'$return', erlang:get({local, ?MODULE, 'N70182', result})});
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, array:set(16, BombGDGameLayer, erlang:get({local, ?MODULE, 'N70182', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})),
                erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, array:set(44, BaseGDGameLayer25, erlang:get({local, ?MODULE, 'N70182', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})),
                erlang:put({local, ?MODULE, 'N70182', result}, true);
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N70996) -&gt; (erlang:get({Target_N70996, '$class'})):put(Target_N70996, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_43'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({local, ?MODULE, 'N70182', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue
        after
            case erlang:get({'$out_array_taking', 'processGD', 1, 1}) of true -&gt; ok; _ -&gt; allbinary_java:publish_array_update(GameLayerArray, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})) end,
            ok end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_44
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGDResources

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_44').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'resources_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id70"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, 'GameTickTimeDelayHelperFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'resources_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, 'GD0SpecialAnimationGDResources':getInstance()),
        erlang:put({This, 'EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id70"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[74])"/><xsl:text> - </xsl:text><xsl:value-of select="$id70"/><xsl:text> position=29 type=BuiltinCommonInstructions::Standard disable="),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[44])"/><xsl:text> - </xsl:text><xsl:value-of select="$id43"/><xsl:text> type=Timer parameters=,15,UFOTimer,").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        erlang:put({erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}), 'UFOTimerTimeDelayHelper'}), delay}, ((1000 * 15))),
        case (fun(Target_N68150) -&gt; (erlang:get({Target_N68150, '$class'})):isTime(Target_N68150, erlang:get({erlang:get({This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}), startTime})) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}), 'UFOTimerTimeDelayHelper'})) of
            true -&gt;
            throw({'$return', true});
            false -&gt;
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68424', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68435 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68424', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68447 -&gt; erlang:put({local, ?MODULE, 'N68424', gameLayerArray}, OutArray_N68447), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68447) end, OutArrayCall_N68435 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68500) -&gt; (erlang:get({Target_N68500, '$class'})):put(Target_N68500, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_45
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_45').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_45', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_45', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_45', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_45', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_45', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_45'}, 'GroupLayerManagerListener':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_45'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_45'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_45'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_45'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[45])"/><xsl:text> - </xsl:text><xsl:value-of select="$id44"/><xsl:text> type=NbObjet parameters=UFO,&lt;,1,").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        Result = (erlang:get({This, '$class'})):processC(This),
        'GDNode':processStatsE(This),
        Result.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68220 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68232 -&gt; erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, OutArray_N68232), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68232) end, OutArrayCall_N68220 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68285) -&gt; (erlang:get({Target_N68285, '$class'})):put(Target_N68285, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_45'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processC(This) -&gt;
        try
        Size = (fun(Target_N68500) -&gt; (erlang:get({Target_N68500, '$class'})):getGroupSize(Target_N68500, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_45'}), 'UFOGroupInterface'})) end)(erlang:get({This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_45'})),
        case (Size &lt; 1) of
            true -&gt;
            throw({'$return', true});
            false -&gt;
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_46
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_46').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_46', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_46'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[46])"/><xsl:text> - </xsl:text><xsl:value-of select="$id45"/><xsl:text> type=SoundStopped parameters=,5,").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N67875', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67886 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67875', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N67898 -&gt; erlang:put({local, ?MODULE, 'N67875', gameLayerArray}, OutArray_N67898), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67898) end, OutArrayCall_N67886 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N67951) -&gt; (erlang:get({Target_N67951, '$class'})):put(Target_N67951, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_46'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_47
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Bullet
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0GDObjectsFactory.UFO

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_47').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_47', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_47', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[47])"/><xsl:text> - </xsl:text><xsl:value-of select="$id46"/><xsl:text> type=CollisionNP parameters=UFO,Bullet,,,").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67935'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67935', result}, {local, ?MODULE, 'N67935', index2}, {local, ?MODULE, 'N67935', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67935', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), 'UFOGDGameLayerList'}),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), 'BulletGDGameLayerList'}),
        erlang:put({local, ?MODULE, 'N67935', index2}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index2}) &lt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of true -&gt;
            InitialSize2 = (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2),
            GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, erlang:get({local, ?MODULE, 'N67935', index2})),
            erlang:put({local, ?MODULE, 'N67935', index}, 0),
            (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
                InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67935', index})),
                case (fun(Target_N68418) -&gt; (erlang:get({Target_N68418, '$class'})):isCollision(Target_N68418, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                    true -&gt;
                    case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                        true -&gt;
                        (fun(Target_N68493) -&gt; (erlang:get({Target_N68493, '$class'})):putF(Target_N68493, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N67935', result})});
                        false -&gt; ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}, array:set(15, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}, array:set(34, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}))),
                    erlang:put({local, ?MODULE, 'N67935', result}, true);
                    false -&gt; ok
                end,
                case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) - 1);
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) + 1),
                Loop();
            false -&gt; ok end end)(),
            case (InitialSize2 &gt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) + 1),
            Loop();
        false -&gt; ok end end)(),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N67935', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69071'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69071'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N69071', result}, {local, ?MODULE, 'N69071', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N69071', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), 'UFOGDGameLayerList'}),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), 'BulletGDGameLayerList'}),
        GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, Index3),
        erlang:put({local, ?MODULE, 'N69071', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N69071', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N69071', index})),
            case (fun(Target_N69473) -&gt; (erlang:get({Target_N69473, '$class'})):isCollision(Target_N69473, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                true -&gt;
                case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                    true -&gt;
                    (fun(Target_N69548) -&gt; (erlang:get({Target_N69548, '$class'})):putF(Target_N69548, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                    throw({'$return', erlang:get({local, ?MODULE, 'N69071', result})});
                    false -&gt; ok
                end,
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}, array:set(15, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}, array:set(34, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), tempGameLayerArray}))),
                erlang:put({local, ?MODULE, 'N69071', result}, true);
                false -&gt; ok
            end,
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N69071', index}, erlang:get({local, ?MODULE, 'N69071', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N69071', index}, erlang:get({local, ?MODULE, 'N69071', index}) + 1),
            Loop();
        false -&gt; ok end end)(),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N69071', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69071'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, GameLayerArray),
        try
        erlang:put({local, ?MODULE, 'N70182', result}, false),
        try
            BulletGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), 'BulletGDGameLayerList'}),
            case ((erlang:get({BulletGDGameLayerList, '$class'})):size(BulletGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            BulletGDGameLayer25 = (erlang:get({BulletGDGameLayerList, '$class'})):get(BulletGDGameLayerList, 0),
            Bullet25 = erlang:get({BulletGDGameLayer25, gdObject}),
            UFOGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), 'UFOGDGameLayerList'}),
            case ((erlang:get({UFOGDGameLayerList, '$class'})):size(UFOGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            UFOGDGameLayer = (erlang:get({UFOGDGameLayerList, '$class'})):get(UFOGDGameLayerList, 0),
            UFO = erlang:get({UFOGDGameLayer, gdObject}),
            case (fun(Target_N70732) -&gt; (erlang:get({Target_N70732, '$class'})):isCollision(Target_N70732, BulletGDGameLayer25, UFOGDGameLayer) end)((erlang:get({BulletGDGameLayer25, '$class'})):getCollidableInferface(BulletGDGameLayer25)) of
                true -&gt;
                case (erlang:get({BulletGDGameLayer25, '$class'})):isDestroyed(BulletGDGameLayer25) of
                    true -&gt;
                    (fun(Target_N70807) -&gt; (erlang:get({Target_N70807, '$class'})):putF(Target_N70807, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'}), " GD Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                    throw({'$return', erlang:get({local, ?MODULE, 'N70182', result})});
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, array:set(15, UFOGDGameLayer, erlang:get({local, ?MODULE, 'N70182', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})),
                erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, array:set(34, BulletGDGameLayer25, erlang:get({local, ?MODULE, 'N70182', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})),
                erlang:put({local, ?MODULE, 'N70182', result}, true);
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N70996) -&gt; (erlang:get({Target_N70996, '$class'})):put(Target_N70996, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_47'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({local, ?MODULE, 'N70182', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue
        after
            case erlang:get({'$out_array_taking', 'processGD', 1, 1}) of true -&gt; ok; _ -&gt; allbinary_java:publish_array_update(GameLayerArray, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})) end,
            ok end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_48
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_48').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_48', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_48', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_48', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_48', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_48', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_48'}, 'GroupLayerManagerListener':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_48'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_48'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_48'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_48'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[48])"/><xsl:text> - </xsl:text><xsl:value-of select="$id47"/><xsl:text> type=NbObjet parameters=Enemy,=,0,").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        Result = (erlang:get({This, '$class'})):processC(This),
        'GDNode':processStatsE(This),
        Result.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68220 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68209', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68232 -&gt; erlang:put({local, ?MODULE, 'N68209', gameLayerArray}, OutArray_N68232), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68232) end, OutArrayCall_N68220 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68285) -&gt; (erlang:get({Target_N68285, '$class'})):put(Target_N68285, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_48'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processC(This) -&gt;
        try
        Size = (fun(Target_N68500) -&gt; (erlang:get({Target_N68500, '$class'})):getGroupSize(Target_N68500, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_48'}), 'EnemyGroupInterface'})) end)(erlang:get({This, 'groupLayerManagerListener_pGD0SpecialAnimationConditionGDNodes_Anon_init_48'})),
        case (Size =:= 0) of
            true -&gt;
            throw({'$return', true});
            false -&gt;
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_49
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_49').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_49', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_49', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[49])"/><xsl:text> - </xsl:text><xsl:value-of select="$id48"/><xsl:text> type=BuiltinCommonInstructions::Or parameters=").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67872', result}, false),
        case (fun(Target_N67929) -&gt; (erlang:get({Target_N67929, '$class'})):process(Target_N67929) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N67872', result}, true);
            false -&gt; ok
        end,
        case erlang:get({local, ?MODULE, 'N67872', result}) of
            true -&gt;
            (erlang:get({This, '$class'})):processSub(This),
            throw({'$return', erlang:get({local, ?MODULE, 'N67872', result})});
            false -&gt; ok
        end,
        case (fun(Target_N68061) -&gt; (erlang:get({Target_N68061, '$class'})):process(Target_N68061) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N67872', result}, true);
            false -&gt; ok
        end,
        case erlang:get({local, ?MODULE, 'N67872', result}) of
            true -&gt;
            (erlang:get({This, '$class'})):processSub(This),
            throw({'$return', erlang:get({local, ?MODULE, 'N67872', result})});
            false -&gt; ok
        end,
        erlang:get({local, ?MODULE, 'N67872', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        try
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N68282) -&gt; (erlang:get({Target_N68282, '$class'})):processMotion(Target_N68282, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))) of
            true -&gt;
            (erlang:get({This, '$class'})):processMotionSub(This, MotionGestureEvent, LastMotionGestureInput),
            throw({'$return', true});
            false -&gt; ok
        end,
        case (fun(Target_N68408) -&gt; (erlang:get({Target_N68408, '$class'})):processMotion(Target_N68408, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))) of
            true -&gt;
            (erlang:get({This, '$class'})):processMotionSub(This, MotionGestureEvent, LastMotionGestureInput),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68640 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68652 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68652), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68652) end, OutArrayCall_N68640 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68666 = (fun(Target_N68666) -&gt; (erlang:get({Target_N68666, '$class'})):processGD(Target_N68666, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68717 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68717), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68717) end, OutArrayCall_N68666 end of
            true -&gt;
            (erlang:get({This, '$class'})):processArraySub(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})),
            throw({'$return', true});
            false -&gt; ok
        end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68776 = (fun(Target_N68776) -&gt; (erlang:get({Target_N68776, '$class'})):processGD(Target_N68776, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68827 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68827), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68827) end, OutArrayCall_N68776 end of
            true -&gt;
            (erlang:get({This, '$class'})):processArraySub(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processSub(This) -&gt;
        (fun(Target_N68973) -&gt; (erlang:get({Target_N68973, '$class'})):process(Target_N68973) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))).

% throws Exception
processMotionSub(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        (fun(Target_N69077) -&gt; (erlang:get({Target_N69077, '$class'})):processMotion(Target_N69077, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))).

% throws Exception
processArraySub(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N69240', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69251 = (fun(Target_N69251) -&gt; (erlang:get({Target_N69251, '$class'})):processGD(Target_N69251, erlang:get({local, ?MODULE, 'N69240', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69302 -&gt; erlang:put({local, ?MODULE, 'N69240', gameLayerArray}, OutArray_N69302), erlang:put({'$out_array', 'processArraySub', 1, 1}, OutArray_N69302) end, OutArrayCall_N69251 end;
processArraySub(This, Argument1) -&gt;
    'GDNode':processArraySub(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_5
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_5').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_5', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_5', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_5', undefined),
    allbinary_java:init_field(This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_5', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_5', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_5', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_5'}, 'GameTickTimeDelayHelperFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_5'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_5'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationConditionGDNodes_Anon_init_5'}, 'GDExtensionGDNodes':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_5'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_5'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[5])"/><xsl:text> - </xsl:text><xsl:value-of select="$id4"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67992', result}, false),
        case (erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_5'}), controlsTimeoutTime}) &lt; (erlang:get({erlang:get({This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_5'}), startTime}) - 3000)) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N67992', result}, true);
            false -&gt;
            ok
        end,
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N67992', result}).

% throws Exception
processIndex(This, Index) when is_integer(Index) -&gt;
        'GDNode':processIndexStats(This, Index),
        (erlang:get({This, '$class'})):process(This);
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68462', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68473 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68462', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68485 -&gt; erlang:put({local, ?MODULE, 'N68462', gameLayerArray}, OutArray_N68485), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68485) end, OutArrayCall_N68473 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68538) -&gt; (erlang:get({Target_N68538, '$class'})):put(Target_N68538, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_5'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_50
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Ship
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Enemy

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_50').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_50', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_50', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[50])"/><xsl:text> - </xsl:text><xsl:value-of select="$id49"/><xsl:text> type=CollisionNP parameters=Ship,Enemy,,,").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67935'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67935', result}, {local, ?MODULE, 'N67935', index2}, {local, ?MODULE, 'N67935', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67935', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), 'ShipGDGameLayerList'}),
        EnemySize3 = (fun(Target_N68060) -&gt; (erlang:get({Target_N68060, '$class'})):size(Target_N68060) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), 'EnemyGDGameLayerListOfList'})),
        lists:foreach(fun(EnemyIndex3) -&gt;
            GdGameLayerList = ((fun(Target_N68135) -&gt; (erlang:get({Target_N68135, '$class'})):get(Target_N68135, EnemyIndex3) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), 'EnemyGDGameLayerListOfList'}))),
            erlang:put({local, ?MODULE, 'N67935', index2}, 0),
            (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index2}) &lt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of true -&gt;
                InitialSize2 = (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2),
                GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, erlang:get({local, ?MODULE, 'N67935', index2})),
                erlang:put({local, ?MODULE, 'N67935', index}, 0),
                (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
                    InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                    GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67935', index})),
                    case (fun(Target_N68522) -&gt; (erlang:get({Target_N68522, '$class'})):isCollision(Target_N68522, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                        true -&gt;
                        case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                            true -&gt;
                            (fun(Target_N68597) -&gt; (erlang:get({Target_N68597, '$class'})):putF(Target_N68597, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                            throw({'$return', erlang:get({local, ?MODULE, 'N67935', result})});
                            false -&gt; ok
                        end,
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}, array:set(7, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}))),
                        erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}, array:set(25, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}))),
                        erlang:put({local, ?MODULE, 'N67935', result}, true);
                        false -&gt; ok
                    end,
                    case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                        true -&gt;
                        erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) - 1);
                        false -&gt; ok
                    end,
                    erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) + 1),
                    Loop();
                false -&gt; ok end end)(),
                case (InitialSize2 &gt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) - 1);
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) + 1),
                Loop();
            false -&gt; ok end end)()
        end, allbinary_java:seq(0, EnemySize3 - 1)),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N67935', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69241'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69241'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N69241', result}, {local, ?MODULE, 'N69241', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N69241', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), 'ShipGDGameLayerList'}),
        EnemySize3 = (fun(Target_N69366) -&gt; (erlang:get({Target_N69366, '$class'})):size(Target_N69366) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), 'EnemyGDGameLayerListOfList'})),
        lists:foreach(fun(EnemyIndex3) -&gt;
            GdGameLayerList = ((fun(Target_N69441) -&gt; (erlang:get({Target_N69441, '$class'})):get(Target_N69441, EnemyIndex3) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), 'EnemyGDGameLayerListOfList'}))),
            GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, Index3),
            erlang:put({local, ?MODULE, 'N69241', index}, 0),
            (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N69241', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
                InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N69241', index})),
                case (fun(Target_N69747) -&gt; (erlang:get({Target_N69747, '$class'})):isCollision(Target_N69747, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                    true -&gt;
                    case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                        true -&gt;
                        (fun(Target_N69822) -&gt; (erlang:get({Target_N69822, '$class'})):putF(Target_N69822, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N69241', result})});
                        false -&gt; ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}, array:set(7, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}, array:set(25, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), tempGameLayerArray}))),
                    erlang:put({local, ?MODULE, 'N69241', result}, true);
                    false -&gt; ok
                end,
                case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N69241', index}, erlang:get({local, ?MODULE, 'N69241', index}) - 1);
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N69241', index}, erlang:get({local, ?MODULE, 'N69241', index}) + 1),
                Loop();
            false -&gt; ok end end)()
        end, allbinary_java:seq(0, EnemySize3 - 1)),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N69241', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69241'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70522'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70522'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N70522', result}, {local, ?MODULE, 'N70522', gameLayerArray}]] end,
        try
        erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, GameLayerArray),
        try
        erlang:put({local, ?MODULE, 'N70522', result}, false),
        try
            ShipGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), 'ShipGDGameLayerList'}),
            case ((erlang:get({ShipGDGameLayerList, '$class'})):size(ShipGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            ShipGDGameLayer = (erlang:get({ShipGDGameLayerList, '$class'})):get(ShipGDGameLayerList, 0),
            Ship = erlang:get({ShipGDGameLayer, gdObject}),
            SizeG25 = (fun(Target_N70835) -&gt; (erlang:get({Target_N70835, '$class'})):size(Target_N70835) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), 'EnemyGDGameLayerListOfList'})),
            lists:foreach(fun(IndexG25) -&gt;
                EnemyGDGameLayerList25 = (fun(Target_N70907) -&gt; (erlang:get({Target_N70907, '$class'})):get(Target_N70907, IndexG25) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), 'EnemyGDGameLayerListOfList'})),
                case ((erlang:get({EnemyGDGameLayerList25, '$class'})):size(EnemyGDGameLayerList25) =:= 0) of
                    true -&gt;
                    throw({'$return', false});
                    false -&gt; ok
                end,
                EnemyGDGameLayer25 = (erlang:get({EnemyGDGameLayerList25, '$class'})):get(EnemyGDGameLayerList25, 0),
                Enemy25 = erlang:get({EnemyGDGameLayer25, gdObject}),
                case (fun(Target_N71168) -&gt; (erlang:get({Target_N71168, '$class'})):isCollision(Target_N71168, EnemyGDGameLayer25, ShipGDGameLayer) end)((erlang:get({EnemyGDGameLayer25, '$class'})):getCollidableInferface(EnemyGDGameLayer25)) of
                    true -&gt;
                    case (erlang:get({EnemyGDGameLayer25, '$class'})):isDestroyed(EnemyGDGameLayer25) of
                        true -&gt;
                        (fun(Target_N71243) -&gt; (erlang:get({Target_N71243, '$class'})):putF(Target_N71243, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'}), " GD Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N70522', result})});
                        false -&gt; ok
                    end,
                    erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, array:set(7, ShipGDGameLayer, erlang:get({local, ?MODULE, 'N70522', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})),
                    erlang:put({local, ?MODULE, 'N70522', gameLayerArray}, array:set(25, EnemyGDGameLayer25, erlang:get({local, ?MODULE, 'N70522', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})),
                    erlang:put({local, ?MODULE, 'N70522', result}, true);
                    false -&gt; ok
                end
            end, allbinary_java:seq(0, SizeG25 - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N71498) -&gt; (erlang:get({Target_N71498, '$class'})):put(Target_N71498, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_50'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({local, ?MODULE, 'N70522', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue
        after
            case erlang:get({'$out_array_taking', 'processGD', 1, 1}) of true -&gt; ok; _ -&gt; allbinary_java:publish_array_update(GameLayerArray, erlang:get({local, ?MODULE, 'N70522', gameLayerArray})) end,
            ok end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70522'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_51
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Ship
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Bomb

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_51').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_51', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_51', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[51])"/><xsl:text> - </xsl:text><xsl:value-of select="$id50"/><xsl:text> type=CollisionNP parameters=Ship,Bomb,,,").

% throws Exception
process(This) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67935'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67935', result}, {local, ?MODULE, 'N67935', index2}, {local, ?MODULE, 'N67935', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67935', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), 'ShipGDGameLayerList'}),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), 'BombGDGameLayerList'}),
        erlang:put({local, ?MODULE, 'N67935', index2}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index2}) &lt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of true -&gt;
            InitialSize2 = (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2),
            GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, erlang:get({local, ?MODULE, 'N67935', index2})),
            erlang:put({local, ?MODULE, 'N67935', index}, 0),
            (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N67935', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
                InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
                GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67935', index})),
                case (fun(Target_N68418) -&gt; (erlang:get({Target_N68418, '$class'})):isCollision(Target_N68418, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                    true -&gt;
                    case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                        true -&gt;
                        (fun(Target_N68493) -&gt; (erlang:get({Target_N68493, '$class'})):putF(Target_N68493, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', erlang:get({local, ?MODULE, 'N67935', result})});
                        false -&gt; ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}, array:set(7, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}))),
                    erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}, array:set(41, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}))),
                    erlang:put({local, ?MODULE, 'N67935', result}, true);
                    false -&gt; ok
                end,
                case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) - 1);
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N67935', index}, erlang:get({local, ?MODULE, 'N67935', index}) + 1),
                Loop();
            false -&gt; ok end end)(),
            case (InitialSize2 &gt; (erlang:get({GdGameLayerList2, '$class'})):size(GdGameLayerList2)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N67935', index2}, erlang:get({local, ?MODULE, 'N67935', index2}) + 1),
            Loop();
        false -&gt; ok end end)(),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N67935', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67935'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69071'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69071'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N69071', result}, {local, ?MODULE, 'N69071', index}]] end,
        try
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N69071', result}, false),
        GdGameLayerList2 = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), 'ShipGDGameLayerList'}),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), 'BombGDGameLayerList'}),
        GameLayer2 = (erlang:get({GdGameLayerList2, '$class'})):get(GdGameLayerList2, Index3),
        erlang:put({local, ?MODULE, 'N69071', index}, 0),
        (fun Loop() -&gt; case (erlang:get({local, ?MODULE, 'N69071', index}) &lt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true -&gt;
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            GameLayer = (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N69071', index})),
            case (fun(Target_N69473) -&gt; (erlang:get({Target_N69473, '$class'})):isCollision(Target_N69473, GameLayer2, GameLayer) end)((erlang:get({GameLayer2, '$class'})):getCollidableInferface(GameLayer2)) of
                true -&gt;
                case (erlang:get({GameLayer2, '$class'})):isDestroyed(GameLayer2) of
                    true -&gt;
                    (fun(Target_N69548) -&gt; (erlang:get({Target_N69548, '$class'})):putF(Target_N69548, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), " Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                    throw({'$return', erlang:get({local, ?MODULE, 'N69071', result})});
                    false -&gt; ok
                end,
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}, array:set(0, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}, array:set(1, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}, array:set(7, GameLayer2, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}))),
                erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}, array:set(41, GameLayer, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), tempGameLayerArray}))),
                erlang:put({local, ?MODULE, 'N69071', result}, true);
                false -&gt; ok
            end,
            case (InitialSize &gt; (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true -&gt;
                erlang:put({local, ?MODULE, 'N69071', index}, erlang:get({local, ?MODULE, 'N69071', index}) - 1);
                false -&gt; ok
            end,
            erlang:put({local, ?MODULE, 'N69071', index}, erlang:get({local, ?MODULE, 'N69071', index}) + 1),
            Loop();
        false -&gt; ok end end)(),
        'GDNode':processStatsE(This),
        erlang:get({local, ?MODULE, 'N69071', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69071'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processIndex(This, Argument1) -&gt;
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, GameLayerArray),
        try
        erlang:put({local, ?MODULE, 'N70182', result}, false),
        try
            ShipGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), 'ShipGDGameLayerList'}),
            case ((erlang:get({ShipGDGameLayerList, '$class'})):size(ShipGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            ShipGDGameLayer = (erlang:get({ShipGDGameLayerList, '$class'})):get(ShipGDGameLayerList, 0),
            Ship = erlang:get({ShipGDGameLayer, gdObject}),
            BombGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), 'BombGDGameLayerList'}),
            case ((erlang:get({BombGDGameLayerList, '$class'})):size(BombGDGameLayerList) =:= 0) of
                true -&gt;
                throw({'$return', false});
                false -&gt; ok
            end,
            BombGDGameLayer25 = (erlang:get({BombGDGameLayerList, '$class'})):get(BombGDGameLayerList, 0),
            Bomb25 = erlang:get({BombGDGameLayer25, gdObject}),
            case (fun(Target_N70732) -&gt; (erlang:get({Target_N70732, '$class'})):isCollision(Target_N70732, BombGDGameLayer25, ShipGDGameLayer) end)((erlang:get({BombGDGameLayer25, '$class'})):getCollidableInferface(BombGDGameLayer25)) of
                true -&gt;
                case (erlang:get({BombGDGameLayer25, '$class'})):isDestroyed(BombGDGameLayer25) of
                    true -&gt;
                    (fun(Target_N70807) -&gt; (erlang:get({Target_N70807, '$class'})):putF(Target_N70807, allbinary_java:string_concat([erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'}), " GD Collision not allowed is already destroyed"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                    throw({'$return', erlang:get({local, ?MODULE, 'N70182', result})});
                    false -&gt; ok
                end,
                erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, array:set(7, ShipGDGameLayer, erlang:get({local, ?MODULE, 'N70182', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})),
                erlang:put({local, ?MODULE, 'N70182', gameLayerArray}, array:set(41, BombGDGameLayer25, erlang:get({local, ?MODULE, 'N70182', gameLayerArray}))), erlang:put({'$out_array', 'processGD', 1, 1}, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})),
                erlang:put({local, ?MODULE, 'N70182', result}, true);
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N70996) -&gt; (erlang:get({Target_N70996, '$class'})):put(Target_N70996, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_51'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({local, ?MODULE, 'N70182', result})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue
        after
            case erlang:get({'$out_array_taking', 'processGD', 1, 1}) of true -&gt; ok; _ -&gt; allbinary_java:publish_array_update(GameLayerArray, erlang:get({local, ?MODULE, 'N70182', gameLayerArray})) end,
            ok end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_6
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGDResources

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_6').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_6', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_6', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_6', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_6', undefined),
    allbinary_java:init_field(This, 'resources_pGD0SpecialAnimationConditionGDNodes_Anon_init_6', undefined),
    allbinary_java:init_field(This, 'EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_6', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_6', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}, 'GameTickTimeDelayHelperFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'resources_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}, 'GD0SpecialAnimationGDResources':getInstance()),
        erlang:put({This, 'EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id72"/><xsl:text> position=7 type=BuiltinCommonInstructions::Standard disable="),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[6])"/><xsl:text> - </xsl:text><xsl:value-of select="$id5"/><xsl:text> type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        erlang:put({erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}), 'InvaderTimerTimeDelayHelper'}), delay}, trunc((allbinary_java:divide((1000 * (fun(Target_N68138) -&gt; (erlang:get({Target_N68138, '$class'})):'Variable'(Target_N68138, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}), delayNominator})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}))), (fun(Target_N68180) -&gt; (erlang:get({Target_N68180, '$class'})):'GlobalVariable'(Target_N68180, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}), defaultDenominator})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'})))))),
        case (fun(Target_N68233) -&gt; (erlang:get({Target_N68233, '$class'})):isTime(Target_N68233, erlang:get({erlang:get({This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}), startTime})) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'}), 'InvaderTimerTimeDelayHelper'})) of
            true -&gt;
            throw({'$return', true});
            false -&gt;
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68507', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68518 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68507', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68530 -&gt; erlang:put({local, ?MODULE, 'N68507', gameLayerArray}, OutArray_N68530), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68530) end, OutArrayCall_N68518 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68583) -&gt; (erlang:get({Target_N68583, '$class'})):put(Target_N68583, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_6'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_7
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_7').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_7', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_7', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[7])"/><xsl:text> - </xsl:text><xsl:value-of select="$id6"/><xsl:text> type=BuiltinCommonInstructions::And parameters=").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67872', result}, true),
        case (not (fun(Target_N67929) -&gt; (erlang:get({Target_N67929, '$class'})):process(Target_N67929) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N67872', result}, false);
            false -&gt; ok
        end,
        case (not (fun(Target_N68020) -&gt; (erlang:get({Target_N68020, '$class'})):process(Target_N68020) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N67872', result}, false);
            false -&gt; ok
        end,
        case erlang:get({local, ?MODULE, 'N67872', result}) of
            true -&gt;
            (erlang:get({This, '$class'})):processSub(This);
            false -&gt; ok
        end,
        erlang:get({local, ?MODULE, 'N67872', result}).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        erlang:put({local, ?MODULE, 'N68193', result}, true),
        case (not (fun(Target_N68261) -&gt; (erlang:get({Target_N68261, '$class'})):processMotion(Target_N68261, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68193', result}, false);
            false -&gt; ok
        end,
        case (not (fun(Target_N68371) -&gt; (erlang:get({Target_N68371, '$class'})):processMotion(Target_N68371, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray})))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68193', result}, false);
            false -&gt; ok
        end,
        case erlang:get({local, ?MODULE, 'N68193', result}) of
            true -&gt;
            (erlang:get({This, '$class'})):processMotionSub(This, MotionGestureEvent, LastMotionGestureInput);
            false -&gt; ok
        end,
        erlang:get({local, ?MODULE, 'N68193', result}).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68640 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68652 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68652), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68652) end, OutArrayCall_N68640 end,
        erlang:put({local, ?MODULE, 'N68629', result}, true),
        case (not begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68697 = (fun(Target_N68697) -&gt; (erlang:get({Target_N68697, '$class'})):processGD(Target_N68697, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68748 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68748), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68748) end, OutArrayCall_N68697 end) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68629', result}, false);
            false -&gt; ok
        end,
        case (not begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68799 = (fun(Target_N68799) -&gt; (erlang:get({Target_N68799, '$class'})):processGD(Target_N68799, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N68850 -&gt; erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68850), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68850) end, OutArrayCall_N68799 end) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68629', result}, false);
            false -&gt; ok
        end,
        case erlang:get({local, ?MODULE, 'N68629', result}) of
            true -&gt;
            (erlang:get({This, '$class'})):processArraySub(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray}));
            false -&gt; ok
        end,
        erlang:get({local, ?MODULE, 'N68629', result});
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

% throws Exception
processSub(This) -&gt;
        (fun(Target_N69033) -&gt; (erlang:get({Target_N69033, '$class'})):processCreate(Target_N69033) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray}))),
        (fun(Target_N69091) -&gt; (erlang:get({Target_N69091, '$class'})):process(Target_N69091) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray}))),
        (fun(Target_N69149) -&gt; (erlang:get({Target_N69149, '$class'})):processEnd(Target_N69149) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray}))).

% throws Exception
processMotionSub(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        (fun(Target_N69253) -&gt; (erlang:get({Target_N69253, '$class'})):processCreate(Target_N69253) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray}))),
        (fun(Target_N69311) -&gt; (erlang:get({Target_N69311, '$class'})):processMotion(Target_N69311, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray}))),
        (fun(Target_N69388) -&gt; (erlang:get({Target_N69388, '$class'})):processEnd(Target_N69388) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray}))).

% throws Exception
processArraySub(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N69532', gameLayerArray}, GameLayerArray),
        (fun(Target_N69543) -&gt; (erlang:get({Target_N69543, '$class'})):processGD(Target_N69543, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray}))),
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69623 = (fun(Target_N69623) -&gt; (erlang:get({Target_N69623, '$class'})):processGD(Target_N69623, erlang:get({local, ?MODULE, 'N69532', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -&gt; ok; OutArray_N69674 -&gt; erlang:put({local, ?MODULE, 'N69532', gameLayerArray}, OutArray_N69674), erlang:put({'$out_array', 'processArraySub', 1, 1}, OutArray_N69674) end, OutArrayCall_N69623 end,
        (fun(Target_N69692) -&gt; (erlang:get({Target_N69692, '$class'})):processEnd(Target_N69692) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_7'}), nodeArray})));
processArraySub(This, Argument1) -&gt;
    'GDNode':processArraySub(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_8
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Invader1
% import org.allbinary.game.canvas.GD0GDObjectsFactory

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_8').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_8', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_8', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_8', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_8', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_8'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_8'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_8'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_8'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[8])"/><xsl:text> - </xsl:text><xsl:value-of select="$id7"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_8'}), bombCount}) &lt; (fun(Target_N67962) -&gt; (erlang:get({Target_N67962, '$class'})):'Variable'(Target_N67962, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_8'}), 'BOMB_MAX'})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_8'}))) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68263 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68275 -&gt; erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, OutArray_N68275), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68275) end, OutArrayCall_N68263 end,
        try
            Invader1GDGameLayer = array:get(4, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})),
            Invader1 = erlang:get({Invader1GDGameLayer, gdObject}),
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_8'}), bombCount}) &lt; (fun(Target_N68452) -&gt; (erlang:get({Target_N68452, '$class'})):'Variable'(Target_N68452, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_8'}), 'BOMB_MAX'})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_8'}))) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68533) -&gt; (erlang:get({Target_N68533, '$class'})):put(Target_N68533, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_8'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD0SpecialAnimationConditionGDNodes_Anon_init_9
%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Invader1
% import org.allbinary.game.canvas.GD0GDObjectsFactory

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_9').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_9', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_9', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_9', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_9', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_9'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_9'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_9'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_9'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[9])"/><xsl:text> - </xsl:text><xsl:value-of select="$id8"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_9'}), randomValue}) &lt; (fun(Target_N67962) -&gt; (erlang:get({Target_N67962, '$class'})):'Variable'(Target_N67962, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_9'}), bombFrequency})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_9'}))) of
            true -&gt;
            'GDNode':processStatsE(This),
            throw({'$return', true});
            false -&gt; ok
        end,
        'GDNode':processStatsE(This),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68263 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68275 -&gt; erlang:put({local, ?MODULE, 'N68252', gameLayerArray}, OutArray_N68275), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68275) end, OutArrayCall_N68263 end,
        try
            Invader1GDGameLayer = array:get(4, erlang:get({local, ?MODULE, 'N68252', gameLayerArray})),
            Invader1 = erlang:get({Invader1GDGameLayer, gdObject}),
            case (erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_9'}), randomValue}) &lt; (fun(Target_N68452) -&gt; (erlang:get({Target_N68452, '$class'})):'Variable'(Target_N68452, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_9'}), bombFrequency})) end)(erlang:get({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_9'}))) of
                true -&gt;
                throw({'$return', true});
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68533) -&gt; (erlang:get({Target_N68533, '$class'})):put(Target_N68533, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>_pGD0SpecialAnimationConditionGDNodes_Anon_init_9'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD1GDObjectsFactory
% import org.allbinary.game.canvas.GD1SpecialAnimationGDResources
% import org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes.GD1SpecialAnimationConditionGDNodes_Anon_init_1
% import org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes.GD1SpecialAnimationConditionGDNodes_Anon_init_2
% import org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes.GD1SpecialAnimationConditionGDNodes_Anon_init_3

-module('GD1SpecialAnimationConditionGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'nullUtil_pGD1SpecialAnimationConditionGDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD1SpecialAnimationConditionGDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGD1SpecialAnimationConditionGDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'EMPTY_STRING_pGD1SpecialAnimationConditionGDNodes'}, erlang:get({erlang:get({This, 'stringUtil_pGD1SpecialAnimationConditionGDNodes'}), 'EMPTY_STRING'})),
    erlang:put({This, 'touchScreenFactory_pGD1SpecialAnimationConditionGDNodes'}, 'TouchScreenFactory':getInstance()),
    erlang:put({This, 'touchMotionGestureFactory_pGD1SpecialAnimationConditionGDNodes'}, 'TouchMotionGestureFactory':getInstance()),
    erlang:put({This, 'rectangleCollisionUtil_pGD1SpecialAnimationConditionGDNodes'}, 'RectangleCollisionUtil':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD1SpecialAnimationConditionGDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'groupLayerManagerListener_pGD1SpecialAnimationConditionGDNodes'}, 'GroupLayerManagerListener':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD1SpecialAnimationConditionGDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdNodes_pGD1SpecialAnimationConditionGDNodes'}, (fun(Target_N68440) -&gt; (erlang:get({Target_N68440, '$class'})):getOrCreateInstance(Target_N68440, 1) end)('GDNodeUtil':getInstance())),
    erlang:put({This, 'objectStrings_pGD1SpecialAnimationConditionGDNodes'}, 'GDObjectStrings':getInstance()),
    erlang:put({This, 'gdNodeStatsFactory_pGD1SpecialAnimationConditionGDNodes'}, 'GDNodeStatsFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD1SpecialAnimationConditionGDNodes'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD1SpecialAnimationConditionGDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD1SpecialAnimationConditionGDNodes'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD1SpecialAnimationConditionGDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD1SpecialAnimationConditionGDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD1SpecialAnimationConditionGDNodes'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD1SpecialAnimationConditionGDNodes'}, 'GD1GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD1SpecialAnimationConditionGDNodes'}, 'GD1SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD1SpecialAnimationConditionGDNodes'}, 'GD1SpecialAnimationGDResources':getInstance()),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD1SpecialAnimationConditionGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD1SpecialAnimationConditionGDNodes', instance), 'GD1SpecialAnimationConditionGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD1SpecialAnimationConditionGDNodes', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        try
            (fun(Target_N69129) -&gt; (erlang:get({Target_N69129, '$class'})):putF(Target_N69129, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            Scale = erlang:get({'GD1LayoutUtil':getInstance(), scale}),
            ScaleLayout = 1,
            ScaleTouchButtons = (fun(Target_N69307) -&gt; (erlang:get({Target_N69307, '$class'})):getGameScale(Target_N69307, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
            NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = 'GD1SpecialAnimationConditionGDNodes_Anon_init_1':new(</xsl:text><xsl:value-of select="$id0"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = 'GD1SpecialAnimationConditionGDNodes_Anon_init_2':new(</xsl:text><xsl:value-of select="$id1"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), nodeArray}))),
            NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = 'GD1SpecialAnimationConditionGDNodes_Anon_init_3':new(</xsl:text><xsl:value-of select="$id2"/><xsl:text>),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes'}), nodeArray}))),
            (fun(Target_N69961) -&gt; (erlang:get({Target_N69961, '$class'})):putF(Target_N69961, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N70044) -&gt; (erlang:get({Target_N70044, '$class'})):put(Target_N70044, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.


% GD_MODULE GD1SpecialAnimationConditionGDNodes_Anon_init_1
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes

-module('GD1SpecialAnimationConditionGDNodes_Anon_init_1').
-allbinary_package('org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gameGlobalsFactory_pGD1SpecialAnimationConditionGDNodes_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>_pGD1SpecialAnimationConditionGDNodes_Anon_init_1', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gameGlobalsFactory_pGD1SpecialAnimationConditionGDNodes_Anon_init_1'}, 'GameGlobalsFactory':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>_pGD1SpecialAnimationConditionGDNodes_Anon_init_1'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,").

% throws Exception
process(This) -&gt;
        try
        'GDNode':processStats(This),
        case erlang:get({erlang:get({This, 'gameGlobalsFactory_pGD1SpecialAnimationConditionGDNodes_Anon_init_1'}), newCanvas}) of
            true -&gt;
            (fun(Target_N67767) -&gt; (erlang:get({Target_N67767, '$class'})):putF(Target_N67767, erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>_pGD1SpecialAnimationConditionGDNodes_Anon_init_1'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68028', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68039 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68028', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68051 -&gt; erlang:put({local, ?MODULE, 'N68028', gameLayerArray}, OutArray_N68051), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68051) end, OutArrayCall_N68039 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68104) -&gt; (erlang:get({Target_N68104, '$class'})):put(Target_N68104, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>_pGD1SpecialAnimationConditionGDNodes_Anon_init_1'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD1SpecialAnimationConditionGDNodes_Anon_init_2
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals

-module('GD1SpecialAnimationConditionGDNodes_Anon_init_2').
-allbinary_package('org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'touchMotionGestureFactory_pGD1SpecialAnimationConditionGDNodes_Anon_init_2', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD1SpecialAnimationConditionGDNodes_Anon_init_2', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_2', undefined),
    allbinary_java:init_field(This, 'globals_pGD1SpecialAnimationConditionGDNodes_Anon_init_2', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>_pGD1SpecialAnimationConditionGDNodes_Anon_init_2', undefined),
    allbinary_java:init_field(This, 'released_pGD1SpecialAnimationConditionGDNodes_Anon_init_2', false),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'touchMotionGestureFactory_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}, 'TouchMotionGestureFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}, 'GD1SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=SourisBouton parameters=,Left,"),
        erlang:put({This, 'released_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}, true).

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67973) -&gt; (erlang:get({Target_N67973, '$class'})):process(Target_N67973) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}), nodeArray}))),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        try
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case ((erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}), 'RELEASED'})) of
            true -&gt;
            erlang:put({This, 'released_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}, true),
            throw({'$return', false});
            false -&gt; ok
        end,
        case ((erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent) =:= erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}), 'PRESSED'})) of
            true -&gt;
            erlang:put({This, 'released_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}, false);
            false -&gt; ok
        end,
        case erlang:get({This, 'released_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}) of
            true -&gt;
            throw({'$return', false});
            false -&gt; ok
        end,
        (fun(Target_N68341) -&gt; (erlang:get({Target_N68341, '$class'})):processMotion(Target_N68341, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}), nodeArray}))),
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
processReleased(This) -&gt;
        (erlang:get({This, '$class'})):processReleasedStats(This),
        (fun(Target_N68528) -&gt; (erlang:get({Target_N68528, '$class'})):processReleased(Target_N68528) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        try
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68669) -&gt; (erlang:get({Target_N68669, '$class'})):put(Target_N68669, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>_pGD1SpecialAnimationConditionGDNodes_Anon_init_2'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD1SpecialAnimationConditionGDNodes_Anon_init_3
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes.GD1SpecialAnimationConditionGDNodes_Anon_init_3.GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1

-module('GD1SpecialAnimationConditionGDNodes_Anon_init_3').
-allbinary_package('org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD1SpecialAnimationConditionGDNodes_Anon_init_3', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3', undefined),
    allbinary_java:init_field(This, 'globals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>_pGD1SpecialAnimationConditionGDNodes_Anon_init_3', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD1SpecialAnimationConditionGDNodes_Anon_init_3'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3'}, 'GD1SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>_pGD1SpecialAnimationConditionGDNodes_Anon_init_3'}, "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=AnyKeyPressed parameters=,").

% throws Exception
process(This) -&gt;
        'GDNode':processStats(This),
        (fun(Target_N67923) -&gt; (erlang:get({Target_N67923, '$class'})):putF(Target_N67923, erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>_pGD1SpecialAnimationConditionGDNodes_Anon_init_3'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        erlang:put({erlang:get({This, 'globals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3'}), anyKeyProcessorArray}, array:set(0, 'GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1':new(), erlang:get({erlang:get({This, 'globals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3'}), anyKeyProcessorArray}))),
        erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), 'GDNode':new(</xsl:text><xsl:value-of select="$id2"/><xsl:text>), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3'}), nodeArray}))),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) -&gt;
        erlang:put({local, ?MODULE, 'N68299', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68310 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68299', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -&gt; ok; OutArray_N68322 -&gt; erlang:put({local, ?MODULE, 'N68299', gameLayerArray}, OutArray_N68322), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68322) end, OutArrayCall_N68310 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68375) -&gt; (erlang:get({Target_N68375, '$class'})):put(Target_N68375, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>_pGD1SpecialAnimationConditionGDNodes_Anon_init_3'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
processGD(This, Argument1) -&gt;
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) -&gt;
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) -&gt;
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) -&gt;
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


% GD_MODULE GD1SpecialAnimationConditionGDNodes_Anon_init_3/GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes.GD1SpecialAnimationConditionGDNodes_Anon_init_3
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes.GD1SpecialAnimationConditionGDNodes_Anon_init_3
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals

-module('GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1').
-allbinary_package('org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes.GD1SpecialAnimationConditionGDNodes_Anon_init_3').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDRGameInputProcessor']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDRGameInputProcessor', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1', undefined),
    allbinary_java:init_field(This, 'globals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1', undefined),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'GDRGameInputProcessor':'$init'(This),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1'}, 'GD1SpecialAnimationGlobals':getInstance()).

% throws Exception
process(This, AllbinaryLayerManager, KeyAsInteger) -&gt;
        (fun(Target_N67828) -&gt; (erlang:get({Target_N67828, '$class'})):process(Target_N67828, AllbinaryLayerManager, KeyAsInteger) end)(erlang:get({This, releasedGameInputProcessor})),
        (fun(Target_N67870) -&gt; (erlang:get({Target_N67870, '$class'})):process(Target_N67870) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1'}), 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1'}), nodeArray}))).

% throws Exception
processReleased(This, AllbinaryLayerManager, KeyAsInteger) -&gt;
        (fun(Target_N68014) -&gt; (erlang:get({Target_N68014, '$class'})):processReleased(Target_N68014) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1'}), 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1'}), nodeArray}))),
        (fun(Target_N68072) -&gt; (erlang:get({Target_N68072, '$class'})):processReleased(Target_N68072, AllbinaryLayerManager, KeyAsInteger) end)(erlang:get({This, releasedGameInputProcessor})).

</xsl:text>
</xsl:template>
</xsl:stylesheet>
