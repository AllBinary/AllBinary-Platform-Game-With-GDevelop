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
<xsl:text>%objectsGroupsAsString=,,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.action
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.ABToGBUtil
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGDResources
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GDGameSoftwareInfo
% import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
% import org.allbinary.game.canvas.GDGlobalsGDResources
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.game.layer.behavior.PathFindingBehavior
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.media.audio.PlayerComposite
% import org.allbinary.media.audio.Sound
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.thread.PathFindingThreadPool
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.game.layout.GDUtil

-module('GD0ExternalAction0GDNodes').
-allbinary_package('org.allbinary.game.canvas.node.action').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD0ExternalAction0GDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'EMPTY_STRING_pGD0ExternalAction0GDNodes'}, erlang:get({erlang:get({This, 'stringUtil_pGD0ExternalAction0GDNodes'}), 'EMPTY_STRING'})),
    erlang:put({This, 'nullUtil_pGD0ExternalAction0GDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD0ExternalAction0GDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD0ExternalAction0GDNodes'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD0ExternalAction0GDNodes'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'pointFactory_pGD0ExternalAction0GDNodes'}, 'PointFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD0ExternalAction0GDNodes'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD0ExternalAction0GDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD0ExternalAction0GDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD0ExternalAction0GDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD0ExternalAction0GDNodes'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD0ExternalAction0GDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD0ExternalAction0GDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD0ExternalAction0GDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD0ExternalAction0GDNodes'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD0ExternalAction0GDNodes'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD0ExternalAction0GDNodes'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD0ExternalAction0GDNodes'}, 'GD0SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD0ExternalAction0GDNodes'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'scale_pGD0ExternalAction0GDNodes'}, erlang:get({'GD0LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'halfScale_pGD0ExternalAction0GDNodes'}, ((erlang:get({This, 'scale_pGD0ExternalAction0GDNodes'})) / 2.0)),
    erlang:put({This, 'scaleTouchButtons_pGD0ExternalAction0GDNodes'}, 1.0),
    ok.

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This).


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD0ExternalAction0GDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD0ExternalAction0GDNodes', instance), 'GD0ExternalAction0GDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD0ExternalAction0GDNodes', instance)).

</xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:text>%objectsGroupsAsString=,,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.action
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.ABToGBUtil
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGDResources
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GDGameSoftwareInfo
% import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
% import org.allbinary.game.canvas.GDGlobalsGDResources
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.game.layer.behavior.PathFindingBehavior
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.media.audio.PlayerComposite
% import org.allbinary.media.audio.Sound
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.thread.PathFindingThreadPool
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.game.layout.GDUtil

-module('GD0ExternalAction1GDNodes').
-allbinary_package('org.allbinary.game.canvas.node.action').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD0ExternalAction1GDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'EMPTY_STRING_pGD0ExternalAction1GDNodes'}, erlang:get({erlang:get({This, 'stringUtil_pGD0ExternalAction1GDNodes'}), 'EMPTY_STRING'})),
    erlang:put({This, 'nullUtil_pGD0ExternalAction1GDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD0ExternalAction1GDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD0ExternalAction1GDNodes'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD0ExternalAction1GDNodes'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'pointFactory_pGD0ExternalAction1GDNodes'}, 'PointFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD0ExternalAction1GDNodes'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD0ExternalAction1GDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD0ExternalAction1GDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD0ExternalAction1GDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD0ExternalAction1GDNodes'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD0ExternalAction1GDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD0ExternalAction1GDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD0ExternalAction1GDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD0ExternalAction1GDNodes'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD0ExternalAction1GDNodes'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD0ExternalAction1GDNodes'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD0ExternalAction1GDNodes'}, 'GD0SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD0ExternalAction1GDNodes'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'scale_pGD0ExternalAction1GDNodes'}, erlang:get({'GD0LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'halfScale_pGD0ExternalAction1GDNodes'}, ((erlang:get({This, 'scale_pGD0ExternalAction1GDNodes'})) / 2.0)),
    erlang:put({This, 'scaleTouchButtons_pGD0ExternalAction1GDNodes'}, 1.0),
    ok.

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This).


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD0ExternalAction1GDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD0ExternalAction1GDNodes', instance), 'GD0ExternalAction1GDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD0ExternalAction1GDNodes', instance)).

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>%objectsGroupsAsString=,,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.action
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.ABToGBUtil
% import org.allbinary.game.canvas.GD1LayoutUtil
% import org.allbinary.game.canvas.GD1GDObjectsFactory
% import org.allbinary.game.canvas.GD1SpecialAnimationGDResources
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GDGameSoftwareInfo
% import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
% import org.allbinary.game.canvas.GDGlobalsGDResources
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.game.layer.behavior.PathFindingBehavior
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.media.audio.PlayerComposite
% import org.allbinary.media.audio.Sound
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.thread.PathFindingThreadPool
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.game.layout.GDUtil

-module('GD1ExternalAction0GDNodes').
-allbinary_package('org.allbinary.game.canvas.node.action').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD1ExternalAction0GDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'EMPTY_STRING_pGD1ExternalAction0GDNodes'}, erlang:get({erlang:get({This, 'stringUtil_pGD1ExternalAction0GDNodes'}), 'EMPTY_STRING'})),
    erlang:put({This, 'nullUtil_pGD1ExternalAction0GDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD1ExternalAction0GDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD1ExternalAction0GDNodes'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD1ExternalAction0GDNodes'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'pointFactory_pGD1ExternalAction0GDNodes'}, 'PointFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD1ExternalAction0GDNodes'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD1ExternalAction0GDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD1ExternalAction0GDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD1ExternalAction0GDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD1ExternalAction0GDNodes'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD1ExternalAction0GDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD1ExternalAction0GDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD1ExternalAction0GDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD1ExternalAction0GDNodes'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD1ExternalAction0GDNodes'}, 'GD1GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD1ExternalAction0GDNodes'}, 'GD1SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD1ExternalAction0GDNodes'}, 'GD1SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD1ExternalAction0GDNodes'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'scale_pGD1ExternalAction0GDNodes'}, erlang:get({'GD1LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'halfScale_pGD1ExternalAction0GDNodes'}, ((erlang:get({This, 'scale_pGD1ExternalAction0GDNodes'})) / 2.0)),
    erlang:put({This, 'scaleTouchButtons_pGD1ExternalAction0GDNodes'}, (fun(Target_N68834) -&gt; (erlang:get({Target_N68834, '$class'})):getGameScale(Target_N68834, 1.0, 1.0, 1.0) end)('GDConfig':getInstance())),
    ok.

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This).


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD1ExternalAction0GDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD1ExternalAction0GDNodes', instance), 'GD1ExternalAction0GDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD1ExternalAction0GDNodes', instance)).

</xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:text>%objectsGroupsAsString=,,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.action
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.ABToGBUtil
% import org.allbinary.game.canvas.GD1LayoutUtil
% import org.allbinary.game.canvas.GD1GDObjectsFactory
% import org.allbinary.game.canvas.GD1SpecialAnimationGDResources
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GDGameSoftwareInfo
% import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
% import org.allbinary.game.canvas.GDGlobalsGDResources
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.game.layer.behavior.PathFindingBehavior
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.media.audio.PlayerComposite
% import org.allbinary.media.audio.Sound
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.thread.PathFindingThreadPool
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.game.layout.GDUtil

-module('GD1ExternalAction1GDNodes').
-allbinary_package('org.allbinary.game.canvas.node.action').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD1ExternalAction1GDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'EMPTY_STRING_pGD1ExternalAction1GDNodes'}, erlang:get({erlang:get({This, 'stringUtil_pGD1ExternalAction1GDNodes'}), 'EMPTY_STRING'})),
    erlang:put({This, 'nullUtil_pGD1ExternalAction1GDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD1ExternalAction1GDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD1ExternalAction1GDNodes'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD1ExternalAction1GDNodes'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'pointFactory_pGD1ExternalAction1GDNodes'}, 'PointFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD1ExternalAction1GDNodes'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD1ExternalAction1GDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD1ExternalAction1GDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD1ExternalAction1GDNodes'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD1ExternalAction1GDNodes'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD1ExternalAction1GDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD1ExternalAction1GDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD1ExternalAction1GDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD1ExternalAction1GDNodes'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD1ExternalAction1GDNodes'}, 'GD1GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD1ExternalAction1GDNodes'}, 'GD1SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD1ExternalAction1GDNodes'}, 'GD1SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD1ExternalAction1GDNodes'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'scale_pGD1ExternalAction1GDNodes'}, erlang:get({'GD1LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'halfScale_pGD1ExternalAction1GDNodes'}, ((erlang:get({This, 'scale_pGD1ExternalAction1GDNodes'})) / 2.0)),
    erlang:put({This, 'scaleTouchButtons_pGD1ExternalAction1GDNodes'}, (fun(Target_N68834) -&gt; (erlang:get({Target_N68834, '$class'})):getGameScale(Target_N68834, 1.0, 1.0, 1.0) end)('GDConfig':getInstance())),
    ok.

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This).


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD1ExternalAction1GDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD1ExternalAction1GDNodes', instance), 'GD1ExternalAction1GDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD1ExternalAction1GDNodes', instance)).

</xsl:text>
</xsl:template>
</xsl:stylesheet>
