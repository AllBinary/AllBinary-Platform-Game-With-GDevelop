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

-module('GD19166GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD19166GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD19166GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD19166GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD19166GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD19166GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_19166_pGD19166GDNode'}, "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 19166),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), 'NODE_19171'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):processGD(Target_N67094, erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), 'NODE_19190'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67256) -> (erlang:get({Target_N67256, '$class'})):processIndex(Target_N67256, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), 'NODE_19171'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67325) -> (erlang:get({Target_N67325, '$class'})):processIndex(Target_N67325, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), 'NODE_19190'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67506) -> (erlang:get({Target_N67506, '$class'})):processMotion(Target_N67506, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), 'NODE_19171'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67583) -> (erlang:get({Target_N67583, '$class'})):processMotion(Target_N67583, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), 'NODE_19190'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67763', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67774 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67763', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N67786 -> erlang:put({local, ?MODULE, 'N67763', gameLayerArray}, OutArray_N67786), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67786) end, OutArrayCall_N67774 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67800 = (fun(Target_N67800) -> (erlang:get({Target_N67800, '$class'})):processGD(Target_N67800, erlang:get({local, ?MODULE, 'N67763', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), 'NODE_19171'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N67851 -> erlang:put({local, ?MODULE, 'N67763', gameLayerArray}, OutArray_N67851), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67851) end, OutArrayCall_N67800 end of
            true ->
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N67869 = (fun(Target_N67869) -> (erlang:get({Target_N67869, '$class'})):processGD(Target_N67869, erlang:get({local, ?MODULE, 'N67763', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), 'NODE_19190'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N67920 -> erlang:put({local, ?MODULE, 'N67763', gameLayerArray}, OutArray_N67920), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67920) end, OutArrayCall_N67869 end;
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68048) -> (erlang:get({Target_N68048, '$class'})):processReleased(Target_N68048) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), 'NODE_19171'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68106) -> (erlang:get({Target_N68106, '$class'})):processReleased(Target_N68106) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), 'NODE_19190'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19166GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


