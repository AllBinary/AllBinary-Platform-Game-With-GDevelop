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

-module('GD0SpecialAnimationConditionGDNodes_Anon_init_10').
-allbinary_package('org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_10', undefined),
    allbinary_java:init_field(This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10', undefined),
    allbinary_java:init_field(This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10', undefined),
    allbinary_java:init_field(This, 'CONDITION_AS_STRING_18615_pGD0SpecialAnimationConditionGDNodes_Anon_init_10', undefined),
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
        erlang:put({This, 'gdUtil_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}, 'GDUtil':getInstance()),
        erlang:put({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}, 'GDGameGlobals':getInstance()),
        erlang:put({This, 'globals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}, 'GD0SpecialAnimationGlobals':getInstance()),
        erlang:put({This, 'CONDITION_AS_STRING_18615_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}, "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=").

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        erlang:put({local, ?MODULE, 'N67872', result}, true),
        case (not (fun(Target_N67929) -> (erlang:get({Target_N67929, '$class'})):process(Target_N67929) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18617'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray})))) of
            true ->
            erlang:put({local, ?MODULE, 'N67872', result}, false);
            false -> ok
        end,
        case (not (fun(Target_N68020) -> (erlang:get({Target_N68020, '$class'})):process(Target_N68020) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18635'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray})))) of
            true ->
            erlang:put({local, ?MODULE, 'N67872', result}, false);
            false -> ok
        end,
        case erlang:get({local, ?MODULE, 'N67872', result}) of
            true ->
            (erlang:get({This, '$class'})):processSub(This);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67872', result}).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        erlang:put({local, ?MODULE, 'N68193', result}, true),
        case (not (fun(Target_N68261) -> (erlang:get({Target_N68261, '$class'})):processMotion(Target_N68261, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18617'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray})))) of
            true ->
            erlang:put({local, ?MODULE, 'N68193', result}, false);
            false -> ok
        end,
        case (not (fun(Target_N68371) -> (erlang:get({Target_N68371, '$class'})):processMotion(Target_N68371, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18635'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray})))) of
            true ->
            erlang:put({local, ?MODULE, 'N68193', result}, false);
            false -> ok
        end,
        case erlang:get({local, ?MODULE, 'N68193', result}) of
            true ->
            (erlang:get({This, '$class'})):processMotionSub(This, MotionGestureEvent, LastMotionGestureInput);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N68193', result}).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68640 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68652 -> erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68652), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68652) end, OutArrayCall_N68640 end,
        erlang:put({local, ?MODULE, 'N68629', result}, true),
        case (not begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68697 = (fun(Target_N68697) -> (erlang:get({Target_N68697, '$class'})):processGD(Target_N68697, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18617'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68748 -> erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68748), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68748) end, OutArrayCall_N68697 end) of
            true ->
            erlang:put({local, ?MODULE, 'N68629', result}, false);
            false -> ok
        end,
        case (not begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68799 = (fun(Target_N68799) -> (erlang:get({Target_N68799, '$class'})):processGD(Target_N68799, erlang:get({local, ?MODULE, 'N68629', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18635'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68850 -> erlang:put({local, ?MODULE, 'N68629', gameLayerArray}, OutArray_N68850), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68850) end, OutArrayCall_N68799 end) of
            true ->
            erlang:put({local, ?MODULE, 'N68629', result}, false);
            false -> ok
        end,
        case erlang:get({local, ?MODULE, 'N68629', result}) of
            true ->
            (erlang:get({This, '$class'})):processArraySub(This, erlang:get({local, ?MODULE, 'N68629', gameLayerArray}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N68629', result});
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processSub(This) ->
        (fun(Target_N69033) -> (erlang:get({Target_N69033, '$class'})):processCreate(Target_N69033) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18660'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))),
        (fun(Target_N69091) -> (erlang:get({Target_N69091, '$class'})):process(Target_N69091) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18682'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))),
        (fun(Target_N69149) -> (erlang:get({Target_N69149, '$class'})):processEnd(Target_N69149) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18660'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))).

% throws Exception
processMotionSub(This, MotionGestureEvent, LastMotionGestureInput) ->
        (fun(Target_N69253) -> (erlang:get({Target_N69253, '$class'})):processCreate(Target_N69253) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18660'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))),
        (fun(Target_N69311) -> (erlang:get({Target_N69311, '$class'})):processMotion(Target_N69311, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18682'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))),
        (fun(Target_N69388) -> (erlang:get({Target_N69388, '$class'})):processEnd(Target_N69388) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18660'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))).

% throws Exception
processArraySub(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N69532', gameLayerArray}, GameLayerArray),
        (fun(Target_N69543) -> (erlang:get({Target_N69543, '$class'})):processGD(Target_N69543, erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18660'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))),
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69623 = (fun(Target_N69623) -> (erlang:get({Target_N69623, '$class'})):processGD(Target_N69623, erlang:get({local, ?MODULE, 'N69532', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18682'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N69674 -> erlang:put({local, ?MODULE, 'N69532', gameLayerArray}, OutArray_N69674), erlang:put({'$out_array', 'processArraySub', 1, 1}, OutArray_N69674) end, OutArrayCall_N69623 end,
        (fun(Target_N69692) -> (erlang:get({Target_N69692, '$class'})):processEnd(Target_N69692) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), 'NODE_18660'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationConditionGDNodes_Anon_init_10'}), nodeArray})));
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


