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

-module('GD21172GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD21172GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD21172GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD21172GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD21172GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD21172GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_21172_pGD21172GDNode'}, "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 21172),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD21172GDNode'}), 'NODE_21177'}), erlang:get({erlang:get({This, 'gameGlobals_pGD21172GDNode'}), nodeArray}))),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        (fun(Target_N67169) -> (erlang:get({Target_N67169, '$class'})):processIndex(Target_N67169, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD21172GDNode'}), 'NODE_21177'}), erlang:get({erlang:get({This, 'gameGlobals_pGD21172GDNode'}), nodeArray}))),
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (fun(Target_N67343) -> (erlang:get({Target_N67343, '$class'})):processMotion(Target_N67343, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD21172GDNode'}), 'NODE_21177'}), erlang:get({erlang:get({This, 'gameGlobals_pGD21172GDNode'}), nodeArray}))),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67527 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N67539 -> erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67539), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67539) end, OutArrayCall_N67527 end,
        begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67553 = (fun(Target_N67553) -> (erlang:get({Target_N67553, '$class'})):processGD(Target_N67553, erlang:get({local, ?MODULE, 'N67516', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD21172GDNode'}), 'NODE_21177'}), erlang:get({erlang:get({This, 'gameGlobals_pGD21172GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N67604 -> erlang:put({local, ?MODULE, 'N67516', gameLayerArray}, OutArray_N67604), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67604) end, OutArrayCall_N67553 end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        'GDNode':processReleasedStats(This),
        (fun(Target_N67725) -> (erlang:get({Target_N67725, '$class'})):processReleased(Target_N67725) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD21172GDNode'}), 'NODE_21177'}), erlang:get({erlang:get({This, 'gameGlobals_pGD21172GDNode'}), nodeArray}))),
        false.


