<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/game">
<xsl:text></xsl:text><xsl:choose><xsl:when test="$index=0"><xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil

-module('GD0SpecialAnimationExternalLayoutGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'globals_pGD0SpecialAnimationExternalLayoutGDNodes'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, layoutNameList}, 'BasicArrayListD':new()),
    erlang:put({This, layoutGDNodeList}, 'BasicArrayListD':new()),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD0SpecialAnimationExternalLayoutGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD0SpecialAnimationExternalLayoutGDNodes', instance), 'GD0SpecialAnimationExternalLayoutGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD0SpecialAnimationExternalLayoutGDNodes', instance)).

createSpecialAnimationImageResources(This) -&gt;
        try
        try
            throw({'$return', 'GD0SpecialAnimationImageResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N66244) -&gt; (erlang:get({Target_N66244, '$class'})):put(Target_N66244, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), "GD0SpecialAnimationImageResources"]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

createSpecialAnimationGDResources(This) -&gt;
        try
        try
            throw({'$return', 'GD0SpecialAnimationGDResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N66427) -&gt; (erlang:get({Target_N66427, '$class'})):put(Target_N66427, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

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
            (fun(Target_N66593) -&gt; (erlang:get({Target_N66593, '$class'})):putF(Target_N66593, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            ImageResources = (erlang:get({This, '$class'})):createSpecialAnimationImageResources(This),
            Resources = (erlang:get({This, '$class'})):createSpecialAnimationGDResources(This),
            (fun(Target_N66750) -&gt; (erlang:get({Target_N66750, '$class'})):init(Target_N66750, ImageResources, Resources) end)('GD0Game0ExternalLinkLayoutGDNode':getInstance()),
            (fun(Target_N66801) -&gt; (erlang:get({Target_N66801, '$class'})):add(Target_N66801, "</xsl:text><xsl:value-of select="externalLayouts[1]/name"/><xsl:text>") end)(erlang:get({This, layoutNameList})),
            (fun(Target_N66831) -&gt; (erlang:get({Target_N66831, '$class'})):add(Target_N66831, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationExternalLayoutGDNodes'}), '</xsl:text><xsl:value-of select="externalLayouts[1]/name"/><xsl:text>GDNode'})) end)(erlang:get({This, layoutGDNodeList})),
            (fun(Target_N66876) -&gt; (erlang:get({Target_N66876, '$class'})):init(Target_N66876, ImageResources, Resources) end)('GD0Game1ExternalLinkLayoutGDNode':getInstance()),
            (fun(Target_N66927) -&gt; (erlang:get({Target_N66927, '$class'})):add(Target_N66927, "</xsl:text><xsl:value-of select="externalLayouts[2]/name"/><xsl:text>") end)(erlang:get({This, layoutNameList})),
            (fun(Target_N66957) -&gt; (erlang:get({Target_N66957, '$class'})):add(Target_N66957, erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationExternalLayoutGDNodes'}), '</xsl:text><xsl:value-of select="externalLayouts[2]/name"/><xsl:text>GDNode'})) end)(erlang:get({This, layoutGDNodeList})),
            (fun(Target_N67002) -&gt; (erlang:get({Target_N67002, '$class'})):putF(Target_N67002, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N67081) -&gt; (erlang:get({Target_N67081, '$class'})):put(Target_N67081, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

</xsl:text></xsl:when><xsl:otherwise><xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil

-module('GD1SpecialAnimationExternalLayoutGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'globals_pGD1SpecialAnimationExternalLayoutGDNodes'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, layoutNameList}, 'BasicArrayListD':new()),
    erlang:put({This, layoutGDNodeList}, 'BasicArrayListD':new()),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD1SpecialAnimationExternalLayoutGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD1SpecialAnimationExternalLayoutGDNodes', instance), 'GD1SpecialAnimationExternalLayoutGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD1SpecialAnimationExternalLayoutGDNodes', instance)).

createSpecialAnimationImageResources(This) -&gt;
        try
        try
            throw({'$return', 'GD1SpecialAnimationImageResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N66244) -&gt; (erlang:get({Target_N66244, '$class'})):put(Target_N66244, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), "GD1SpecialAnimationImageResources"]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

createSpecialAnimationGDResources(This) -&gt;
        try
        try
            throw({'$return', 'GD1SpecialAnimationGDResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N66427) -&gt; (erlang:get({Target_N66427, '$class'})):put(Target_N66427, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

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
            (fun(Target_N66593) -&gt; (erlang:get({Target_N66593, '$class'})):putF(Target_N66593, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            ImageResources = (erlang:get({This, '$class'})):createSpecialAnimationImageResources(This),
            Resources = (erlang:get({This, '$class'})):createSpecialAnimationGDResources(This),
            (fun(Target_N66750) -&gt; (erlang:get({Target_N66750, '$class'})):putF(Target_N66750, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N66829) -&gt; (erlang:get({Target_N66829, '$class'})):put(Target_N66829, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

</xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text>
</xsl:template></xsl:stylesheet>
