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
<xsl:text>%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.game.layout.GDUtil

-module('GD0SpecialAnimationExternalConditionGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD0SpecialAnimationExternalConditionGDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'nullUtil_pGD0SpecialAnimationExternalConditionGDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD0SpecialAnimationExternalConditionGDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'rectangleCollisionUtil_pGD0SpecialAnimationExternalConditionGDNodes'}, 'RectangleCollisionUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD0SpecialAnimationExternalConditionGDNodes'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD0SpecialAnimationExternalConditionGDNodes'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'touchScreenFactory_pGD0SpecialAnimationExternalConditionGDNodes'}, 'TouchScreenFactory':getInstance()),
    erlang:put({This, 'touchMotionGestureFactory_pGD0SpecialAnimationExternalConditionGDNodes'}, 'TouchMotionGestureFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD0SpecialAnimationExternalConditionGDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationExternalConditionGDNodes'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD0SpecialAnimationExternalConditionGDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'groupLayerManagerListener_pGD0SpecialAnimationExternalConditionGDNodes'}, 'GroupLayerManagerListener':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD0SpecialAnimationExternalConditionGDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdNodes_pGD0SpecialAnimationExternalConditionGDNodes'}, (fun(Target_N67973) -&gt; (erlang:get({Target_N67973, '$class'})):getOrCreateInstance(Target_N67973, 0) end)('GDNodeUtil':getInstance())),
    erlang:put({This, 'gdNodeStatsFactory_pGD0SpecialAnimationExternalConditionGDNodes'}, 'GDNodeStatsFactory':getInstance()),
    erlang:put({This, 'gdUtil_pGD0SpecialAnimationExternalConditionGDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD0SpecialAnimationExternalConditionGDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationExternalConditionGDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD0SpecialAnimationExternalConditionGDNodes'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD0SpecialAnimationExternalConditionGDNodes'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD0SpecialAnimationExternalConditionGDNodes'}, 'GD0SpecialAnimationImageResources':getInstance()),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD0SpecialAnimationExternalConditionGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD0SpecialAnimationExternalConditionGDNodes', instance), 'GD0SpecialAnimationExternalConditionGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD0SpecialAnimationExternalConditionGDNodes', instance)).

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
            (fun(Target_N68412) -&gt; (erlang:get({Target_N68412, '$class'})):putF(Target_N68412, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            Scale = erlang:get({'GD0LayoutUtil':getInstance(), scale}),
            ScaleLayout = 1,
            ScaleTouchButtons = 1.0,
            (fun(Target_N68609) -&gt; (erlang:get({Target_N68609, '$class'})):putF(Target_N68609, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68692) -&gt; (erlang:get({Target_N68692, '$class'})):put(Target_N68692, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.game.layout.GDUtil

-module('GD1SpecialAnimationExternalConditionGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD1SpecialAnimationExternalConditionGDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'nullUtil_pGD1SpecialAnimationExternalConditionGDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD1SpecialAnimationExternalConditionGDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'rectangleCollisionUtil_pGD1SpecialAnimationExternalConditionGDNodes'}, 'RectangleCollisionUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD1SpecialAnimationExternalConditionGDNodes'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD1SpecialAnimationExternalConditionGDNodes'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'touchScreenFactory_pGD1SpecialAnimationExternalConditionGDNodes'}, 'TouchScreenFactory':getInstance()),
    erlang:put({This, 'touchMotionGestureFactory_pGD1SpecialAnimationExternalConditionGDNodes'}, 'TouchMotionGestureFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD1SpecialAnimationExternalConditionGDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD1SpecialAnimationExternalConditionGDNodes'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD1SpecialAnimationExternalConditionGDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'groupLayerManagerListener_pGD1SpecialAnimationExternalConditionGDNodes'}, 'GroupLayerManagerListener':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD1SpecialAnimationExternalConditionGDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdNodes_pGD1SpecialAnimationExternalConditionGDNodes'}, (fun(Target_N67973) -&gt; (erlang:get({Target_N67973, '$class'})):getOrCreateInstance(Target_N67973, 1) end)('GDNodeUtil':getInstance())),
    erlang:put({This, 'gdNodeStatsFactory_pGD1SpecialAnimationExternalConditionGDNodes'}, 'GDNodeStatsFactory':getInstance()),
    erlang:put({This, 'gdUtil_pGD1SpecialAnimationExternalConditionGDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD1SpecialAnimationExternalConditionGDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD1SpecialAnimationExternalConditionGDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD1SpecialAnimationExternalConditionGDNodes'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD1SpecialAnimationExternalConditionGDNodes'}, 'GD1GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD1SpecialAnimationExternalConditionGDNodes'}, 'GD1SpecialAnimationImageResources':getInstance()),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD1SpecialAnimationExternalConditionGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD1SpecialAnimationExternalConditionGDNodes', instance), 'GD1SpecialAnimationExternalConditionGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD1SpecialAnimationExternalConditionGDNodes', instance)).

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
            (fun(Target_N68412) -&gt; (erlang:get({Target_N68412, '$class'})):putF(Target_N68412, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            Scale = erlang:get({'GD1LayoutUtil':getInstance(), scale}),
            ScaleLayout = 1,
            ScaleTouchButtons = (fun(Target_N68590) -&gt; (erlang:get({Target_N68590, '$class'})):getGameScale(Target_N68590, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
            (fun(Target_N68644) -&gt; (erlang:get({Target_N68644, '$class'})):putF(Target_N68644, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68727) -&gt; (erlang:get({Target_N68727, '$class'})):put(Target_N68727, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

</xsl:text>
</xsl:template>
</xsl:stylesheet>
