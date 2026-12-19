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

-module('GD20877GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD20877GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD20877GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD20877GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD20877GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD20877GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_20877_pGD20877GDNode'}, "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 20877),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20882'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):processGD(Target_N67094, erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20901'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N67174) -> (erlang:get({Target_N67174, '$class'})):processGD(Target_N67174, erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20915'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N67254) -> (erlang:get({Target_N67254, '$class'})):processGD(Target_N67254, erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20929'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N67334) -> (erlang:get({Target_N67334, '$class'})):processGD(Target_N67334, erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20947'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N67414) -> (erlang:get({Target_N67414, '$class'})):processGD(Target_N67414, erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20965'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67576) -> (erlang:get({Target_N67576, '$class'})):processIndex(Target_N67576, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20882'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67645) -> (erlang:get({Target_N67645, '$class'})):processIndex(Target_N67645, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20901'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N67714) -> (erlang:get({Target_N67714, '$class'})):processIndex(Target_N67714, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20915'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N67783) -> (erlang:get({Target_N67783, '$class'})):processIndex(Target_N67783, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20929'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N67852) -> (erlang:get({Target_N67852, '$class'})):processIndex(Target_N67852, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20947'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N67921) -> (erlang:get({Target_N67921, '$class'})):processIndex(Target_N67921, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20965'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N68102) -> (erlang:get({Target_N68102, '$class'})):processMotion(Target_N68102, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20882'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68179) -> (erlang:get({Target_N68179, '$class'})):processMotion(Target_N68179, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20901'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N68256) -> (erlang:get({Target_N68256, '$class'})):processMotion(Target_N68256, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20915'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N68333) -> (erlang:get({Target_N68333, '$class'})):processMotion(Target_N68333, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20929'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N68410) -> (erlang:get({Target_N68410, '$class'})):processMotion(Target_N68410, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20947'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N68487) -> (erlang:get({Target_N68487, '$class'})):processMotion(Target_N68487, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20965'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68678 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68690 -> erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68690), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68690) end, OutArrayCall_N68678 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68704 = (fun(Target_N68704) -> (erlang:get({Target_N68704, '$class'})):processGD(Target_N68704, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20882'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68755 -> erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68755), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68755) end, OutArrayCall_N68704 end of
            true ->
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68773 = (fun(Target_N68773) -> (erlang:get({Target_N68773, '$class'})):processGD(Target_N68773, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20901'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68824 -> erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68824), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68824) end, OutArrayCall_N68773 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68842 = (fun(Target_N68842) -> (erlang:get({Target_N68842, '$class'})):processGD(Target_N68842, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20915'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68893 -> erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68893), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68893) end, OutArrayCall_N68842 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68911 = (fun(Target_N68911) -> (erlang:get({Target_N68911, '$class'})):processGD(Target_N68911, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20929'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68962 -> erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N68962), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68962) end, OutArrayCall_N68911 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68980 = (fun(Target_N68980) -> (erlang:get({Target_N68980, '$class'})):processGD(Target_N68980, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20947'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N69031 -> erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N69031), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69031) end, OutArrayCall_N68980 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N69049 = (fun(Target_N69049) -> (erlang:get({Target_N69049, '$class'})):processGD(Target_N69049, erlang:get({local, ?MODULE, 'N68667', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20965'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N69100 -> erlang:put({local, ?MODULE, 'N68667', gameLayerArray}, OutArray_N69100), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69100) end, OutArrayCall_N69049 end;
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N69228) -> (erlang:get({Target_N69228, '$class'})):processReleased(Target_N69228) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20882'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N69286) -> (erlang:get({Target_N69286, '$class'})):processReleased(Target_N69286) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20901'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N69344) -> (erlang:get({Target_N69344, '$class'})):processReleased(Target_N69344) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20915'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N69402) -> (erlang:get({Target_N69402, '$class'})):processReleased(Target_N69402) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20929'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N69460) -> (erlang:get({Target_N69460, '$class'})):processReleased(Target_N69460) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20947'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            (fun(Target_N69518) -> (erlang:get({Target_N69518, '$class'})):processReleased(Target_N69518) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), 'NODE_20965'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20877GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


