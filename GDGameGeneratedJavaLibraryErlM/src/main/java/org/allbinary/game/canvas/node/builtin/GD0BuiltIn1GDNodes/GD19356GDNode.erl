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

-module('GD19356GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD19356GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD19356GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD19356GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD19356GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD19356GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_19356_pGD19356GDNode'}, "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 19356),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19361'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19379'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))),
            (fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19397'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67292) -> (erlang:get({Target_N67292, '$class'})):processIndex(Target_N67292, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19361'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67361) -> (erlang:get({Target_N67361, '$class'})):processIndex(Target_N67361, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19379'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))),
            (fun(Target_N67430) -> (erlang:get({Target_N67430, '$class'})):processIndex(Target_N67430, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19397'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67611) -> (erlang:get({Target_N67611, '$class'})):processMotion(Target_N67611, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19361'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67688) -> (erlang:get({Target_N67688, '$class'})):processMotion(Target_N67688, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19379'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))),
            (fun(Target_N67765) -> (erlang:get({Target_N67765, '$class'})):processMotion(Target_N67765, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19397'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67956 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N67968 -> erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N67968), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67968) end, OutArrayCall_N67956 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67982 = (fun(Target_N67982) -> (erlang:get({Target_N67982, '$class'})):processGD(Target_N67982, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19361'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68033 -> erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68033), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68033) end, OutArrayCall_N67982 end of
            true ->
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68051 = (fun(Target_N68051) -> (erlang:get({Target_N68051, '$class'})):processGD(Target_N68051, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19379'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68102 -> erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68102), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68102) end, OutArrayCall_N68051 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68120 = (fun(Target_N68120) -> (erlang:get({Target_N68120, '$class'})):processGD(Target_N68120, erlang:get({local, ?MODULE, 'N67945', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19397'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68171 -> erlang:put({local, ?MODULE, 'N67945', gameLayerArray}, OutArray_N68171), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68171) end, OutArrayCall_N68120 end;
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68299) -> (erlang:get({Target_N68299, '$class'})):processReleased(Target_N68299) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19361'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68357) -> (erlang:get({Target_N68357, '$class'})):processReleased(Target_N68357) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19379'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))),
            (fun(Target_N68415) -> (erlang:get({Target_N68415, '$class'})):processReleased(Target_N68415) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), 'NODE_19397'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19356GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


