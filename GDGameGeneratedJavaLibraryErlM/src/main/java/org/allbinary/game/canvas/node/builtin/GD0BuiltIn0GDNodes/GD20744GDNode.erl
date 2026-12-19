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

-module('GD20744GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD20744GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD20744GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD20744GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD20744GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD20744GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_20744_pGD20744GDNode'}, "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 20744),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20749'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):processCreate(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20767'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))),
            (fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):processGD(Target_N67152, erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20789'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))),
            (fun(Target_N67232) -> (erlang:get({Target_N67232, '$class'})):processEnd(Target_N67232) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20767'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67372) -> (erlang:get({Target_N67372, '$class'})):processIndex(Target_N67372, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20749'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67441) -> (erlang:get({Target_N67441, '$class'})):processCreate(Target_N67441) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20767'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))),
            (fun(Target_N67499) -> (erlang:get({Target_N67499, '$class'})):processGD(Target_N67499, erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20789'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))),
            (fun(Target_N67579) -> (erlang:get({Target_N67579, '$class'})):processEnd(Target_N67579) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20767'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67749) -> (erlang:get({Target_N67749, '$class'})):processMotion(Target_N67749, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20749'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67826) -> (erlang:get({Target_N67826, '$class'})):processCreate(Target_N67826) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20767'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))),
            (fun(Target_N67884) -> (erlang:get({Target_N67884, '$class'})):processGD(Target_N67884, erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20789'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))),
            (fun(Target_N67964) -> (erlang:get({Target_N67964, '$class'})):processEnd(Target_N67964) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20767'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68125', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68136 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68125', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68148 -> erlang:put({local, ?MODULE, 'N68125', gameLayerArray}, OutArray_N68148), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68148) end, OutArrayCall_N68136 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68162 = (fun(Target_N68162) -> (erlang:get({Target_N68162, '$class'})):processGD(Target_N68162, erlang:get({local, ?MODULE, 'N68125', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20749'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68213 -> erlang:put({local, ?MODULE, 'N68125', gameLayerArray}, OutArray_N68213), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68213) end, OutArrayCall_N68162 end of
            true ->
            (fun(Target_N68231) -> (erlang:get({Target_N68231, '$class'})):processGD(Target_N68231, erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20767'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))),
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68311 = (fun(Target_N68311) -> (erlang:get({Target_N68311, '$class'})):processGD(Target_N68311, erlang:get({local, ?MODULE, 'N68125', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20789'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68362 -> erlang:put({local, ?MODULE, 'N68125', gameLayerArray}, OutArray_N68362), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68362) end, OutArrayCall_N68311 end,
            (fun(Target_N68380) -> (erlang:get({Target_N68380, '$class'})):processEnd(Target_N68380) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20767'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68548) -> (erlang:get({Target_N68548, '$class'})):processReleased(Target_N68548) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20749'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68606) -> (erlang:get({Target_N68606, '$class'})):processReleased(Target_N68606) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20789'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))),
            (fun(Target_N68664) -> (erlang:get({Target_N68664, '$class'})):processReleased(Target_N68664) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), 'NODE_20767'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20744GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


