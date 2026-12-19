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

-module('GD17956GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD17956GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD17956GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD17956GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD17956GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD17956GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_17956_pGD17956GDNode'}, "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 17956),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), 'NODE_17961'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), 'NODE_17979'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67234) -> (erlang:get({Target_N67234, '$class'})):processIndex(Target_N67234, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), 'NODE_17961'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67303) -> (erlang:get({Target_N67303, '$class'})):processIndex(Target_N67303, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), 'NODE_17979'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67484) -> (erlang:get({Target_N67484, '$class'})):processMotion(Target_N67484, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), 'NODE_17961'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67561) -> (erlang:get({Target_N67561, '$class'})):processMotion(Target_N67561, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), 'NODE_17979'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67752 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N67764 -> erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67764), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67764) end, OutArrayCall_N67752 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67778 = (fun(Target_N67778) -> (erlang:get({Target_N67778, '$class'})):processGD(Target_N67778, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), 'NODE_17961'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N67829 -> erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67829), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67829) end, OutArrayCall_N67778 end of
            true ->
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67847 = (fun(Target_N67847) -> (erlang:get({Target_N67847, '$class'})):processGD(Target_N67847, erlang:get({local, ?MODULE, 'N67741', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), 'NODE_17979'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N67898 -> erlang:put({local, ?MODULE, 'N67741', gameLayerArray}, OutArray_N67898), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67898) end, OutArrayCall_N67847 end;
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68026) -> (erlang:get({Target_N68026, '$class'})):processReleased(Target_N68026) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), 'NODE_17961'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68084) -> (erlang:get({Target_N68084, '$class'})):processReleased(Target_N68084) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), 'NODE_17979'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17956GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


