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
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.animation.text.CustomTextAnimation
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.layer.GDGameLayerStrings
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.behavior.DestroyOutsideBehavior
% import org.allbinary.game.layer.behavior.GDBehavior
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.game.score.HighScoresHelper2
% import org.allbinary.game.score.HighScoresHelperBase
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.event.LayerManagerEvent
% import org.allbinary.layer.event.LayerManagerEventHandler
% import org.allbinary.layer.event.LayerManagerEventListener
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.EventListenerInterface
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.audio.Sound
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil

-module('GDGameGlobals').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDGlobals']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDGlobals', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GDGameGlobals':new()),
    ok.

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGDGameGlobals'}, 'StringUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGDGameGlobals'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGDGameGlobals'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameLayerStrings_pGDGameGlobals'}, 'GDGameLayerStrings':getInstance()),
    erlang:put({This, highScoresHelper}, 'HighScoresHelper2':new()),
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>    erlang:put({This, '</xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text>'}, </xsl:text><xsl:value-of select="position()-1"/><xsl:text>),
</xsl:text></xsl:for-each>
<xsl:text>    erlang:put({This, 'MAX_NODES_pGDGameGlobals'}, </xsl:text><xsl:value-of select="count($nodes)"/><xsl:text>),
    erlang:put({This, nodeArray}, array:new(erlang:get({This, 'MAX_NODES_pGDGameGlobals'}), {default, undefined})),
    erlang:put({This, channelSoundArray}, array:new(16, {default, undefined})),
    erlang:put({This, 'SPRITE'}, "Sprite"),
    erlang:put({This, 'TEXTOBJECT__TEXT'}, "TextObject::Text"),
    erlang:put({This, eventListenerInterfaceLastPoint}, erlang:get(allbinary_java:static_key('GDMotionGestureEventListener', 'NULL_GD_MOTION_GESTURE_EVENT_LISTENER'))),
    erlang:put({This, scoreLong}, 0),
    erlang:put({This, difficultyNominator}, 1000),
    erlang:put({This, defaultDenominator}, 1000),
    erlang:put({This, controlsTimeoutTime}, (-1)),
    erlang:put({This, player_hold_num0_key}, erlang:get({erlang:get({This, 'stringUtil_pGDGameGlobals'}), 'EMPTY_STRING'})),
    erlang:put({This, player_turnright_key}, erlang:get({erlang:get({This, 'stringUtil_pGDGameGlobals'}), 'EMPTY_STRING'})),
    erlang:put({This, player_turnleft_key}, erlang:get({erlang:get({This, 'stringUtil_pGDGameGlobals'}), 'EMPTY_STRING'})),
    erlang:put({This, tempGameLayerArray}, array:new(51, {default, undefined})),
    erlang:put({This, creationIndex}, array:new(26, {default, 0})),
    allbinary_java:init_field(This, 'layerManagerEventListener_pGDGameGlobals', undefined),
    ok.


getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GDGameGlobals', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    'GDGlobals':'$init'(This),
    init_fields(This),
        (fun(Target_N93850) -&gt; (erlang:get({Target_N93850, '$class'})):putF(Target_N93850, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        Size = array:size(erlang:get({This, channelSoundArray})),
        lists:foreach(fun(Index) -&gt;
            OutFieldOld_N93974 = erlang:get({This, channelSoundArray}),
            erlang:put({This, channelSoundArray}, array:set(Index, 'BasicArrayListD':new(), erlang:get({This, channelSoundArray}))), allbinary_java:publish_array_update(OutFieldOld_N93974, erlang:get({This, channelSoundArray}))
        end, allbinary_java:seq(0, Size - 1)),
        LayerManagerEventHandler = 'LayerManagerEventHandler':getInstance(),
        ok % Java nested type GlobalsLayerManagerEventListener: move it to its own module
,
        erlang:put({This, 'layerManagerEventListener_pGDGameGlobals'}, 'GlobalsLayerManagerEventListener':new(This)),
        (erlang:get({LayerManagerEventHandler, '$class'})):addListener(LayerManagerEventHandler, erlang:get({This, 'layerManagerEventListener_pGDGameGlobals'})),
        (fun(Target_N94509) -&gt; (erlang:get({Target_N94509, '$class'})):putF(Target_N94509, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

layerManagerEventListenerRemove(This, LayerInterface) -&gt;
        ok.

reset(This) -&gt;
        ok.

'VariableString'(This, String) when (is_list(String) orelse String =:= undefined) -&gt;
        String;
'VariableString'(This, Argument1) -&gt;
    'GDGlobals':'VariableString'(This, Argument1).



% GD_MODULE GlobalsLayerManagerEventListener
-module('GlobalsLayerManagerEventListener').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LayerManagerEventListener']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('LayerManagerEventListener', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdGameGlobals_pGlobalsLayerManagerEventListener', undefined),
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
                erlang:put({This, 'gdGameGlobals_pGlobalsLayerManagerEventListener'}, GdGameGlobals).
        
% throws Exception
onDeleteLayerManagerEvent(This, LayerManagerEvent) -&gt;
                LayerInterface = (erlang:get({LayerManagerEvent, '$class'})):getLayerInterface(LayerManagerEvent),
                (fun(Target_N94331) -&gt; (erlang:get({Target_N94331, '$class'})):layerManagerEventListenerRemove(Target_N94331, LayerInterface) end)(erlang:get({This, 'gdGameGlobals_pGlobalsLayerManagerEventListener'})).
</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
