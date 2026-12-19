<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>% Generated Code Do Not Modify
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
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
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

-module('GDExtensionGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GDExtensionGDNodes':new()),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGDExtensionGDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'nullUtil_pGDExtensionGDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGDExtensionGDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGDExtensionGDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGDExtensionGDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdNodeStatsFactory_pGDExtensionGDNodes'}, 'GDNodeStatsFactory':getInstance()),
    ok.


getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GDExtensionGDNodes', instance)).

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
            (fun(Target_N66821) -&gt; (erlang:get({Target_N66821, '$class'})):putF(Target_N66821, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66888) -&gt; (erlang:get({Target_N66888, '$class'})):putF(Target_N66888, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N66967) -&gt; (erlang:get({Target_N66967, '$class'})):put(Target_N66967, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

mod(This, Value, Mod) when is_integer(Value), is_integer(Mod) -&gt;
        (Value rem Mod);
mod(This, Argument1, Argument2) -&gt;
    'SpecialAnimation':mod(This, Argument1, Argument2).

round(This, Value) when is_integer(Value) -&gt;
        Value
% unreachable Java overload round(LONG value) has the same guards as an earlier clause
;
round(This, Value) when is_number(Value) -&gt;
        float(erlang:round(Value));
round(This, Argument1) -&gt;
    'SpecialAnimation':round(This, Argument1).

round__I(This, Value) when is_integer(Value) -&gt;
        Value.

round__J(This, Value) when is_integer(Value) -&gt;
        Value.

round__F(This, Value) when is_number(Value) -&gt;
        float(erlang:round(Value)).



'GetArgumentAsNumber'(This, Value) when is_integer(Value) -&gt;
        Value;
'GetArgumentAsNumber'(This, Argument1) -&gt;
    'SpecialAnimation':'GetArgumentAsNumber'(This, Argument1).

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
