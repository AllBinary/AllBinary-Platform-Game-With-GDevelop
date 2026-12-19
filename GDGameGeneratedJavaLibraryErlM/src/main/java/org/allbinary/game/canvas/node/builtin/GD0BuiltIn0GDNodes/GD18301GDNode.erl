% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

-module('GD18301GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD18301GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD18301GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD18301GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD18301GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD18301GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_18301_pGD18301GDNode'}, "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 18301),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18306'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18324'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18338'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):process(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18350'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N67268) -> (erlang:get({Target_N67268, '$class'})):process(Target_N67268) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18362'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67408) -> (erlang:get({Target_N67408, '$class'})):processIndex(Target_N67408, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18306'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67477) -> (erlang:get({Target_N67477, '$class'})):processIndex(Target_N67477, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18324'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N67546) -> (erlang:get({Target_N67546, '$class'})):processIndex(Target_N67546, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18338'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N67615) -> (erlang:get({Target_N67615, '$class'})):processIndex(Target_N67615, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18350'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N67684) -> (erlang:get({Target_N67684, '$class'})):processIndex(Target_N67684, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18362'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67865) -> (erlang:get({Target_N67865, '$class'})):processMotion(Target_N67865, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18306'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67942) -> (erlang:get({Target_N67942, '$class'})):processMotion(Target_N67942, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18324'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N68019) -> (erlang:get({Target_N68019, '$class'})):processMotion(Target_N68019, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18338'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N68096) -> (erlang:get({Target_N68096, '$class'})):processMotion(Target_N68096, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18350'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N68173) -> (erlang:get({Target_N68173, '$class'})):processMotion(Target_N68173, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18362'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68364 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68376 -> erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68376), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68376) end, OutArrayCall_N68364 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68390 = (fun(Target_N68390) -> (erlang:get({Target_N68390, '$class'})):processGD(Target_N68390, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18306'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68441 -> erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68441), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68441) end, OutArrayCall_N68390 end of
            true ->
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68459 = (fun(Target_N68459) -> (erlang:get({Target_N68459, '$class'})):processGD(Target_N68459, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18324'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68510 -> erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68510), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68510) end, OutArrayCall_N68459 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68528 = (fun(Target_N68528) -> (erlang:get({Target_N68528, '$class'})):processGD(Target_N68528, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18338'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68579 -> erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68579), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68579) end, OutArrayCall_N68528 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68597 = (fun(Target_N68597) -> (erlang:get({Target_N68597, '$class'})):processGD(Target_N68597, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18350'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68648 -> erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68648), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68648) end, OutArrayCall_N68597 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68666 = (fun(Target_N68666) -> (erlang:get({Target_N68666, '$class'})):processGD(Target_N68666, erlang:get({local, ?MODULE, 'N68353', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18362'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68717 -> erlang:put({local, ?MODULE, 'N68353', gameLayerArray}, OutArray_N68717), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68717) end, OutArrayCall_N68666 end;
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68845) -> (erlang:get({Target_N68845, '$class'})):processReleased(Target_N68845) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18306'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68903) -> (erlang:get({Target_N68903, '$class'})):processReleased(Target_N68903) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18324'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N68961) -> (erlang:get({Target_N68961, '$class'})):processReleased(Target_N68961) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18338'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N69019) -> (erlang:get({Target_N69019, '$class'})):processReleased(Target_N69019) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18350'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            (fun(Target_N69077) -> (erlang:get({Target_N69077, '$class'})):processReleased(Target_N69077) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), 'NODE_18362'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18301GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


