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
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil

-module('GD0SpecialAnimationExternalEventGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD0SpecialAnimationExternalEventGDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'nullUtil_pGD0SpecialAnimationExternalEventGDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD0SpecialAnimationExternalEventGDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD0SpecialAnimationExternalEventGDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD0SpecialAnimationExternalEventGDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationExternalEventGDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD0SpecialAnimationExternalEventGDNodes'}, 'GD0SpecialAnimationGlobals':getInstance()),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD0SpecialAnimationExternalEventGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD0SpecialAnimationExternalEventGDNodes', instance), 'GD0SpecialAnimationExternalEventGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD0SpecialAnimationExternalEventGDNodes', instance)).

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
            (fun(Target_N66902) -&gt; (erlang:get({Target_N66902, '$class'})):putF(Target_N66902, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66969) -&gt; (erlang:get({Target_N66969, '$class'})):putF(Target_N66969, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N67048) -&gt; (erlang:get({Target_N67048, '$class'})):put(Target_N67048, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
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
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil

-module('GD1SpecialAnimationExternalEventGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD1SpecialAnimationExternalEventGDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'nullUtil_pGD1SpecialAnimationExternalEventGDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD1SpecialAnimationExternalEventGDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD1SpecialAnimationExternalEventGDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD1SpecialAnimationExternalEventGDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD1SpecialAnimationExternalEventGDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD1SpecialAnimationExternalEventGDNodes'}, 'GD1SpecialAnimationGlobals':getInstance()),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD1SpecialAnimationExternalEventGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD1SpecialAnimationExternalEventGDNodes', instance), 'GD1SpecialAnimationExternalEventGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD1SpecialAnimationExternalEventGDNodes', instance)).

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
            (fun(Target_N66902) -&gt; (erlang:get({Target_N66902, '$class'})):putF(Target_N66902, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66969) -&gt; (erlang:get({Target_N66969, '$class'})):putF(Target_N66969, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N67048) -&gt; (erlang:get({Target_N67048, '$class'})):put(Target_N67048, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

</xsl:text>
</xsl:template>
</xsl:stylesheet>
