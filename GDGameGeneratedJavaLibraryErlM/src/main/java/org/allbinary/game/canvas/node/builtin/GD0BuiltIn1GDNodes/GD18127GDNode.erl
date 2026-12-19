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

-module('GD18127GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD18127GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD18127GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD18127GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD18127GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD18127GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_18127_pGD18127GDNode'}, "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 18127),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18132'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18150'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        (fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18168'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        (fun(Target_N67285) -> (erlang:get({Target_N67285, '$class'})):processIndex(Target_N67285, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18132'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        (fun(Target_N67354) -> (erlang:get({Target_N67354, '$class'})):processIndex(Target_N67354, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18150'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        (fun(Target_N67423) -> (erlang:get({Target_N67423, '$class'})):processIndex(Target_N67423, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18168'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (fun(Target_N67597) -> (erlang:get({Target_N67597, '$class'})):processMotion(Target_N67597, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18132'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        (fun(Target_N67674) -> (erlang:get({Target_N67674, '$class'})):processMotion(Target_N67674, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18150'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        (fun(Target_N67751) -> (erlang:get({Target_N67751, '$class'})):processMotion(Target_N67751, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18168'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67935 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N67947 -> erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N67947), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67947) end, OutArrayCall_N67935 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67961 = (fun(Target_N67961) -> (erlang:get({Target_N67961, '$class'})):processGD(Target_N67961, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18132'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68012 -> erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N68012), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68012) end, OutArrayCall_N67961 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68030 = (fun(Target_N68030) -> (erlang:get({Target_N68030, '$class'})):processGD(Target_N68030, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18150'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68081 -> erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N68081), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68081) end, OutArrayCall_N68030 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68099 = (fun(Target_N68099) -> (erlang:get({Target_N68099, '$class'})):processGD(Target_N68099, erlang:get({local, ?MODULE, 'N67924', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18168'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68150 -> erlang:put({local, ?MODULE, 'N67924', gameLayerArray}, OutArray_N68150), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68150) end, OutArrayCall_N68099 end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        'GDNode':processReleasedStats(This),
        (fun(Target_N68271) -> (erlang:get({Target_N68271, '$class'})):processReleased(Target_N68271) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18132'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        (fun(Target_N68329) -> (erlang:get({Target_N68329, '$class'})):processReleased(Target_N68329) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18150'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        (fun(Target_N68387) -> (erlang:get({Target_N68387, '$class'})):processReleased(Target_N68387) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), 'NODE_18168'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18127GDNode'}), nodeArray}))),
        false.


