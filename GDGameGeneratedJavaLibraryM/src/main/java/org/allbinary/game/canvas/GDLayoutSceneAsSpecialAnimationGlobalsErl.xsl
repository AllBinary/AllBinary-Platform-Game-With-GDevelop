<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>%game
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.text.CustomTextAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.layer.behavior.DestroyOutsideBehavior
% import org.allbinary.game.layer.behavior.GDBehavior
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayerStrings
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name0"/><xsl:text>MotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.event.LayerManagerEvent
% import org.allbinary.layer.event.LayerManagerEventHandler
% import org.allbinary.layer.event.LayerManagerEventListener
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.audio.Sound
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDUtil

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDSceneGlobals']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDSceneGlobals', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'StringUtil':getInstance()),
    erlang:put({This, 'EMPTY_STRING_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, erlang:get({erlang:get({This, 'stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'EMPTY_STRING'})),
    erlang:put({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GroupFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'PointFactory':getInstance()),
    erlang:put({This, 'gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GDNodeUtil':getInstance()),
    erlang:put({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'TouchMotionGestureFactory':getInstance()),
    erlang:put({This, 'PROCESS_RELEASE'}, "processReleased"),
    erlang:put({This, highscoreSubmissionComplete}, false),
    erlang:put({This, 'LandscapeBasesGDNode'}, erlang:get({erlang:get({This, 'gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_GDNODE'})),
    erlang:put({This, 'PortraitBasesGDNode'}, erlang:get({erlang:get({This, 'gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_GDNODE'})),
    erlang:put({This, graphics}, 'Graphics':new()),
    erlang:put({This, 'ENEMY_OBJECT_GROUPS_NAME'}, "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface'}, (fun(Target_N68335) -&gt; (erlang:get({Target_N68335, '$class'})):getNextGroupByName(Target_N68335, erlang:get({This, 'ENEMY_OBJECT_GROUPS_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDConditionWithGroupActionsList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, 'INVADER'}, "Invader"),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, 'SHIP'}, "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, destroyOutsideBehavior}, 'DestroyOutsideBehavior':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, 'INVADER1_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"),
    erlang:put({This, 'INVADER2_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"),
    erlang:put({This, 'INVADER3_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"),
    erlang:put({This, 'SHIP_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"),
    erlang:put({This, 'BACKGROUND_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name6"/><xsl:text>"),
    erlang:put({This, 'BULLET_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name7"/><xsl:text>"),
    erlang:put({This, 'LEFT_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name8"/><xsl:text>"),
    erlang:put({This, 'RIGHT_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name9"/><xsl:text>"),
    erlang:put({This, 'FIRE_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name10"/><xsl:text>"),
    erlang:put({This, 'SCORETEXT_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name11"/><xsl:text>"),
    erlang:put({This, 'SCORENUM_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name12"/><xsl:text>"),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name13"/><xsl:text>"),
    erlang:put({This, 'BOMB_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name14"/><xsl:text>"),
    erlang:put({This, 'COUNT_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name15"/><xsl:text>"),
    erlang:put({This, 'BOMBTEXTNUM_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name16"/><xsl:text>"),
    erlang:put({This, 'BASE_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name0"/><xsl:text>"),
    erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'SPRITE'}, erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'SPRITE'})),
    erlang:put({This, 'TEXTOBJECT__TEXT'}, erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'TEXTOBJECT__TEXT'})),
    erlang:put({This, </xsl:text><xsl:value-of select="$name17"/><xsl:text>}, </xsl:text><xsl:value-of select="$name18"/><xsl:text>),
    erlang:put({This, </xsl:text><xsl:value-of select="$name19"/><xsl:text>}, </xsl:text><xsl:value-of select="$name20"/><xsl:text>),
    erlang:put({This, </xsl:text><xsl:value-of select="$name21"/><xsl:text>}, </xsl:text><xsl:value-of select="$name22"/><xsl:text>),
    erlang:put({This, </xsl:text><xsl:value-of select="$name23"/><xsl:text>}, </xsl:text><xsl:value-of select="$name24"/><xsl:text>),
    erlang:put({This, </xsl:text><xsl:value-of select="$name25"/><xsl:text>}, </xsl:text><xsl:value-of select="$name26"/><xsl:text>),
    erlang:put({This, </xsl:text><xsl:value-of select="$name27"/><xsl:text>}, </xsl:text><xsl:value-of select="$name28"/><xsl:text>),
    erlang:put({This, </xsl:text><xsl:value-of select="$name29"/><xsl:text>}, </xsl:text><xsl:value-of select="$name30"/><xsl:text>),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name31"/><xsl:text>'}, 0),
    erlang:put({This, </xsl:text><xsl:value-of select="$name32"/><xsl:text>}, </xsl:text><xsl:value-of select="$name33"/><xsl:text>),
    erlang:put({This, </xsl:text><xsl:value-of select="$name34"/><xsl:text>}, </xsl:text><xsl:value-of select="$name35"/><xsl:text>),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name36"/><xsl:text>'}, 0),
    erlang:put({This, </xsl:text><xsl:value-of select="$name37"/><xsl:text>}, </xsl:text><xsl:value-of select="$name38"/><xsl:text>),
    erlang:put({This, 'InvaderTimerTimeDelayHelper'}, 'TimeDelayHelper':new(trunc((allbinary_java:divide((1000 * (fun(Target_N74601) -&gt; (erlang:get({Target_N74601, '$class'})):'Variable'(Target_N74601, erlang:get({This, </xsl:text><xsl:value-of select="$name21"/><xsl:text>})) end)(erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))), (fun(Target_N74635) -&gt; (erlang:get({Target_N74635, '$class'})):'GlobalVariable'(Target_N74635, erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), defaultDenominator})) end)(erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))))))),
    erlang:put({This, mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>}, erlang:get({erlang:get({This, 'gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_GDNODE'})),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>TimerTimeDelayHelper'}, 'TimeDelayHelper':new(((1000 * 15)))),
    erlang:put({This, eventListenerInterfaceLastPoint}, erlang:get(allbinary_java:static_key('GDMotionGestureEventListener', 'NULL_GD_MOTION_GESTURE_EVENT_LISTENER'))),
    erlang:put({This, lastPointGDNode}, erlang:get({erlang:get({This, 'gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_GDNODE'})),
    erlang:put({This, inUseMotionEventListIndex}, 0),
    erlang:put({This, processingMotionEventListIndex}, 0),
    erlang:put({This, motionEventListOfList}, array:from_list(['BasicArrayListD':new(), 'BasicArrayListD':new()])),
    erlang:put({This, inUseScrollingMotionEventListIndex}, 0),
    erlang:put({This, processingScrollingMotionEventListIndex}, 0),
    erlang:put({This, scrollingMotionEventListOfList}, array:from_list(['BasicArrayListD':new(), 'BasicArrayListD':new()])),
    erlang:put({This, lastMotionGestureInput}, erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NO_MOTION'})),
    erlang:put({This, lastScrollingMotionGestureInput}, erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NO_MOTION'})),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface', undefined),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    allbinary_java:init_field(This, 'layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals', undefined),
    ok.


getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals', instance)).

reset(This) -&gt;
        erlang:put({This, </xsl:text><xsl:value-of select="$name17"/><xsl:text>}, </xsl:text><xsl:value-of select="$name18"/><xsl:text>),
        erlang:put({This, </xsl:text><xsl:value-of select="$name19"/><xsl:text>}, </xsl:text><xsl:value-of select="$name20"/><xsl:text>),
        erlang:put({This, </xsl:text><xsl:value-of select="$name21"/><xsl:text>}, </xsl:text><xsl:value-of select="$name22"/><xsl:text>),
        erlang:put({This, </xsl:text><xsl:value-of select="$name23"/><xsl:text>}, </xsl:text><xsl:value-of select="$name24"/><xsl:text>),
        erlang:put({This, </xsl:text><xsl:value-of select="$name25"/><xsl:text>}, </xsl:text><xsl:value-of select="$name26"/><xsl:text>),
        erlang:put({This, </xsl:text><xsl:value-of select="$name27"/><xsl:text>}, </xsl:text><xsl:value-of select="$name28"/><xsl:text>),
        erlang:put({This, </xsl:text><xsl:value-of select="$name29"/><xsl:text>}, </xsl:text><xsl:value-of select="$name30"/><xsl:text>),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name31"/><xsl:text>'}, 0),
        erlang:put({This, </xsl:text><xsl:value-of select="$name32"/><xsl:text>}, </xsl:text><xsl:value-of select="$name33"/><xsl:text>),
        erlang:put({This, </xsl:text><xsl:value-of select="$name34"/><xsl:text>}, </xsl:text><xsl:value-of select="$name35"/><xsl:text>),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name36"/><xsl:text>'}, 0),
        erlang:put({This, </xsl:text><xsl:value-of select="$name37"/><xsl:text>}, </xsl:text><xsl:value-of select="$name38"/><xsl:text>).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    'GDSceneGlobals':'$init'(This),
    init_fields(This),
        Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
        ScaleLayout = 1,
        ScaleTouchButtons = 1.0,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface'}, (fun(Target_N77112) -&gt; (erlang:get({Target_N77112, '$class'})):getNextGroupByName(Target_N77112, erlang:get({This, 'INVADER1_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface'}, (fun(Target_N77169) -&gt; (erlang:get({Target_N77169, '$class'})):getNextGroupByName(Target_N77169, erlang:get({This, 'INVADER2_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface'}, (fun(Target_N77226) -&gt; (erlang:get({Target_N77226, '$class'})):getNextGroupByName(Target_N77226, erlang:get({This, 'INVADER3_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface'}, (fun(Target_N77283) -&gt; (erlang:get({Target_N77283, '$class'})):getNextGroupByName(Target_N77283, erlang:get({This, 'SHIP_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface'}, (fun(Target_N77340) -&gt; (erlang:get({Target_N77340, '$class'})):getNextGroupByName(Target_N77340, erlang:get({This, 'BACKGROUND_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface'}, (fun(Target_N77397) -&gt; (erlang:get({Target_N77397, '$class'})):getNextGroupByName(Target_N77397, erlang:get({This, 'BULLET_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface'}, (fun(Target_N77454) -&gt; (erlang:get({Target_N77454, '$class'})):getNextGroupByName(Target_N77454, erlang:get({This, 'LEFT_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface'}, (fun(Target_N77511) -&gt; (erlang:get({Target_N77511, '$class'})):getNextGroupByName(Target_N77511, erlang:get({This, 'RIGHT_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface'}, (fun(Target_N77568) -&gt; (erlang:get({Target_N77568, '$class'})):getNextGroupByName(Target_N77568, erlang:get({This, 'FIRE_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface'}, (fun(Target_N77625) -&gt; (erlang:get({Target_N77625, '$class'})):getNextGroupByName(Target_N77625, erlang:get({This, 'SCORETEXT_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface'}, (fun(Target_N77682) -&gt; (erlang:get({Target_N77682, '$class'})):getNextGroupByName(Target_N77682, erlang:get({This, 'SCORENUM_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface'}, (fun(Target_N77739) -&gt; (erlang:get({Target_N77739, '$class'})):getNextGroupByName(Target_N77739, erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface'}, (fun(Target_N77796) -&gt; (erlang:get({Target_N77796, '$class'})):getNextGroupByName(Target_N77796, erlang:get({This, 'BOMB_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface'}, (fun(Target_N77853) -&gt; (erlang:get({Target_N77853, '$class'})):getNextGroupByName(Target_N77853, erlang:get({This, 'COUNT_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface'}, (fun(Target_N77910) -&gt; (erlang:get({Target_N77910, '$class'})):getNextGroupByName(Target_N77910, erlang:get({This, 'BOMBTEXTNUM_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface'}, (fun(Target_N77967) -&gt; (erlang:get({Target_N77967, '$class'})):getNextGroupByName(Target_N77967, erlang:get({This, 'BASE_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        (fun(Target_N78009) -&gt; (erlang:get({Target_N78009, '$class'})):add(Target_N78009, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList'})),
        (fun(Target_N78050) -&gt; (erlang:get({Target_N78050, '$class'})):add(Target_N78050, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList'})),
        (fun(Target_N78087) -&gt; (erlang:get({Target_N78087, '$class'})):add(Target_N78087, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList'})),
        (fun(Target_N78124) -&gt; (erlang:get({Target_N78124, '$class'})):add(Target_N78124, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList'})),
        (fun(Target_N78165) -&gt; (erlang:get({Target_N78165, '$class'})):add(Target_N78165, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList'})),
        (fun(Target_N78202) -&gt; (erlang:get({Target_N78202, '$class'})):add(Target_N78202, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList'})),
        (fun(Target_N78239) -&gt; (erlang:get({Target_N78239, '$class'})):add(Target_N78239, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList'})),
        (fun(Target_N78280) -&gt; (erlang:get({Target_N78280, '$class'})):add(Target_N78280, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList'})),
        (fun(Target_N78317) -&gt; (erlang:get({Target_N78317, '$class'})):add(Target_N78317, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList'})),
        LayerManagerEventHandler = 'LayerManagerEventHandler':getInstance(),
        ok % Java nested type LayoutSceneLayerManagerEventListener: move it to its own module
,
        erlang:put({This, 'layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'LayoutSceneLayerManagerEventListener':new(This)),
        (erlang:get({LayerManagerEventHandler, '$class'})):addListener(LayerManagerEventHandler, erlang:get({This, 'layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'})).

layerManagerEventListenerRemove(This, LayerInterface) -&gt;
        case (fun(Target_N78801) -&gt; (erlang:get({Target_N78801, '$class'})):contains(Target_N78801, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N78839) -&gt; (erlang:get({Target_N78839, '$class'})):remove(Target_N78839, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N78877) -&gt; (erlang:get({Target_N78877, '$class'})):contains(Target_N78877, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N78919) -&gt; (erlang:get({Target_N78919, '$class'})):add(Target_N78919, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end,
        case (fun(Target_N78963) -&gt; (erlang:get({Target_N78963, '$class'})):contains(Target_N78963, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N79001) -&gt; (erlang:get({Target_N79001, '$class'})):remove(Target_N79001, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N79039) -&gt; (erlang:get({Target_N79039, '$class'})):contains(Target_N79039, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N79081) -&gt; (erlang:get({Target_N79081, '$class'})):add(Target_N79081, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end,
        case (fun(Target_N79125) -&gt; (erlang:get({Target_N79125, '$class'})):contains(Target_N79125, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N79163) -&gt; (erlang:get({Target_N79163, '$class'})):remove(Target_N79163, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N79201) -&gt; (erlang:get({Target_N79201, '$class'})):contains(Target_N79201, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N79243) -&gt; (erlang:get({Target_N79243, '$class'})):add(Target_N79243, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end,
        case (fun(Target_N79287) -&gt; (erlang:get({Target_N79287, '$class'})):contains(Target_N79287, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N79325) -&gt; (erlang:get({Target_N79325, '$class'})):remove(Target_N79325, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N79363) -&gt; (erlang:get({Target_N79363, '$class'})):contains(Target_N79363, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N79405) -&gt; (erlang:get({Target_N79405, '$class'})):add(Target_N79405, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end,
        case (fun(Target_N79449) -&gt; (erlang:get({Target_N79449, '$class'})):contains(Target_N79449, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N79487) -&gt; (erlang:get({Target_N79487, '$class'})):remove(Target_N79487, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N79525) -&gt; (erlang:get({Target_N79525, '$class'})):contains(Target_N79525, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N79567) -&gt; (erlang:get({Target_N79567, '$class'})):add(Target_N79567, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end,
        case (fun(Target_N79611) -&gt; (erlang:get({Target_N79611, '$class'})):contains(Target_N79611, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N79649) -&gt; (erlang:get({Target_N79649, '$class'})):remove(Target_N79649, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N79687) -&gt; (erlang:get({Target_N79687, '$class'})):contains(Target_N79687, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N79729) -&gt; (erlang:get({Target_N79729, '$class'})):add(Target_N79729, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end,
        case (fun(Target_N79773) -&gt; (erlang:get({Target_N79773, '$class'})):contains(Target_N79773, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N79811) -&gt; (erlang:get({Target_N79811, '$class'})):remove(Target_N79811, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N79849) -&gt; (erlang:get({Target_N79849, '$class'})):contains(Target_N79849, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N79891) -&gt; (erlang:get({Target_N79891, '$class'})):add(Target_N79891, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end,
        case (fun(Target_N79935) -&gt; (erlang:get({Target_N79935, '$class'})):contains(Target_N79935, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N79973) -&gt; (erlang:get({Target_N79973, '$class'})):remove(Target_N79973, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N80011) -&gt; (erlang:get({Target_N80011, '$class'})):contains(Target_N80011, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N80053) -&gt; (erlang:get({Target_N80053, '$class'})):add(Target_N80053, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end,
        case (fun(Target_N80097) -&gt; (erlang:get({Target_N80097, '$class'})):contains(Target_N80097, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N80135) -&gt; (erlang:get({Target_N80135, '$class'})):remove(Target_N80135, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N80173) -&gt; (erlang:get({Target_N80173, '$class'})):contains(Target_N80173, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N80215) -&gt; (erlang:get({Target_N80215, '$class'})):add(Target_N80215, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end,
        case (fun(Target_N80259) -&gt; (erlang:get({Target_N80259, '$class'})):contains(Target_N80259, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N80297) -&gt; (erlang:get({Target_N80297, '$class'})):remove(Target_N80297, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N80335) -&gt; (erlang:get({Target_N80335, '$class'})):contains(Target_N80335, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N80377) -&gt; (erlang:get({Target_N80377, '$class'})):add(Target_N80377, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end,
        case (fun(Target_N80421) -&gt; (erlang:get({Target_N80421, '$class'})):contains(Target_N80421, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N80459) -&gt; (erlang:get({Target_N80459, '$class'})):remove(Target_N80459, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N80497) -&gt; (erlang:get({Target_N80497, '$class'})):contains(Target_N80497, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N80539) -&gt; (erlang:get({Target_N80539, '$class'})):add(Target_N80539, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end,
        case (fun(Target_N80583) -&gt; (erlang:get({Target_N80583, '$class'})):contains(Target_N80583, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N80621) -&gt; (erlang:get({Target_N80621, '$class'})):remove(Target_N80621, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N80659) -&gt; (erlang:get({Target_N80659, '$class'})):contains(Target_N80659, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N80701) -&gt; (erlang:get({Target_N80701, '$class'})):add(Target_N80701, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end.



% GD_MODULE LayoutSceneLayerManagerEventListener
-module('LayoutSceneLayerManagerEventListener').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LayerManagerEventListener']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('LayerManagerEventListener', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdGameGlobals_pLayoutSceneLayerManagerEventListener', undefined),
    ok.

        
new(GdGameGlobals) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GdGameGlobals),
    This.

'$init'(This, GdGameGlobals) -&gt;
    'LayerManagerEventListener':'$init'(This),
    init_fields(This),
                erlang:put({This, 'gdGameGlobals_pLayoutSceneLayerManagerEventListener'}, GdGameGlobals).
        
% throws Exception
onDeleteLayerManagerEvent(This, LayerManagerEvent) -&gt;
                LayerInterface = (erlang:get({LayerManagerEvent, '$class'})):getLayerInterface(LayerManagerEvent),
                (fun(Target_N71858) -&gt; (erlang:get({Target_N71858, '$class'})):layerManagerEventListenerRemove(Target_N71858, LayerInterface) end)(erlang:get({This, 'gdGameGlobals_pLayoutSceneLayerManagerEventListener'})).
</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>%game
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.text.CustomTextAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.layer.behavior.DestroyOutsideBehavior
% import org.allbinary.game.layer.behavior.GDBehavior
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayerStrings
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.event.LayerManagerEvent
% import org.allbinary.layer.event.LayerManagerEventHandler
% import org.allbinary.layer.event.LayerManagerEventListener
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.audio.Sound
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDUtil

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDSceneGlobals']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDSceneGlobals', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'StringUtil':getInstance()),
    erlang:put({This, 'EMPTY_STRING_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, erlang:get({erlang:get({This, 'stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'EMPTY_STRING'})),
    erlang:put({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GroupFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'PointFactory':getInstance()),
    erlang:put({This, 'gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GDNodeUtil':getInstance()),
    erlang:put({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'TouchMotionGestureFactory':getInstance()),
    erlang:put({This, 'PROCESS_RELEASE'}, "processReleased"),
    erlang:put({This, highscoreSubmissionComplete}, false),
    erlang:put({This, graphics}, 'Graphics':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList'}, 'BasicArrayListD':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, 'BACKGROUND_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"),
    erlang:put({This, 'TITLE_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"),
    erlang:put({This, 'INSTRUCTION1_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"),
    erlang:put({This, 'INSTRUCTION2_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"),
    erlang:put({This, 'INSTRUCTION1B_OBJECT_NAME'}, "</xsl:text><xsl:value-of select="$name6"/><xsl:text>"),
    erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'SPRITE'}, erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'SPRITE'})),
    erlang:put({This, 'TEXTOBJECT__TEXT'}, erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'TEXTOBJECT__TEXT'})),
    erlang:put({This, mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>}, erlang:get({erlang:get({This, 'gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_GDNODE'})),
    erlang:put({This, eventListenerInterfaceLastPoint}, erlang:get(allbinary_java:static_key('GDMotionGestureEventListener', 'NULL_GD_MOTION_GESTURE_EVENT_LISTENER'))),
    erlang:put({This, lastPointGDNode}, erlang:get({erlang:get({This, 'gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_GDNODE'})),
    erlang:put({This, inUseMotionEventListIndex}, 0),
    erlang:put({This, processingMotionEventListIndex}, 0),
    erlang:put({This, motionEventListOfList}, array:from_list(['BasicArrayListD':new(), 'BasicArrayListD':new()])),
    erlang:put({This, inUseScrollingMotionEventListIndex}, 0),
    erlang:put({This, processingScrollingMotionEventListIndex}, 0),
    erlang:put({This, scrollingMotionEventListOfList}, array:from_list(['BasicArrayListD':new(), 'BasicArrayListD':new()])),
    erlang:put({This, lastMotionGestureInput}, erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NO_MOTION'})),
    erlang:put({This, lastScrollingMotionGestureInput}, erlang:get({erlang:get({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NO_MOTION'})),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface', undefined),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList'}, 'BasicArrayList':new(erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}), 'NULL_OBJECT_ARRAY'}))),
    allbinary_java:init_field(This, 'layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals', undefined),
    ok.


getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals', instance)).

reset(This) -&gt;
        ok.

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    'GDSceneGlobals':'$init'(This),
    init_fields(This),
        Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
        ScaleLayout = 1,
        ScaleTouchButtons = (fun(Target_N71272) -&gt; (erlang:get({Target_N71272, '$class'})):getGameScale(Target_N71272, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface'}, (fun(Target_N71341) -&gt; (erlang:get({Target_N71341, '$class'})):getNextGroupByName(Target_N71341, erlang:get({This, 'BACKGROUND_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface'}, (fun(Target_N71398) -&gt; (erlang:get({Target_N71398, '$class'})):getNextGroupByName(Target_N71398, erlang:get({This, 'TITLE_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface'}, (fun(Target_N71455) -&gt; (erlang:get({Target_N71455, '$class'})):getNextGroupByName(Target_N71455, erlang:get({This, 'INSTRUCTION1_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface'}, (fun(Target_N71512) -&gt; (erlang:get({Target_N71512, '$class'})):getNextGroupByName(Target_N71512, erlang:get({This, 'INSTRUCTION2_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface'}, (fun(Target_N71569) -&gt; (erlang:get({Target_N71569, '$class'})):getNextGroupByName(Target_N71569, erlang:get({This, 'INSTRUCTION1B_OBJECT_NAME'})) end)(erlang:get({This, 'groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}))),
        LayerManagerEventHandler = 'LayerManagerEventHandler':getInstance(),
        ok % Java nested type LayoutSceneLayerManagerEventListener: move it to its own module
,
        erlang:put({This, 'layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'}, 'LayoutSceneLayerManagerEventListener':new(This)),
        (erlang:get({LayerManagerEventHandler, '$class'})):addListener(LayerManagerEventHandler, erlang:get({This, 'layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals'})).

layerManagerEventListenerRemove(This, LayerInterface) -&gt;
        case (fun(Target_N72058) -&gt; (erlang:get({Target_N72058, '$class'})):contains(Target_N72058, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList'})) of
            true -&gt;
            (fun(Target_N72096) -&gt; (erlang:get({Target_N72096, '$class'})):remove(Target_N72096, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList'})),
            case (not (fun(Target_N72134) -&gt; (erlang:get({Target_N72134, '$class'})):contains(Target_N72134, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList'}))) of
                true -&gt;
                (fun(Target_N72176) -&gt; (erlang:get({Target_N72176, '$class'})):add(Target_N72176, LayerInterface) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList'}));
                false -&gt;
                ok
            end;
            false -&gt; ok
        end.


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[16]/name"/>
<xsl:variable name="name1" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[1]/name"/>
<xsl:variable name="name3" select="$scene/objects[2]/name"/>
<xsl:variable name="name4" select="$scene/objects[3]/name"/>
<xsl:variable name="name5" select="$scene/objects[4]/name"/>
<xsl:variable name="name6" select="$scene/objects[5]/name"/>
<xsl:variable name="name7" select="$scene/objects[6]/name"/>
<xsl:variable name="name8" select="$scene/objects[7]/name"/>
<xsl:variable name="name9" select="$scene/objects[8]/name"/>
<xsl:variable name="name10" select="$scene/objects[9]/name"/>
<xsl:variable name="name11" select="$scene/objects[10]/name"/>
<xsl:variable name="name12" select="$scene/objects[11]/name"/>
<xsl:variable name="name13" select="$scene/objects[12]/name"/>
<xsl:variable name="name14" select="$scene/objects[13]/name"/>
<xsl:variable name="name15" select="$scene/objects[14]/name"/>
<xsl:variable name="name16" select="$scene/objects[15]/name"/>
<xsl:variable name="name17" select="$scene/variables[1]/name"/>
<xsl:variable name="name18" select="$scene/variables[1]/value"/>
<xsl:variable name="name19" select="$scene/variables[2]/name"/>
<xsl:variable name="name20" select="$scene/variables[2]/value"/>
<xsl:variable name="name21" select="$scene/variables[3]/name"/>
<xsl:variable name="name22" select="$scene/variables[3]/value"/>
<xsl:variable name="name23" select="$scene/variables[4]/name"/>
<xsl:variable name="name24" select="$scene/variables[4]/value"/>
<xsl:variable name="name25" select="$scene/variables[5]/name"/>
<xsl:variable name="name26" select="$scene/variables[5]/value"/>
<xsl:variable name="name27" select="$scene/variables[6]/name"/>
<xsl:variable name="name28" select="$scene/variables[6]/value"/>
<xsl:variable name="name29" select="$scene/variables[7]/name"/>
<xsl:variable name="name30" select="$scene/variables[7]/value"/>
<xsl:variable name="name31" select="$scene/variables[8]/name"/>
<xsl:variable name="name32" select="$scene/variables[9]/name"/>
<xsl:variable name="name33" select="$scene/variables[9]/value"/>
<xsl:variable name="name34" select="$scene/variables[10]/name"/>
<xsl:variable name="name35" select="$scene/variables[10]/value"/>
<xsl:variable name="name36" select="$scene/variables[11]/name"/>
<xsl:variable name="name37" select="$scene/variables[12]/name"/>
<xsl:variable name="name38" select="$scene/variables[12]/value"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
