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

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_49').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_49', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_21177_pGD0SpecialAnimationConditionGDNodes_Anon_init_49', undefined),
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
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_21177_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}, "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=").

% throws Exception
process(This) ->
        try
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67872', result}, false),
        case (fun(Target_N67929) -> (erlang:get({Target_N67929, '$class'})):process(Target_N67929) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_21179'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))) of
            true ->
            erlang:put({local, ?MODULE, 'N67872', result}, true);
            false -> ok
        end,
        case erlang:get({local, ?MODULE, 'N67872', result}) of
            true ->
            (erlang:get({This, '$class'})):processSub(This),
            throw({'$return', erlang:get({local, ?MODULE, 'N67872', result})});
            false -> ok
        end,
        case (fun(Target_N68061) -> (erlang:get({Target_N68061, '$class'})):process(Target_N68061) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_21198'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))) of
            true ->
            erlang:put({local, ?MODULE, 'N67872', result}, true);
            false -> ok
        end,
        case erlang:get({local, ?MODULE, 'N67872', result}) of
            true ->
            (erlang:get({This, '$class'})):processSub(This),
            throw({'$return', erlang:get({local, ?MODULE, 'N67872', result})});
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67872', result})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        try
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N68282) -> (erlang:get({Target_N68282, '$class'})):processMotion(Target_N68282, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_21179'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))) of
            true ->
            (erlang:get({This, '$class'})):processMotionSub(This, MotionGestureEvent, LastMotionGestureInput),
            throw({'$return', true});
            false -> ok
        end,
        case (fun(Target_N68408) -> (erlang:get({Target_N68408, '$class'})):processMotion(Target_N68408, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_21198'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))) of
            true ->
            (erlang:get({This, '$class'})):processMotionSub(This, MotionGestureEvent, LastMotionGestureInput),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68640 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68652 -> erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68652), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68652) end, OutArrayCall_N68640 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68666 = (fun(Target_N68666) -> (erlang:get({Target_N68666, '$class'})):processGD(Target_N68666, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_21179'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68717 -> erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68717), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68717) end, OutArrayCall_N68666 end of
            true ->
            (erlang:get({This, '$class'})):processArraySub(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})),
            throw({'$return', true});
            false -> ok
        end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68776 = (fun(Target_N68776) -> (erlang:get({Target_N68776, '$class'})):processGD(Target_N68776, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_21198'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68827 -> erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68827), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68827) end, OutArrayCall_N68776 end of
            true ->
            (erlang:get({This, '$class'})):processArraySub(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processSub(This) ->
        (fun(Target_N68973) -> (erlang:get({Target_N68973, '$class'})):process(Target_N68973) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_21224'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))).

% throws Exception
processMotionSub(This, MotionGestureEvent, LastMotionGestureInput) ->
        (fun(Target_N69077) -> (erlang:get({Target_N69077, '$class'})):processMotion(Target_N69077, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_21224'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))).

% throws Exception
processArraySub(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N69240', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69251 = (fun(Target_N69251) -> (erlang:get({Target_N69251, '$class'})):processGD(Target_N69251, erlang:get({local, ?MODULE, 'N69240', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), 'NODE_21224'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_49'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N69302 -> erlang:put({local, ?MODULE, 'N69240', gameLayerArray}, OutArray_N69302), erlang:put({'$out_array', 'processArraySub', 1, 1}, OutArray_N69302) end, OutArrayCall_N69251 end;
processArraySub(This, Argument1) ->
    'GDNode':processArraySub(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) ->
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) ->
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) ->
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) ->
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


