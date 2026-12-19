% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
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
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD18375GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD18375GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD18375GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD18375GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD18375GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD18375GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_18375_pGD18375GDNode'}, "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 18375),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18380'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18397'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18551'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):process(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18711'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N67268) -> (erlang:get({Target_N67268, '$class'})):process(Target_N67268) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18890'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N67326) -> (erlang:get({Target_N67326, '$class'})):process(Target_N67326) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18965'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N67384) -> (erlang:get({Target_N67384, '$class'})):process(Target_N67384) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_19166'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67524) -> (erlang:get({Target_N67524, '$class'})):processIndex(Target_N67524, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18380'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67593) -> (erlang:get({Target_N67593, '$class'})):processIndex(Target_N67593, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18397'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N67662) -> (erlang:get({Target_N67662, '$class'})):processIndex(Target_N67662, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18551'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N67731) -> (erlang:get({Target_N67731, '$class'})):processIndex(Target_N67731, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18711'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N67800) -> (erlang:get({Target_N67800, '$class'})):processIndex(Target_N67800, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18890'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N67869) -> (erlang:get({Target_N67869, '$class'})):processIndex(Target_N67869, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18965'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N67938) -> (erlang:get({Target_N67938, '$class'})):processIndex(Target_N67938, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_19166'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N68119) -> (erlang:get({Target_N68119, '$class'})):processMotion(Target_N68119, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18380'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68196) -> (erlang:get({Target_N68196, '$class'})):processMotion(Target_N68196, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18397'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N68273) -> (erlang:get({Target_N68273, '$class'})):processMotion(Target_N68273, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18551'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N68350) -> (erlang:get({Target_N68350, '$class'})):processMotion(Target_N68350, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18711'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N68427) -> (erlang:get({Target_N68427, '$class'})):processMotion(Target_N68427, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18890'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N68504) -> (erlang:get({Target_N68504, '$class'})):processMotion(Target_N68504, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18965'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N68581) -> (erlang:get({Target_N68581, '$class'})):processMotion(Target_N68581, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_19166'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68772 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68784 -> erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N68784), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68784) end, OutArrayCall_N68772 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68798 = (fun(Target_N68798) -> (erlang:get({Target_N68798, '$class'})):processGD(Target_N68798, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18380'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68849 -> erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N68849), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68849) end, OutArrayCall_N68798 end of
            true ->
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68867 = (fun(Target_N68867) -> (erlang:get({Target_N68867, '$class'})):processGD(Target_N68867, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18397'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68918 -> erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N68918), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68918) end, OutArrayCall_N68867 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68936 = (fun(Target_N68936) -> (erlang:get({Target_N68936, '$class'})):processGD(Target_N68936, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18551'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68987 -> erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N68987), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68987) end, OutArrayCall_N68936 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69005 = (fun(Target_N69005) -> (erlang:get({Target_N69005, '$class'})):processGD(Target_N69005, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18711'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N69056 -> erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N69056), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69056) end, OutArrayCall_N69005 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69074 = (fun(Target_N69074) -> (erlang:get({Target_N69074, '$class'})):processGD(Target_N69074, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18890'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N69125 -> erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N69125), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69125) end, OutArrayCall_N69074 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69143 = (fun(Target_N69143) -> (erlang:get({Target_N69143, '$class'})):processGD(Target_N69143, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18965'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N69194 -> erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N69194), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69194) end, OutArrayCall_N69143 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69212 = (fun(Target_N69212) -> (erlang:get({Target_N69212, '$class'})):processGD(Target_N69212, erlang:get({local, ?MODULE, 'N68761', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_19166'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N69263 -> erlang:put({local, ?MODULE, 'N68761', gameLayerArray}, OutArray_N69263), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69263) end, OutArrayCall_N69212 end;
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N69391) -> (erlang:get({Target_N69391, '$class'})):processReleased(Target_N69391) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18380'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N69449) -> (erlang:get({Target_N69449, '$class'})):processReleased(Target_N69449) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18397'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N69507) -> (erlang:get({Target_N69507, '$class'})):processReleased(Target_N69507) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18551'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N69565) -> (erlang:get({Target_N69565, '$class'})):processReleased(Target_N69565) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18711'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N69623) -> (erlang:get({Target_N69623, '$class'})):processReleased(Target_N69623) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18890'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N69681) -> (erlang:get({Target_N69681, '$class'})):processReleased(Target_N69681) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_18965'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            (fun(Target_N69739) -> (erlang:get({Target_N69739, '$class'})):processReleased(Target_N69739) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), 'NODE_19166'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18375GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


