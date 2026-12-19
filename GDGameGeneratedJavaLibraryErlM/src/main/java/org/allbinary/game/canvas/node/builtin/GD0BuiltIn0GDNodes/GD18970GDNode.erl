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

-module('GD18970GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD18970GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD18970GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD18970GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD18970GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD18970GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_18970_pGD18970GDNode'}, "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 18970),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_18975'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_18993'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))),
            (fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_19011'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))),
            (fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):process(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_19029'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67350) -> (erlang:get({Target_N67350, '$class'})):processIndex(Target_N67350, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_18975'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67419) -> (erlang:get({Target_N67419, '$class'})):processIndex(Target_N67419, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_18993'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))),
            (fun(Target_N67488) -> (erlang:get({Target_N67488, '$class'})):processIndex(Target_N67488, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_19011'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))),
            (fun(Target_N67557) -> (erlang:get({Target_N67557, '$class'})):processIndex(Target_N67557, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_19029'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67738) -> (erlang:get({Target_N67738, '$class'})):processMotion(Target_N67738, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_18975'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67815) -> (erlang:get({Target_N67815, '$class'})):processMotion(Target_N67815, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_18993'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))),
            (fun(Target_N67892) -> (erlang:get({Target_N67892, '$class'})):processMotion(Target_N67892, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_19011'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))),
            (fun(Target_N67969) -> (erlang:get({Target_N67969, '$class'})):processMotion(Target_N67969, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_19029'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68160 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68149', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68172 -> erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, OutArray_N68172), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68172) end, OutArrayCall_N68160 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68186 = (fun(Target_N68186) -> (erlang:get({Target_N68186, '$class'})):processGD(Target_N68186, erlang:get({local, ?MODULE, 'N68149', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_18975'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68237 -> erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, OutArray_N68237), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68237) end, OutArrayCall_N68186 end of
            true ->
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68255 = (fun(Target_N68255) -> (erlang:get({Target_N68255, '$class'})):processGD(Target_N68255, erlang:get({local, ?MODULE, 'N68149', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_18993'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68306 -> erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, OutArray_N68306), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68306) end, OutArrayCall_N68255 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68324 = (fun(Target_N68324) -> (erlang:get({Target_N68324, '$class'})):processGD(Target_N68324, erlang:get({local, ?MODULE, 'N68149', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_19011'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68375 -> erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, OutArray_N68375), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68375) end, OutArrayCall_N68324 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68393 = (fun(Target_N68393) -> (erlang:get({Target_N68393, '$class'})):processGD(Target_N68393, erlang:get({local, ?MODULE, 'N68149', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_19029'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68444 -> erlang:put({local, ?MODULE, 'N68149', gameLayerArray}, OutArray_N68444), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68444) end, OutArrayCall_N68393 end;
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68572) -> (erlang:get({Target_N68572, '$class'})):processReleased(Target_N68572) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_18975'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68630) -> (erlang:get({Target_N68630, '$class'})):processReleased(Target_N68630) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_18993'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))),
            (fun(Target_N68688) -> (erlang:get({Target_N68688, '$class'})):processReleased(Target_N68688) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_19011'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))),
            (fun(Target_N68746) -> (erlang:get({Target_N68746, '$class'})):processReleased(Target_N68746) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), 'NODE_19029'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18970GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


