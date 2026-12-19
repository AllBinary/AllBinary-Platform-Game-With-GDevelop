% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GD1LayoutUtil
% import org.allbinary.game.canvas.GD1GDObjectsFactory
% import org.allbinary.game.canvas.GD1SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD1SpecialAnimationImageResources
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
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes

-module('GD22250GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD22250GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD22250GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD22250GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD22250GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD22250GDNode'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_22250_pGD22250GDNode'}, "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 22250),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22255'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):process(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22266'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22284'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):process(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22302'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N67268) -> (erlang:get({Target_N67268, '$class'})):process(Target_N67268) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22320'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N67326) -> (erlang:get({Target_N67326, '$class'})):process(Target_N67326) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22338'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67466) -> (erlang:get({Target_N67466, '$class'})):processIndex(Target_N67466, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22255'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67535) -> (erlang:get({Target_N67535, '$class'})):processIndex(Target_N67535, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22266'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N67604) -> (erlang:get({Target_N67604, '$class'})):processIndex(Target_N67604, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22284'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N67673) -> (erlang:get({Target_N67673, '$class'})):processIndex(Target_N67673, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22302'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N67742) -> (erlang:get({Target_N67742, '$class'})):processIndex(Target_N67742, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22320'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N67811) -> (erlang:get({Target_N67811, '$class'})):processIndex(Target_N67811, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22338'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67992) -> (erlang:get({Target_N67992, '$class'})):processMotion(Target_N67992, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22255'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68069) -> (erlang:get({Target_N68069, '$class'})):processMotion(Target_N68069, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22266'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N68146) -> (erlang:get({Target_N68146, '$class'})):processMotion(Target_N68146, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22284'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N68223) -> (erlang:get({Target_N68223, '$class'})):processMotion(Target_N68223, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22302'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N68300) -> (erlang:get({Target_N68300, '$class'})):processMotion(Target_N68300, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22320'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N68377) -> (erlang:get({Target_N68377, '$class'})):processMotion(Target_N68377, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22338'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68568 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68580 -> erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68580), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68580) end, OutArrayCall_N68568 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68594 = (fun(Target_N68594) -> (erlang:get({Target_N68594, '$class'})):processGD(Target_N68594, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22255'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68645 -> erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68645), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68645) end, OutArrayCall_N68594 end of
            true ->
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68663 = (fun(Target_N68663) -> (erlang:get({Target_N68663, '$class'})):processGD(Target_N68663, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22266'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68714 -> erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68714), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68714) end, OutArrayCall_N68663 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68732 = (fun(Target_N68732) -> (erlang:get({Target_N68732, '$class'})):processGD(Target_N68732, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22284'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68783 -> erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68783), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68783) end, OutArrayCall_N68732 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68801 = (fun(Target_N68801) -> (erlang:get({Target_N68801, '$class'})):processGD(Target_N68801, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22302'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68852 -> erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68852), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68852) end, OutArrayCall_N68801 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68870 = (fun(Target_N68870) -> (erlang:get({Target_N68870, '$class'})):processGD(Target_N68870, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22320'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68921 -> erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68921), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68921) end, OutArrayCall_N68870 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68939 = (fun(Target_N68939) -> (erlang:get({Target_N68939, '$class'})):processGD(Target_N68939, erlang:get({local, ?MODULE, 'N68557', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22338'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68990 -> erlang:put({local, ?MODULE, 'N68557', gameLayerArray}, OutArray_N68990), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68990) end, OutArrayCall_N68939 end;
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N69118) -> (erlang:get({Target_N69118, '$class'})):processReleased(Target_N69118) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22255'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N69176) -> (erlang:get({Target_N69176, '$class'})):processReleased(Target_N69176) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22266'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N69234) -> (erlang:get({Target_N69234, '$class'})):processReleased(Target_N69234) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22284'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N69292) -> (erlang:get({Target_N69292, '$class'})):processReleased(Target_N69292) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22302'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N69350) -> (erlang:get({Target_N69350, '$class'})):processReleased(Target_N69350) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22320'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            (fun(Target_N69408) -> (erlang:get({Target_N69408, '$class'})):processReleased(Target_N69408) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), 'NODE_22338'}), erlang:get({erlang:get({This, 'gameGlobals_pGD22250GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


