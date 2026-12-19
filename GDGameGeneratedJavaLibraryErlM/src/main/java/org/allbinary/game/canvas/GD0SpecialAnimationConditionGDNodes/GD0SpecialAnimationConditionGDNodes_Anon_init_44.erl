%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDNodes
% import org.allbinary.game.layout.GDNodeUtil
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.screen.DisplayPointScalar
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.thread.NullRunnable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.thread.ABRunnable
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationGDResources

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_44').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'resources_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'EVENT_AS_STRING_20722_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_20727_pGD0SpecialAnimationConditionGDNodes_Anon_init_44', undefined),
    ok.


new(Jarg0) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) ->
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, 'GameTickTimeDelayHelperFactory':getInstance()),
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'resources_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, 'GD0SpecialAnimationGDResources':getInstance()),
        erlang:put({This, 'EVENT_AS_STRING_20722_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable="),
        erlang:put({This, 'CONDITION_AS_STRING_20727_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}, "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,").

% throws Exception
process(This) ->
        try
        'GDNode':processStats(This),
        erlang:put({erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}), 'UFOTimerTimeDelayHelper'}), delay}, ((1000 * 15))),
        case (fun(Target_N68150) -> (erlang:get({Target_N68150, '$class'})):isTime(Target_N68150, erlang:get({erlang:get({This, 'gameTickTimeDelayHelper_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}), startTime})) end)(erlang:get({erlang:get({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'}), 'UFOTimerTimeDelayHelper'})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68424', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68435 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68424', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68447 -> erlang:put({local, ?MODULE, 'N68424', gameLayerArray}, OutArray_N68447), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68447) end, OutArrayCall_N68435 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68500) -> (erlang:get({Target_N68500, '$class'})):put(Target_N68500, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'CONDITION_AS_STRING_20727_pGD0SpecialAnimationConditionGDNodes_Anon_init_44'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) ->
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) ->
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) ->
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) ->
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


