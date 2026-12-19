<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:template match="/game">
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:variable name="scene" select="layouts[position()=$index+1]"/>
<xsl:variable name="externals" select="externalLayouts[associatedLayout=$scene/name]"/>
<xsl:for-each select="$externals[position()=$external+1]"><xsl:variable name="id" select="number(substring(generate-id(),2))-65536"/><xsl:text>%externalLayouts - externalLayoutsGDNodes
</xsl:text><xsl:text>% Generated Code Do Not Modify
</xsl:text><xsl:text>% package org.allbinary.game.canvas
</xsl:text><xsl:text>% import javax.microedition.lcdui.Graphics
</xsl:text><xsl:text>% import org.json.me.JSONArray
</xsl:text><xsl:text>% import org.json.me.JSONObject
</xsl:text><xsl:text>% import org.allbinary.AndroidUtil
</xsl:text><xsl:text>% import org.allbinary.J2MEUtil
</xsl:text><xsl:text>% import org.allbinary.game.layout.GDConfig
</xsl:text><xsl:text>% import org.allbinary.game.layout.GDUtil
</xsl:text><xsl:text>% import org.allbinary.animation.AnimationBehavior
</xsl:text><xsl:text>% import org.allbinary.animation.special.SpecialAnimation
</xsl:text><xsl:text>% import org.allbinary.game.canvas.GDExtensionGDNodes
</xsl:text><xsl:text>% import org.allbinary.game.configuration.persistance.JSONPersistance
</xsl:text><xsl:text>% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
</xsl:text><xsl:text>% import org.allbinary.game.layer.AllBinaryGameLayerManager
</xsl:text><xsl:text>% import org.allbinary.game.layer.GDGameLayer
</xsl:text><xsl:text>% import org.allbinary.game.layout.BaseGDNodeStats
</xsl:text><xsl:text>% import org.allbinary.game.layout.GDNodeStatsFactory
</xsl:text><xsl:text>% import org.allbinary.game.layout.GDNode
</xsl:text><xsl:text>% import org.allbinary.game.layer.special.TempGameLayerUtil
</xsl:text><xsl:text>% import org.allbinary.game.rand.MyRandomFactory
</xsl:text><xsl:text>% import org.allbinary.string.CommonStrings
</xsl:text><xsl:text>% import org.allbinary.string.CommonSeps
</xsl:text><xsl:text>% import org.allbinary.logic.string.StringUtil
</xsl:text><xsl:text>% import org.allbinary.logic.communication.log.LogUtil
</xsl:text><xsl:text>% import org.allbinary.logic.NullUtil
</xsl:text><xsl:text>% import org.allbinary.logic.string.StringMaker
</xsl:text><xsl:text>% import org.allbinary.util.ArrayUtil
</xsl:text><xsl:text>% import org.allbinary.util.BasicArrayList
</xsl:text><xsl:text>% import org.allbinary.util.BasicArrayListD
</xsl:text><xsl:text>% import org.allbinary.TsUtil
</xsl:text><xsl:text>% import org.allbinary.game.canvas.GDGameGlobals
</xsl:text><xsl:text>% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
</xsl:text><xsl:text>% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:text>% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1
</xsl:text><xsl:text>% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
</xsl:text><xsl:text>
</xsl:text><xsl:text>-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode').
</xsl:text><xsl:text>-allbinary_package('org.allbinary.game.canvas').
</xsl:text><xsl:text>-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
</xsl:text><xsl:text>
</xsl:text><xsl:text>static_init() -&gt;
</xsl:text><xsl:text>    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
</xsl:text><xsl:text>    ok.
</xsl:text><xsl:text>
</xsl:text><xsl:text>init_fields(This) -&gt;
</xsl:text><xsl:text>    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
</xsl:text><xsl:text>    erlang:put({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}, 'CommonStrings':getInstance()),
</xsl:text><xsl:text>    erlang:put({This, 'stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}, 'StringUtil':getInstance()),
</xsl:text><xsl:text>    erlang:put({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}, 'NullUtil':getInstance()),
</xsl:text><xsl:text>    erlang:put({This, 'arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}, 'ArrayUtil':getInstance()),
</xsl:text><xsl:text>    erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}, 'GDUtil':getInstance()),
</xsl:text><xsl:text>    erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}, 'GDGameGlobals':getInstance()),
</xsl:text><xsl:text>    erlang:put({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
</xsl:text><xsl:text>    erlang:put({This, 'gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory':getInstance()),
</xsl:text><xsl:text>    ok.
</xsl:text><xsl:text>
</xsl:text><xsl:text>
</xsl:text><xsl:text>getInstance() -&gt;
</xsl:text><xsl:text>        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
</xsl:text><xsl:text>            true -&gt;
</xsl:text><xsl:text>            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode':new());
</xsl:text><xsl:text>            false -&gt; ok
</xsl:text><xsl:text>        end,
</xsl:text><xsl:text>        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode', instance)).
</xsl:text><xsl:text>
</xsl:text><xsl:text>new() -&gt;
</xsl:text><xsl:text>    allbinary_java:class_init(?MODULE),
</xsl:text><xsl:text>    This = make_ref(),
</xsl:text><xsl:text>    erlang:put({This, '$class'}, ?MODULE),
</xsl:text><xsl:text>    '$init'(This),
</xsl:text><xsl:text>    This.
</xsl:text><xsl:text>
</xsl:text><xsl:text>'$init'(This) -&gt;
</xsl:text><xsl:text>    init_fields(This),
</xsl:text><xsl:text>        ok.
</xsl:text><xsl:text>
</xsl:text><xsl:text>init(This, ImageResources, Resources) -&gt;
</xsl:text><xsl:text>        try
</xsl:text><xsl:text>            (fun(Target_N67210) -&gt; (erlang:get({Target_N67210, '$class'})):putF(Target_N67210, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), 'START'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
</xsl:text><xsl:text>            Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
</xsl:text><xsl:text>            ScaleLayout = 1,
</xsl:text><xsl:text>            ScaleTouchButtons = 1.0,
</xsl:text><xsl:text>            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), nodeArray})) =/= undefined) of
</xsl:text><xsl:text>                true -&gt;
</xsl:text><xsl:text>                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id"/><xsl:text>"});
</xsl:text><xsl:text>                false -&gt; ok
</xsl:text><xsl:text>            end,
</xsl:text><xsl:text>            NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text> = 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1':new(</xsl:text><xsl:value-of select="$id"/><xsl:text>),
</xsl:text><xsl:text>            erlang:put({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), 'NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>'}), NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>, erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), nodeArray}))),
</xsl:text><xsl:text>            erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), '</xsl:text><xsl:value-of select="name"/><xsl:text>GDNode'}, NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>),
</xsl:text><xsl:text>            (fun(Target_N67643) -&gt; (erlang:get({Target_N67643, '$class'})):putF(Target_N67643, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), 'END'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
</xsl:text><xsl:text>        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
</xsl:text><xsl:text>            (fun(Target_N67722) -&gt; (erlang:get({Target_N67722, '$class'})):put(Target_N67722, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode'}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
</xsl:text><xsl:text>        end.
</xsl:text><xsl:text>
</xsl:text><xsl:text>
</xsl:text><xsl:text>% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1
</xsl:text><xsl:text>%externalLayouts - externalLayoutsGDNodes
</xsl:text><xsl:text>% Generated Code Do Not Modify
</xsl:text><xsl:text>% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode
</xsl:text><xsl:text>% import javax.microedition.lcdui.Graphics
</xsl:text><xsl:text>% import org.json.me.JSONArray
</xsl:text><xsl:text>% import org.json.me.JSONObject
</xsl:text><xsl:text>% import org.allbinary.AndroidUtil
</xsl:text><xsl:text>% import org.allbinary.J2MEUtil
</xsl:text><xsl:text>% import org.allbinary.game.layout.GDConfig
</xsl:text><xsl:text>% import org.allbinary.game.layout.GDUtil
</xsl:text><xsl:text>% import org.allbinary.animation.AnimationBehavior
</xsl:text><xsl:text>% import org.allbinary.animation.special.SpecialAnimation
</xsl:text><xsl:text>% import org.allbinary.game.canvas.GDExtensionGDNodes
</xsl:text><xsl:text>% import org.allbinary.game.configuration.persistance.JSONPersistance
</xsl:text><xsl:text>% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
</xsl:text><xsl:text>% import org.allbinary.game.layer.AllBinaryGameLayerManager
</xsl:text><xsl:text>% import org.allbinary.game.layer.GDGameLayer
</xsl:text><xsl:text>% import org.allbinary.game.layout.BaseGDNodeStats
</xsl:text><xsl:text>% import org.allbinary.game.layout.GDNodeStatsFactory
</xsl:text><xsl:text>% import org.allbinary.game.layout.GDNode
</xsl:text><xsl:text>% import org.allbinary.game.layer.special.TempGameLayerUtil
</xsl:text><xsl:text>% import org.allbinary.game.rand.MyRandomFactory
</xsl:text><xsl:text>% import org.allbinary.string.CommonStrings
</xsl:text><xsl:text>% import org.allbinary.string.CommonSeps
</xsl:text><xsl:text>% import org.allbinary.logic.string.StringUtil
</xsl:text><xsl:text>% import org.allbinary.logic.communication.log.LogUtil
</xsl:text><xsl:text>% import org.allbinary.logic.NullUtil
</xsl:text><xsl:text>% import org.allbinary.logic.string.StringMaker
</xsl:text><xsl:text>% import org.allbinary.util.ArrayUtil
</xsl:text><xsl:text>% import org.allbinary.util.BasicArrayList
</xsl:text><xsl:text>% import org.allbinary.util.BasicArrayListD
</xsl:text><xsl:text>% import org.allbinary.TsUtil
</xsl:text><xsl:text>% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode
</xsl:text><xsl:text>% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
</xsl:text><xsl:for-each select="instances"><xsl:text>% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance
</xsl:text></xsl:for-each>
<xsl:text>
</xsl:text><xsl:text>-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1').
</xsl:text><xsl:text>-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode').
</xsl:text><xsl:text>-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
</xsl:text><xsl:text>-allbinary_super(['GDNode']).
</xsl:text><xsl:text>
</xsl:text><xsl:text>'$handle_undefined_function'(Function, Arguments) -&gt;
</xsl:text><xsl:text>    apply('GDNode', Function, Arguments).
</xsl:text><xsl:text>
</xsl:text><xsl:text>init_fields(This) -&gt;
</xsl:text><xsl:text>    allbinary_java:init_field(This, 'imageResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1', undefined),
</xsl:text><xsl:text>    allbinary_java:init_field(This, 'resources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1', undefined),
</xsl:text><xsl:text>    allbinary_java:init_field(This, 'EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text>_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1', undefined),
</xsl:text><xsl:text>    ok.
</xsl:text><xsl:text>
</xsl:text><xsl:text>
</xsl:text><xsl:text>new(Jarg0) -&gt;
</xsl:text><xsl:text>    allbinary_java:class_init(?MODULE),
</xsl:text><xsl:text>    This = make_ref(),
</xsl:text><xsl:text>    erlang:put({This, '$class'}, ?MODULE),
</xsl:text><xsl:text>    '$init'(This, Jarg0),
</xsl:text><xsl:text>    This.
</xsl:text><xsl:text>
</xsl:text><xsl:text>'$init'(This, Jarg0) -&gt;
</xsl:text><xsl:text>        'GDNode':'$init'(This, Jarg0),
</xsl:text><xsl:text>        init_fields(This),
</xsl:text><xsl:text>        erlang:put({This, 'imageResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources':getInstance()),
</xsl:text><xsl:text>        erlang:put({This, 'resources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources':getInstance()),
</xsl:text><xsl:text>        erlang:put({This, 'EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text>_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1'}, "Event - nodeId=</xsl:text><xsl:value-of select="generate-id()"/><xsl:text> - </xsl:text><xsl:value-of select="$id"/><xsl:text> position=</xsl:text><xsl:value-of select="$external+1"/><xsl:text> totalRecursions=-1 type= disable=").
</xsl:text><xsl:text>
</xsl:text><xsl:text>% throws Exception
</xsl:text><xsl:text>process(This) -&gt;
</xsl:text><xsl:text>        (fun(Target_N70756) -&gt; (erlang:get({Target_N70756, '$class'})):putF(Target_N70756, allbinary_java:string_concat([erlang:get({This, 'EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text>_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1'}), "</xsl:text><xsl:value-of select="name"/><xsl:text>"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
</xsl:text><xsl:for-each select="instances"><xsl:text>        (fun(Target_N70824) -&gt; (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance':getInstance()),
</xsl:text></xsl:for-each>
<xsl:text>        true.
</xsl:text></xsl:for-each></xsl:template>
</xsl:stylesheet>
