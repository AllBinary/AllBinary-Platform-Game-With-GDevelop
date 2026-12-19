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

-module('GD19559GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD19559GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD19559GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD19559GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD19559GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD19559GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_19559_pGD19559GDNode'}, "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 19559),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67224) -> (erlang:get({Target_N67224, '$class'})):processMotion(Target_N67224, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19564'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67301) -> (erlang:get({Target_N67301, '$class'})):processMotion(Target_N67301, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19578'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N67378) -> (erlang:get({Target_N67378, '$class'})):processMotion(Target_N67378, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19592'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N67455) -> (erlang:get({Target_N67455, '$class'})):processMotion(Target_N67455, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19606'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N67532) -> (erlang:get({Target_N67532, '$class'})):processMotion(Target_N67532, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19620'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N67609) -> (erlang:get({Target_N67609, '$class'})):processMotion(Target_N67609, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19634'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N67686) -> (erlang:get({Target_N67686, '$class'})):processMotion(Target_N67686, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19652'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N67763) -> (erlang:get({Target_N67763, '$class'})):processMotion(Target_N67763, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19719'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N67840) -> (erlang:get({Target_N67840, '$class'})):processMotion(Target_N67840, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19786'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68031 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68043 -> erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68043), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68043) end, OutArrayCall_N68031 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68057 = (fun(Target_N68057) -> (erlang:get({Target_N68057, '$class'})):processGD(Target_N68057, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19564'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68108 -> erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68108), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68108) end, OutArrayCall_N68057 end of
            true ->
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68126 = (fun(Target_N68126) -> (erlang:get({Target_N68126, '$class'})):processGD(Target_N68126, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19578'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68177 -> erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68177), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68177) end, OutArrayCall_N68126 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68195 = (fun(Target_N68195) -> (erlang:get({Target_N68195, '$class'})):processGD(Target_N68195, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19592'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68246 -> erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68246), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68246) end, OutArrayCall_N68195 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68264 = (fun(Target_N68264) -> (erlang:get({Target_N68264, '$class'})):processGD(Target_N68264, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19606'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68315 -> erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68315), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68315) end, OutArrayCall_N68264 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68333 = (fun(Target_N68333) -> (erlang:get({Target_N68333, '$class'})):processGD(Target_N68333, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19620'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68384 -> erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68384), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68384) end, OutArrayCall_N68333 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68402 = (fun(Target_N68402) -> (erlang:get({Target_N68402, '$class'})):processGD(Target_N68402, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19634'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68453 -> erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68453), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68453) end, OutArrayCall_N68402 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68471 = (fun(Target_N68471) -> (erlang:get({Target_N68471, '$class'})):processGD(Target_N68471, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19652'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68522 -> erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68522), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68522) end, OutArrayCall_N68471 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68540 = (fun(Target_N68540) -> (erlang:get({Target_N68540, '$class'})):processGD(Target_N68540, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19719'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68591 -> erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68591), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68591) end, OutArrayCall_N68540 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68609 = (fun(Target_N68609) -> (erlang:get({Target_N68609, '$class'})):processGD(Target_N68609, erlang:get({local, ?MODULE, 'N68020', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19786'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68660 -> erlang:put({local, ?MODULE, 'N68020', gameLayerArray}, OutArray_N68660), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68660) end, OutArrayCall_N68609 end;
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68788) -> (erlang:get({Target_N68788, '$class'})):processReleased(Target_N68788) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19564'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68846) -> (erlang:get({Target_N68846, '$class'})):processReleased(Target_N68846) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19578'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N68904) -> (erlang:get({Target_N68904, '$class'})):processReleased(Target_N68904) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19592'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N68962) -> (erlang:get({Target_N68962, '$class'})):processReleased(Target_N68962) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19606'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N69020) -> (erlang:get({Target_N69020, '$class'})):processReleased(Target_N69020) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19620'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N69078) -> (erlang:get({Target_N69078, '$class'})):processReleased(Target_N69078) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19634'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N69136) -> (erlang:get({Target_N69136, '$class'})):processReleased(Target_N69136) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19652'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N69194) -> (erlang:get({Target_N69194, '$class'})):processReleased(Target_N69194) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19719'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            (fun(Target_N69252) -> (erlang:get({Target_N69252, '$class'})):processReleased(Target_N69252) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), 'NODE_19786'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19559GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


