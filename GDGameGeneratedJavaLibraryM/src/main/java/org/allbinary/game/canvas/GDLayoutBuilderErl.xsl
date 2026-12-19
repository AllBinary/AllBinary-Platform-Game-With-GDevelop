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
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.input.GameInputProcessorUtil
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDNodeStats
% import org.allbinary.game.layout.GDInitialVariables
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name1"/><xsl:text>MotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.thread.NullRunnable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
% import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
% import org.allbinary.game.canvas.GDGlobalsGDResources
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'PointFactory':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'objectStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDObjectStrings':getInstance()),
    erlang:put({This, 'gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDNodeStatsFactory':getInstance()),
    erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdGlobalsObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDGlobalsGDObjectsFactory':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory':getInstance()),
    ok.


createSpecialAnimationImageResources(This) -&gt;
        try
        try
            throw({'$return', 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68508) -&gt; (erlang:get({Target_N68508, '$class'})):put(Target_N68508, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

createSpecialAnimationTouchImageResources(This) -&gt;
        try
        try
            throw({'$return', 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68691) -&gt; (erlang:get({Target_N68691, '$class'})):put(Target_N68691, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources"]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

createSpecialAnimationGDResources(This) -&gt;
        try
        try
            throw({'$return', 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68874) -&gt; (erlang:get({Target_N68874, '$class'})):put(Target_N68874, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

createGlobalSpecialAnimationImageResources(This) -&gt;
        try
        try
            throw({'$return', 'GDGlobalSpecialAnimationImageResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N69048) -&gt; (erlang:get({Target_N69048, '$class'})):put(Target_N69048, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), "GDGlobalSpecialAnimationImageResources"]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

createGlobalsSpecialAnimationGDResources(This) -&gt;
        try
        try
            throw({'$return', 'GDGlobalsGDResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N69231) -&gt; (erlang:get({Target_N69231, '$class'})):put(Target_N69231, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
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
        Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
        ScaleLayout = 1,
        ScaleTouchButtons = 1.0,
        (fun(Target_N69519) -&gt; (erlang:get({Target_N69519, '$class'})):putF(Target_N69519, (fun(Target_N69539) -&gt; (erlang:get({Target_N69539, '$class'})):toString(Target_N69539) end)((fun(Target_N69546) -&gt; (erlang:get({Target_N69546, '$class'})):appendfloat(Target_N69546, Scale) end)((fun(Target_N69553) -&gt; (erlang:get({Target_N69553, '$class'})):append(Target_N69553, ":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ") end)((fun(Target_N69560) -&gt; (erlang:get({Target_N69560, '$class'})):append(Target_N69560, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new())))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        ok % Java nested type MouseBaseMotionGestureEventListener: move it to its own module
,
        erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), eventListenerInterfaceLastPoint}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener':new()),
        erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), lastPointGDNode}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1':new((-14489))),
        erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2':new((-19564))),
        erlang:put({local, ?MODULE, 'N69354', externalEventNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69354', externalLayoutNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69354', externalActionNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69354', externalConditionNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69354', externalOtherEventNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69354', externalObjectEventNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69354', actionNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69354', conditionNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69354', otherEventNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69354', objectEventNodes}, undefined),
        NodeArray = erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), nodeArray}),
        Size = array:size(NodeArray),
        GlobalImageResources = (erlang:get({This, '$class'})):createGlobalSpecialAnimationImageResources(This),
        ImageResources = (erlang:get({This, '$class'})):createSpecialAnimationImageResources(This),
        TouchImageResources = (erlang:get({This, '$class'})):createSpecialAnimationTouchImageResources(This),
        GlobalResources = (erlang:get({This, '$class'})):createGlobalsSpecialAnimationGDResources(This),
        Resources = (erlang:get({This, '$class'})):createSpecialAnimationGDResources(This),
        erlang:put({local, ?MODULE, 'N69354', externalEventNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69354', externalLayoutNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69354', externalActionNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69354', externalConditionNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69354', externalOtherEventNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69354', externalObjectEventNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69354', actionNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69354', conditionNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69354', otherEventNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69354', objectEventNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes':getInstance()),
        try
            (fun(Target_N71410) -&gt; (erlang:get({Target_N71410, '$class'})):init(Target_N71410, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance':getInstance()),
            (fun(Target_N71461) -&gt; (erlang:get({Target_N71461, '$class'})):init(Target_N71461, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance':getInstance()),
            (fun(Target_N71512) -&gt; (erlang:get({Target_N71512, '$class'})):init(Target_N71512, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance':getInstance()),
            (fun(Target_N71563) -&gt; (erlang:get({Target_N71563, '$class'})):init(Target_N71563, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance':getInstance()),
            (fun(Target_N71614) -&gt; (erlang:get({Target_N71614, '$class'})):init(Target_N71614, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance':getInstance()),
            (fun(Target_N71665) -&gt; (erlang:get({Target_N71665, '$class'})):init(Target_N71665, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance':getInstance()),
            (fun(Target_N71716) -&gt; (erlang:get({Target_N71716, '$class'})):init(Target_N71716, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance':getInstance()),
            (fun(Target_N71767) -&gt; (erlang:get({Target_N71767, '$class'})):init(Target_N71767, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance':getInstance()),
            (fun(Target_N71818) -&gt; (erlang:get({Target_N71818, '$class'})):init(Target_N71818, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N71885) -&gt; (erlang:get({Target_N71885, '$class'})):put(Target_N71885, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        (erlang:get({This, '$class'})):build(This),
        (fun(Target_N71997) -&gt; (erlang:get({Target_N71997, '$class'})):putF(Target_N71997, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

build(This) -&gt;
        try
            (fun(Target_N72094) -&gt; (erlang:get({Target_N72094, '$class'})):putF(Target_N72094, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
            Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
            ScaleLayout = 1,
            ScaleTouchButtons = 1.0,
            TempGameLayerUtil = 'TempGameLayerUtil':getInstance(),
            (fun(Target_N72345) -&gt; (erlang:get({Target_N72345, '$class'})):process(Target_N72345) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), nodeArray}))),
            NodeList19171 = 'BasicArrayListD':new(),
            NodeList20149 = 'BasicArrayListD':new(),
            NodeList20263 = 'BasicArrayListD':new(),
            NodeList20359 = 'BasicArrayListD':new(),
            NodeList20608 = 'BasicArrayListD':new(),
            NodeList20882 = 'BasicArrayListD':new(),
            (fun(Target_N72703) -&gt; (erlang:get({Target_N72703, '$class'})):process(Target_N72703) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[465]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), nodeArray}))),
            (fun(Target_N72761) -&gt; (erlang:get({Target_N72761, '$class'})):process(Target_N72761) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[473]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), nodeArray}))),
            (fun(Target_N72819) -&gt; (erlang:get({Target_N72819, '$class'})):process(Target_N72819) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[481]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), nodeArray}))),
            case (array:get(0, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), anyKeyProcessorArray})) =:= undefined) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), anyKeyProcessorArray}, array:set(0, 'GameInputProcessor':getInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), anyKeyProcessorArray})));
                false -&gt; ok
            end,
            'GameInputProcessorUtil':init(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), inputProcessorArray})),
            'GameInputProcessorUtil':init(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), unmappedInputProcessorArray})),
            (fun(Target_N73063) -&gt; (erlang:get({Target_N73063, '$class'})):putF(Target_N73063, "DepartScene - completed newCanvas is now false", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
            erlang:put({erlang:get({This, 'gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), newCanvas}, false),
            erlang:put({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), eventListenerInterfaceLastPoint}), initialized}, true)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N73203) -&gt; (erlang:get({Target_N73203, '$class'})):put(Target_N73203, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N73300) -&gt; (erlang:get({Target_N73300, '$class'})):putF(Target_N73300, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})).



% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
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
% import org.allbinary.game.input.GameInputProcessorUtil
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDNodeStats
% import org.allbinary.game.layout.GDInitialVariables
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name1"/><xsl:text>MotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.thread.NullRunnable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1'}, 'TouchMotionGestureFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1'}, 'GDGameGlobals':getInstance()).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        true.


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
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
% import org.allbinary.game.input.GameInputProcessorUtil
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDNodeStats
% import org.allbinary.game.layout.GDInitialVariables
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name1"/><xsl:text>MotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.thread.NullRunnable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}, 'GDGameGlobals':getInstance()).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        (fun(Target_N67335) -&gt; (erlang:get({Target_N67335, '$class'})):processMotion(Target_N67335, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}), nodeArray}))).

% throws Exception
processReleased(This) -&gt;
        (fun(Target_N67495) -&gt; (erlang:get({Target_N67495, '$class'})):processReleased(Target_N67495) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}), nodeArray}))).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener
-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDMotionGestureEventListener']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDMotionGestureEventListener', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'gameGlobalsFactory_pMouseBaseMotionGestureEventListener'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'globals_pMouseBaseMotionGestureEventListener'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    ok.

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    'GDMotionGestureEventListener':'$init'(This),
    init_fields(This).

        
onMotionGestureEvent(This, MotionGestureEvent) -&gt;
                try
                try
                    case (not erlang:get({This, initialized})) of
                        true -&gt;
                        throw({'$return', ok});
                        false -&gt; ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobalsFactory_pMouseBaseMotionGestureEventListener'}), point}, (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent)),
                    (fun(Target_N69828) -&gt; (erlang:get({Target_N69828, '$class'})):add(Target_N69828, MotionGestureEvent) end)(array:get(erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), inUseMotionEventListIndex}), erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), motionEventListOfList})))
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
                    LogUtil = 'LogUtil':getInstance(),
                    CommonStrings = 'CommonStrings':getInstance(),
                    (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'PROCESS'}), E)
                end
                catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.
        
onScrolledMotionGestureEvent(This, MotionGestureEvent) -&gt;
                (fun(Target_N70156) -&gt; (erlang:get({Target_N70156, '$class'})):add(Target_N70156, MotionGestureEvent) end)(array:get(erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), inUseScrollingMotionEventListIndex}), erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), scrollingMotionEventListOfList}))).
</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>%objectsGroupsAsString=,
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
% import org.allbinary.game.input.GameInputProcessorUtil
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDInitialVariables
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.thread.NullRunnable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
% import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
% import org.allbinary.game.canvas.GDGlobalsGDResources
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'PointFactory':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'objectStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDObjectStrings':getInstance()),
    erlang:put({This, 'gdNodeStatsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDNodeStatsFactory':getInstance()),
    erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdGlobalsObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GDGlobalsGDObjectsFactory':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory':getInstance()),
    ok.


createSpecialAnimationImageResources(This) -&gt;
        try
        try
            throw({'$return', 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68432) -&gt; (erlang:get({Target_N68432, '$class'})):put(Target_N68432, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

createSpecialAnimationTouchImageResources(This) -&gt;
        try
        try
            throw({'$return', 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68615) -&gt; (erlang:get({Target_N68615, '$class'})):put(Target_N68615, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources"]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

createSpecialAnimationGDResources(This) -&gt;
        try
        try
            throw({'$return', 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68798) -&gt; (erlang:get({Target_N68798, '$class'})):put(Target_N68798, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

createGlobalSpecialAnimationImageResources(This) -&gt;
        try
        try
            throw({'$return', 'GDGlobalSpecialAnimationImageResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68972) -&gt; (erlang:get({Target_N68972, '$class'})):put(Target_N68972, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), "GDGlobalSpecialAnimationImageResources"]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        undefined
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

createGlobalsSpecialAnimationGDResources(This) -&gt;
        try
        try
            throw({'$return', 'GDGlobalsGDResources':getInstanceOrCreate()})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N69155) -&gt; (erlang:get({Target_N69155, '$class'})):put(Target_N69155, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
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
        Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
        ScaleLayout = 1,
        ScaleTouchButtons = (fun(Target_N69424) -&gt; (erlang:get({Target_N69424, '$class'})):getGameScale(Target_N69424, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
        (fun(Target_N69478) -&gt; (erlang:get({Target_N69478, '$class'})):putF(Target_N69478, (fun(Target_N69498) -&gt; (erlang:get({Target_N69498, '$class'})):toString(Target_N69498) end)((fun(Target_N69505) -&gt; (erlang:get({Target_N69505, '$class'})):appendfloat(Target_N69505, Scale) end)((fun(Target_N69512) -&gt; (erlang:get({Target_N69512, '$class'})):append(Target_N69512, ":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ") end)((fun(Target_N69519) -&gt; (erlang:get({Target_N69519, '$class'})):append(Target_N69519, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new())))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        ok % Java nested type MouseBaseMotionGestureEventListener: move it to its own module
,
        erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), eventListenerInterfaceLastPoint}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener':new()),
        erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), lastPointGDNode}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1':new((-21310))),
        erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2':new((-22392))),
        erlang:put({local, ?MODULE, 'N69278', externalEventNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69278', externalLayoutNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69278', externalActionNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69278', externalConditionNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69278', externalOtherEventNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69278', externalObjectEventNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69278', actionNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69278', conditionNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69278', otherEventNodes}, undefined),
        erlang:put({local, ?MODULE, 'N69278', objectEventNodes}, undefined),
        NodeArray = erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), nodeArray}),
        Size = array:size(NodeArray),
        GlobalImageResources = (erlang:get({This, '$class'})):createGlobalSpecialAnimationImageResources(This),
        ImageResources = (erlang:get({This, '$class'})):createSpecialAnimationImageResources(This),
        TouchImageResources = (erlang:get({This, '$class'})):createSpecialAnimationTouchImageResources(This),
        GlobalResources = (erlang:get({This, '$class'})):createGlobalsSpecialAnimationGDResources(This),
        Resources = (erlang:get({This, '$class'})):createSpecialAnimationGDResources(This),
        erlang:put({local, ?MODULE, 'N69278', externalEventNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69278', externalLayoutNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69278', externalActionNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69278', externalConditionNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69278', externalOtherEventNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69278', externalObjectEventNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69278', actionNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69278', conditionNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69278', otherEventNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes':getInstance()),
        erlang:put({local, ?MODULE, 'N69278', objectEventNodes}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes':getInstance()),
        try
            (fun(Target_N71369) -&gt; (erlang:get({Target_N71369, '$class'})):init(Target_N71369, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance':getInstance()),
            (fun(Target_N71420) -&gt; (erlang:get({Target_N71420, '$class'})):init(Target_N71420, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance':getInstance()),
            (fun(Target_N71471) -&gt; (erlang:get({Target_N71471, '$class'})):init(Target_N71471, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance':getInstance()),
            (fun(Target_N71522) -&gt; (erlang:get({Target_N71522, '$class'})):init(Target_N71522, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance':getInstance()),
            (fun(Target_N71573) -&gt; (erlang:get({Target_N71573, '$class'})):init(Target_N71573, ImageResources, Resources) end)('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N71640) -&gt; (erlang:get({Target_N71640, '$class'})):put(Target_N71640, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        (erlang:get({This, '$class'})):build(This),
        (fun(Target_N71752) -&gt; (erlang:get({Target_N71752, '$class'})):putF(Target_N71752, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

build(This) -&gt;
        try
            (fun(Target_N71849) -&gt; (erlang:get({Target_N71849, '$class'})):putF(Target_N71849, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
            Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
            ScaleLayout = 1,
            ScaleTouchButtons = (fun(Target_N72027) -&gt; (erlang:get({Target_N72027, '$class'})):getGameScale(Target_N72027, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
            TempGameLayerUtil = 'TempGameLayerUtil':getInstance(),
            (fun(Target_N72135) -&gt; (erlang:get({Target_N72135, '$class'})):process(Target_N72135) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), nodeArray}))),
            (fun(Target_N72193) -&gt; (erlang:get({Target_N72193, '$class'})):process(Target_N72193) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[717]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), nodeArray}))),
            case (array:get(0, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), anyKeyProcessorArray})) =:= undefined) of
                true -&gt;
                erlang:put({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), anyKeyProcessorArray}, array:set(0, 'GameInputProcessor':getInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), anyKeyProcessorArray})));
                false -&gt; ok
            end,
            'GameInputProcessorUtil':init(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), inputProcessorArray})),
            'GameInputProcessorUtil':init(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), unmappedInputProcessorArray})),
            (fun(Target_N72437) -&gt; (erlang:get({Target_N72437, '$class'})):putF(Target_N72437, "DepartScene - completed newCanvas is now false", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
            erlang:put({erlang:get({This, 'gameGlobalsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), newCanvas}, false),
            erlang:put({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder'}), eventListenerInterfaceLastPoint}), initialized}, true)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N72577) -&gt; (erlang:get({Target_N72577, '$class'})):put(Target_N72577, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N72674) -&gt; (erlang:get({Target_N72674, '$class'})):putF(Target_N72674, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})).



% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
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
% import org.allbinary.game.input.GameInputProcessorUtil
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDInitialVariables
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.thread.NullRunnable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1'}, 'TouchMotionGestureFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_1'}, 'GDGameGlobals':getInstance()).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        true.


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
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
% import org.allbinary.game.input.GameInputProcessorUtil
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDInitialVariables
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.thread.NullRunnable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
% import org.allbinary.game.canvas.GDGameGlobals

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDNode', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2', undefined),
    ok.


new(Jarg0) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) -&gt;
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}, 'GDGameGlobals':getInstance()).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) -&gt;
        (fun(Target_N67335) -&gt; (erlang:get({Target_N67335, '$class'})):processMotion(Target_N67335, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}), nodeArray}))).

% throws Exception
processReleased(This) -&gt;
        (fun(Target_N67495) -&gt; (erlang:get({Target_N67495, '$class'})):processReleased(Target_N67495) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}), 'NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_Anon_init_2'}), nodeArray}))).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener
-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDMotionGestureEventListener']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDMotionGestureEventListener', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'gameGlobalsFactory_pMouseBaseMotionGestureEventListener'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'globals_pMouseBaseMotionGestureEventListener'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    ok.

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    'GDMotionGestureEventListener':'$init'(This),
    init_fields(This).

        
onMotionGestureEvent(This, MotionGestureEvent) -&gt;
                try
                try
                    case (not erlang:get({This, initialized})) of
                        true -&gt;
                        throw({'$return', ok});
                        false -&gt; ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobalsFactory_pMouseBaseMotionGestureEventListener'}), point}, (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent)),
                    (fun(Target_N69828) -&gt; (erlang:get({Target_N69828, '$class'})):add(Target_N69828, MotionGestureEvent) end)(array:get(erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), inUseMotionEventListIndex}), erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), motionEventListOfList})))
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
                    LogUtil = 'LogUtil':getInstance(),
                    CommonStrings = 'CommonStrings':getInstance(),
                    (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'PROCESS'}), E)
                end
                catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.
        
onScrolledMotionGestureEvent(This, MotionGestureEvent) -&gt;
                (fun(Target_N70156) -&gt; (erlang:get({Target_N70156, '$class'})):add(Target_N70156, MotionGestureEvent) end)(array:get(erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), inUseScrollingMotionEventListIndex}), erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), scrollingMotionEventListOfList}))).
</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
