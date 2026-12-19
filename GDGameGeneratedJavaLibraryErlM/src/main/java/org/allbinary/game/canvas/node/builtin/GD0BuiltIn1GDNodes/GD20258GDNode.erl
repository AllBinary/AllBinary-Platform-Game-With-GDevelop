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

-module('GD20258GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD20258GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD20258GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD20258GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD20258GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD20258GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_20258_pGD20258GDNode'}, "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 20258),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20263'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):processGD(Target_N67094, erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20282'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N67174) -> (erlang:get({Target_N67174, '$class'})):processGD(Target_N67174, erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20296'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N67254) -> (erlang:get({Target_N67254, '$class'})):processGD(Target_N67254, erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20310'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N67334) -> (erlang:get({Target_N67334, '$class'})):processGD(Target_N67334, erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20328'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67496) -> (erlang:get({Target_N67496, '$class'})):processIndex(Target_N67496, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20263'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67565) -> (erlang:get({Target_N67565, '$class'})):processIndex(Target_N67565, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20282'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N67634) -> (erlang:get({Target_N67634, '$class'})):processIndex(Target_N67634, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20296'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N67703) -> (erlang:get({Target_N67703, '$class'})):processIndex(Target_N67703, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20310'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N67772) -> (erlang:get({Target_N67772, '$class'})):processIndex(Target_N67772, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20328'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67953) -> (erlang:get({Target_N67953, '$class'})):processMotion(Target_N67953, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20263'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68030) -> (erlang:get({Target_N68030, '$class'})):processMotion(Target_N68030, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20282'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N68107) -> (erlang:get({Target_N68107, '$class'})):processMotion(Target_N68107, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20296'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N68184) -> (erlang:get({Target_N68184, '$class'})):processMotion(Target_N68184, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20310'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N68261) -> (erlang:get({Target_N68261, '$class'})):processMotion(Target_N68261, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20328'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68452 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68464 -> erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68464), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68464) end, OutArrayCall_N68452 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68478 = (fun(Target_N68478) -> (erlang:get({Target_N68478, '$class'})):processGD(Target_N68478, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20263'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68529 -> erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68529), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68529) end, OutArrayCall_N68478 end of
            true ->
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68547 = (fun(Target_N68547) -> (erlang:get({Target_N68547, '$class'})):processGD(Target_N68547, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20282'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68598 -> erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68598), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68598) end, OutArrayCall_N68547 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68616 = (fun(Target_N68616) -> (erlang:get({Target_N68616, '$class'})):processGD(Target_N68616, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20296'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68667 -> erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68667), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68667) end, OutArrayCall_N68616 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68685 = (fun(Target_N68685) -> (erlang:get({Target_N68685, '$class'})):processGD(Target_N68685, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20310'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68736 -> erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68736), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68736) end, OutArrayCall_N68685 end,
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68754 = (fun(Target_N68754) -> (erlang:get({Target_N68754, '$class'})):processGD(Target_N68754, erlang:get({local, ?MODULE, 'N68441', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20328'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68805 -> erlang:put({local, ?MODULE, 'N68441', gameLayerArray}, OutArray_N68805), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68805) end, OutArrayCall_N68754 end;
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68933) -> (erlang:get({Target_N68933, '$class'})):processReleased(Target_N68933) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20263'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68991) -> (erlang:get({Target_N68991, '$class'})):processReleased(Target_N68991) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20282'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N69049) -> (erlang:get({Target_N69049, '$class'})):processReleased(Target_N69049) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20296'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N69107) -> (erlang:get({Target_N69107, '$class'})):processReleased(Target_N69107) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20310'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            (fun(Target_N69165) -> (erlang:get({Target_N69165, '$class'})):processReleased(Target_N69165) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), 'NODE_20328'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20258GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


