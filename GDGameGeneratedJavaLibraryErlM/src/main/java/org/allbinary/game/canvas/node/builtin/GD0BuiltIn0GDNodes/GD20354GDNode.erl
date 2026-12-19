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

-module('GD20354GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD20354GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD20354GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD20354GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD20354GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD20354GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_20354_pGD20354GDNode'}, "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 20354),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20359'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):processGD(Target_N67094, erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20378'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))),
            (fun(Target_N67174) -> (erlang:get({Target_N67174, '$class'})):processGD(Target_N67174, erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20392'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))),
            (fun(Target_N67254) -> (erlang:get({Target_N67254, '$class'})):processGD(Target_N67254, erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20406'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67416) -> (erlang:get({Target_N67416, '$class'})):processIndex(Target_N67416, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20359'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67485) -> (erlang:get({Target_N67485, '$class'})):processIndex(Target_N67485, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20378'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))),
            (fun(Target_N67554) -> (erlang:get({Target_N67554, '$class'})):processIndex(Target_N67554, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20392'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))),
            (fun(Target_N67623) -> (erlang:get({Target_N67623, '$class'})):processIndex(Target_N67623, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20406'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67804) -> (erlang:get({Target_N67804, '$class'})):processMotion(Target_N67804, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20359'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67881) -> (erlang:get({Target_N67881, '$class'})):processMotion(Target_N67881, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20378'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))),
            (fun(Target_N67958) -> (erlang:get({Target_N67958, '$class'})):processMotion(Target_N67958, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20392'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))),
            (fun(Target_N68035) -> (erlang:get({Target_N68035, '$class'})):processMotion(Target_N68035, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20406'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68226 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68238 -> erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, OutArray_N68238), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68238) end, OutArrayCall_N68226 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68252 = (fun(Target_N68252) -> (erlang:get({Target_N68252, '$class'})):processGD(Target_N68252, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20359'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68303 -> erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, OutArray_N68303), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68303) end, OutArrayCall_N68252 end of
            true ->
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68321 = (fun(Target_N68321) -> (erlang:get({Target_N68321, '$class'})):processGD(Target_N68321, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20378'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68372 -> erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, OutArray_N68372), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68372) end, OutArrayCall_N68321 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68390 = (fun(Target_N68390) -> (erlang:get({Target_N68390, '$class'})):processGD(Target_N68390, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20392'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68441 -> erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, OutArray_N68441), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68441) end, OutArrayCall_N68390 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68459 = (fun(Target_N68459) -> (erlang:get({Target_N68459, '$class'})):processGD(Target_N68459, erlang:get({local, ?MODULE, 'N68215', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20406'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68510 -> erlang:put({local, ?MODULE, 'N68215', gameLayerArray}, OutArray_N68510), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68510) end, OutArrayCall_N68459 end;
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68638) -> (erlang:get({Target_N68638, '$class'})):processReleased(Target_N68638) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20359'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68696) -> (erlang:get({Target_N68696, '$class'})):processReleased(Target_N68696) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20378'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))),
            (fun(Target_N68754) -> (erlang:get({Target_N68754, '$class'})):processReleased(Target_N68754) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20392'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))),
            (fun(Target_N68812) -> (erlang:get({Target_N68812, '$class'})):processReleased(Target_N68812) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), 'NODE_20406'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20354GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


