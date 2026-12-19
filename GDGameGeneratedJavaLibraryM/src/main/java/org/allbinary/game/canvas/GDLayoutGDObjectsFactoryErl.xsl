<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'StringUtil':getInstance()),
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'PointFactory':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList'}, 'BasicArrayListD':new()),
    ok.


getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This),
        (fun(Target_N68224) -&gt; (erlang:get({Target_N68224, '$class'})):putF(Target_N68224, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'START'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N68291) -&gt; (erlang:get({Target_N68291, '$class'})):add(Target_N68291, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList'})),
        (fun(Target_N68332) -&gt; (erlang:get({Target_N68332, '$class'})):add(Target_N68332, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList'})),
        (fun(Target_N68369) -&gt; (erlang:get({Target_N68369, '$class'})):add(Target_N68369, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList'})),
        (fun(Target_N68406) -&gt; (erlang:get({Target_N68406, '$class'})):putF(Target_N68406, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'END'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

getEnemyIndex(This, Name) when (is_list(Name) orelse Name =:= undefined) -&gt;
        try
        case (Name =:= erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER1_OBJECT_NAME'})) of
            true -&gt;
            throw({'$return', 0});
            false -&gt;
            case (Name =:= erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER2_OBJECT_NAME'})) of
            true -&gt;
            throw({'$return', 1});
            false -&gt;
            case (Name =:= erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER3_OBJECT_NAME'})) of
            true -&gt;
            throw({'$return', 2});
            false -&gt; ok
        end
        end
        end,
        erlang:error({'RuntimeException', allbinary_java:string_concat(["Missing index for Name: ", Name])})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

getEnemyName(This, Name) when (is_list(Name) orelse Name =:= undefined) -&gt;
        try
        case (Name =:= erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER1_OBJECT_NAME'})) of
            true -&gt;
            throw({'$return', erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER1_OBJECT_NAME'})});
            false -&gt;
            case (Name =:= erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER2_OBJECT_NAME'})) of
            true -&gt;
            throw({'$return', erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER2_OBJECT_NAME'})});
            false -&gt;
            case (Name =:= erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER3_OBJECT_NAME'})) of
            true -&gt;
            throw({'$return', erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER3_OBJECT_NAME'})});
            false -&gt;
            case (Name =:= erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER1_OBJECT_NAME'})) of
            true -&gt;
            throw({'$return', erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER1_OBJECT_NAME'})});
            false -&gt;
            case (Name =:= erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER2_OBJECT_NAME'})) of
            true -&gt;
            throw({'$return', erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER2_OBJECT_NAME'})});
            false -&gt;
            case (Name =:= erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER3_OBJECT_NAME'})) of
            true -&gt;
            throw({'$return', erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'INVADER3_OBJECT_NAME'})});
            false -&gt; ok
        end
        end
        end
        end
        end
        end,
        erlang:error({'RuntimeException', allbinary_java:string_concat(["Missing Name: ", Name])})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pBackground'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pBackground'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pBackground'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([])),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        erlang:get({erlang:get({This, 'stringUtil_pBackground'}), 'EMPTY_STRING'});
getAnimationFromIndex(This, Argument1) -&gt;
    'GDObject':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N67007) -&gt; (erlang:get({Target_N67007, '$class'})):compareTo(Target_N67007, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pBackground'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    'GDObject':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    'GDObject':setAnimation(This, Argument1).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name5"/><xsl:text>

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name16"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name16"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pBase'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pBase'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pBase'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([])),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        erlang:get({erlang:get({This, 'stringUtil_pBase'}), 'EMPTY_STRING'});
getAnimationFromIndex(This, Argument1) -&gt;
    'GDObject':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N67007) -&gt; (erlang:get({Target_N67007, '$class'})):compareTo(Target_N67007, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pBase'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    'GDObject':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    'GDObject':setAnimation(This, Argument1).


% GD_MODULE </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name16"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name16"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name13"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name13"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pBomb'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pBomb'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pBomb'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([])),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        erlang:get({erlang:get({This, 'stringUtil_pBomb'}), 'EMPTY_STRING'});
getAnimationFromIndex(This, Argument1) -&gt;
    'GDObject':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N67007) -&gt; (erlang:get({Target_N67007, '$class'})):compareTo(Target_N67007, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pBomb'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    'GDObject':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    'GDObject':setAnimation(This, Argument1).


% GD_MODULE </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name13"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name13"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name15"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name15"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pBombTextNUM'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pBombTextNUM'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pBombTextNUM'}, 'TsUtil':getInstance()),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name15"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name15"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name6"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name6"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pBullet'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pBullet'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pBullet'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([])),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        erlang:get({erlang:get({This, 'stringUtil_pBullet'}), 'EMPTY_STRING'});
getAnimationFromIndex(This, Argument1) -&gt;
    'GDObject':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N67007) -&gt; (erlang:get({Target_N67007, '$class'})):compareTo(Target_N67007, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pBullet'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    'GDObject':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    'GDObject':setAnimation(This, Argument1).


% GD_MODULE </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name6"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name6"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name14"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name14"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pCount'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pCount'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pCount'}, 'TsUtil':getInstance()),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name14"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name14"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name0"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory

-module('</xsl:text><xsl:value-of select="$name0"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'stringUtil_pEnemy'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pEnemy'}, 'TsUtil':getInstance()),
    ok.


new(Jouter, Width, Height, Name, Type) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name, Type),
    This.

'$init'(This, Jouter, Width, Height, Name, Type) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, Type),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

reset(This) -&gt;
        (fun(Target_N66533) -&gt; (erlang:get({Target_N66533, '$class'})):reset(Target_N66533) end)(erlang:get({This, initialVariables})).


% GD_MODULE </xsl:text><xsl:value-of select="$name9"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name9"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pFire'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pFire'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pFire'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([])),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        erlang:get({erlang:get({This, 'stringUtil_pFire'}), 'EMPTY_STRING'});
getAnimationFromIndex(This, Argument1) -&gt;
    'GDObject':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N67007) -&gt; (erlang:get({Target_N67007, '$class'})):compareTo(Target_N67007, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pFire'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    'GDObject':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    'GDObject':setAnimation(This, Argument1).


% GD_MODULE </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name9"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name9"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name1"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name0"/><xsl:text>
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name1"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['</xsl:text><xsl:value-of select="$name0"/><xsl:text>']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('</xsl:text><xsl:value-of select="$name0"/><xsl:text>', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pInvader1'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pInvader1'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pInvader1'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([erlang:get({erlang:get({This, 'globals_pInvader1'}), 'INVADER'})])),
    ok.


new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':'$init'(This, Jouter, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}));
getAnimationFromIndex(This, Argument1) -&gt;
    '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N66998) -&gt; (erlang:get({Target_N66998, '$class'})):compareTo(Target_N66998, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pInvader1'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':setAnimation(This, Argument1).


% GD_MODULE </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name1"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name1"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name2"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name0"/><xsl:text>
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name2"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['</xsl:text><xsl:value-of select="$name0"/><xsl:text>']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('</xsl:text><xsl:value-of select="$name0"/><xsl:text>', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pInvader2'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pInvader2'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pInvader2'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([])),
    ok.


new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':'$init'(This, Jouter, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        erlang:get({erlang:get({This, 'stringUtil_pInvader2'}), 'EMPTY_STRING'});
getAnimationFromIndex(This, Argument1) -&gt;
    '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N66971) -&gt; (erlang:get({Target_N66971, '$class'})):compareTo(Target_N66971, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pInvader2'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':setAnimation(This, Argument1).


% GD_MODULE </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name2"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name2"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name3"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name0"/><xsl:text>
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name3"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['</xsl:text><xsl:value-of select="$name0"/><xsl:text>']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('</xsl:text><xsl:value-of select="$name0"/><xsl:text>', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pInvader3'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pInvader3'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pInvader3'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([])),
    ok.


new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':'$init'(This, Jouter, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        erlang:get({erlang:get({This, 'stringUtil_pInvader3'}), 'EMPTY_STRING'});
getAnimationFromIndex(This, Argument1) -&gt;
    '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N66971) -&gt; (erlang:get({Target_N66971, '$class'})):compareTo(Target_N66971, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pInvader3'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    '</xsl:text><xsl:value-of select="$name0"/><xsl:text>':setAnimation(This, Argument1).


% GD_MODULE </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name3"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name3"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name7"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name7"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pLeft'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pLeft'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pLeft'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([])),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        erlang:get({erlang:get({This, 'stringUtil_pLeft'}), 'EMPTY_STRING'});
getAnimationFromIndex(This, Argument1) -&gt;
    'GDObject':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N67007) -&gt; (erlang:get({Target_N67007, '$class'})):compareTo(Target_N67007, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pLeft'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    'GDObject':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    'GDObject':setAnimation(This, Argument1).


% GD_MODULE </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name7"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name7"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name8"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name8"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pRight'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pRight'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pRight'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([])),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        erlang:get({erlang:get({This, 'stringUtil_pRight'}), 'EMPTY_STRING'});
getAnimationFromIndex(This, Argument1) -&gt;
    'GDObject':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N67007) -&gt; (erlang:get({Target_N67007, '$class'})):compareTo(Target_N67007, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pRight'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    'GDObject':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    'GDObject':setAnimation(This, Argument1).


% GD_MODULE </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name8"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name8"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name11"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name11"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pScoreNUM'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pScoreNUM'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pScoreNUM'}, 'TsUtil':getInstance()),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name11"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name11"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name10"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name10"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pScoreTEXT'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pScoreTEXT'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pScoreTEXT'}, 'TsUtil':getInstance()),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name10"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name10"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name4"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name4"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pShip'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pShip'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pShip'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([erlang:get({erlang:get({This, 'globals_pShip'}), 'SHIP'})])),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}));
getAnimationFromIndex(This, Argument1) -&gt;
    'GDObject':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N67034) -&gt; (erlang:get({Target_N67034, '$class'})):compareTo(Target_N67034, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pShip'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    'GDObject':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    'GDObject':setAnimation(This, Argument1).


% GD_MODULE </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name4"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name4"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name12"/><xsl:text>
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name12"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pUFO'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pUFO'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pUFO'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([])),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        erlang:get({erlang:get({This, 'stringUtil_pUFO'}), 'EMPTY_STRING'});
getAnimationFromIndex(This, Argument1) -&gt;
    'GDObject':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N67007) -&gt; (erlang:get({Target_N67007, '$class'})):compareTo(Target_N67007, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pUFO'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    'GDObject':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    'GDObject':setAnimation(This, Argument1).


% GD_MODULE </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name12"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name12"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'StringUtil':getInstance()),
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'PointFactory':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory'}, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory':new(This)),
    ok.


getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This),
        (fun(Target_N67393) -&gt; (erlang:get({Target_N67393, '$class'})):putF(Target_N67393, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'START'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N67460) -&gt; (erlang:get({Target_N67460, '$class'})):putF(Target_N67460, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'END'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory'}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pBackground'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pBackground'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pBackground'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([])),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) -&gt;
        erlang:get({erlang:get({This, 'stringUtil_pBackground'}), 'EMPTY_STRING'});
getAnimationFromIndex(This, Argument1) -&gt;
    'GDObject':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) -&gt;
            case ((fun(Target_N67007) -&gt; (erlang:get({Target_N67007, '$class'})):compareTo(Target_N67007, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pBackground'})) =:= 0) of
                true -&gt;
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
getAnimation(This, Argument1) -&gt;
    'GDObject':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) -&gt;
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) -&gt;
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true -&gt;
                case (erlang:get({This, animation}) =/= Index) of
                    true -&gt;
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false -&gt;
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true -&gt;
                    throw({'$return', true});
                    false -&gt;
                    throw({'$return', false})
                end
                end;
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
setAnimation(This, Argument1) -&gt;
    'GDObject':setAnimation(This, Argument1).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name1"/><xsl:text>

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name3"/><xsl:text>
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name3"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pInstruction1'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pInstruction1'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pInstruction1'}, 'TsUtil':getInstance()),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name5"/><xsl:text>
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name5"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pInstruction1b'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pInstruction1b'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pInstruction1b'}, 'TsUtil':getInstance()),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name5"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name5"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name3"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name3"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name4"/><xsl:text>
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name4"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pInstruction2'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pInstruction2'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pInstruction2'}, 'TsUtil':getInstance()),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name4"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name4"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name2"/><xsl:text>
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

-module('</xsl:text><xsl:value-of select="$name2"/><xsl:text>').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObject', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pTitle'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pTitle'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pTitle'}, 'TsUtil':getInstance()),
    ok.


reset(This) -&gt;
        (fun(Target_N66421) -&gt; (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).


% GD_MODULE </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$name2"/><xsl:text>

-module('</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObjectFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDObjectFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, jouter, undefined),
    ok.


get(This, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) -&gt;
        '</xsl:text><xsl:value-of select="$name2"/><xsl:text>':new(erlang:get({This, jouter}), Width, Height, Name);
get(This, Argument1, Argument2, Argument3) -&gt;
    'GDObjectFactory':get(This, Argument1, Argument2, Argument3).

new(Jouter) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) -&gt;
    'GDObjectFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
