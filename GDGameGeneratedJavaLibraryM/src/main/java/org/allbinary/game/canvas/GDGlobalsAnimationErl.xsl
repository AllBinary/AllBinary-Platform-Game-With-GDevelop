<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil

-module('GDGlobalsSpecialAnimation').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDSpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDSpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GDGlobalsSpecialAnimation':new()),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'nullUtil_pGDGlobalsSpecialAnimation'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGDGlobalsSpecialAnimation'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'pointFactory_pGDGlobalsSpecialAnimation'}, 'PointFactory':getInstance()),
    erlang:put({This, 'gdUtil_pGDGlobalsSpecialAnimation'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGDGlobalsSpecialAnimation'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGDGlobalsSpecialAnimation'}, 'GDExtensionGDNodes':getInstance()),
    ok.


getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GDGlobalsSpecialAnimation', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    'GDSpecialAnimation':'$init'(This),
    init_fields(This),
        (fun(Target_N66482) -&gt; (erlang:get({Target_N66482, '$class'})):putF(Target_N66482, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

process(This, TimeDelta) when is_integer(TimeDelta) -&gt;
        try
            erlang:put({local, ?MODULE, 'N66564', size}, 0)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N66622) -&gt; (erlang:get({Target_N66622, '$class'})):put(Target_N66622, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end;
process(This, Argument1) -&gt;
    'GDSpecialAnimation':process(This, Argument1).

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) -&gt;
        BasicColorUtil = 'BasicColorSetUtil':getInstance(),
        (erlang:get({BasicColorUtil, '$class'})):setBasicColorP3(BasicColorUtil, Graphics, erlang:get({'BasicColorFactory':getInstance(), 'RED'}), (fun(Target_N66870) -&gt; (erlang:get({Target_N66870, '$class'})):intValue(Target_N66870) end)(erlang:get({'BasicColorFactory':getInstance(), 'RED'})));
paint(This, Argument1, Argument2, Argument3) -&gt;
    'GDSpecialAnimation':paint(This, Argument1, Argument2, Argument3).

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
