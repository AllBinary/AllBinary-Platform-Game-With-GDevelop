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

-module('GD20049GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD20049GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD20049GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD20049GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD20049GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD20049GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_20049_pGD20049GDNode'}, "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 20049),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        case (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):process(Target_N67036) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20054'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):processCreate(Target_N67094) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20072'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))),
            (fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):process(Target_N67152) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20094'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))),
            (fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):processEnd(Target_N67210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20072'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        case (fun(Target_N67350) -> (erlang:get({Target_N67350, '$class'})):processIndex(Target_N67350, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20054'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67419) -> (erlang:get({Target_N67419, '$class'})):processCreate(Target_N67419) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20072'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))),
            (fun(Target_N67477) -> (erlang:get({Target_N67477, '$class'})):processIndex(Target_N67477, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20094'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))),
            (fun(Target_N67546) -> (erlang:get({Target_N67546, '$class'})):processEnd(Target_N67546) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20072'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        case (fun(Target_N67716) -> (erlang:get({Target_N67716, '$class'})):processMotion(Target_N67716, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20054'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N67793) -> (erlang:get({Target_N67793, '$class'})):processCreate(Target_N67793) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20072'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))),
            (fun(Target_N67851) -> (erlang:get({Target_N67851, '$class'})):processMotion(Target_N67851, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20094'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))),
            (fun(Target_N67928) -> (erlang:get({Target_N67928, '$class'})):processEnd(Target_N67928) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20072'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray})));
            false -> ok
        end,
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N68100 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N68089', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N68112 -> erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, OutArray_N68112), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68112) end, OutArrayCall_N68100 end,
        case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68126 = (fun(Target_N68126) -> (erlang:get({Target_N68126, '$class'})):processGD(Target_N68126, erlang:get({local, ?MODULE, 'N68089', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20054'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68177 -> erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, OutArray_N68177), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68177) end, OutArrayCall_N68126 end of
            true ->
            (fun(Target_N68195) -> (erlang:get({Target_N68195, '$class'})):processGD(Target_N68195, erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20072'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))),
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N68275 = (fun(Target_N68275) -> (erlang:get({Target_N68275, '$class'})):processGD(Target_N68275, erlang:get({local, ?MODULE, 'N68089', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20094'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N68326 -> erlang:put({local, ?MODULE, 'N68089', gameLayerArray}, OutArray_N68326), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N68326) end, OutArrayCall_N68275 end,
            (fun(Target_N68344) -> (erlang:get({Target_N68344, '$class'})):processEnd(Target_N68344) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20072'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray})));
            false -> ok
        end,
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processReleased(This) ->
        try
        'GDNode':processReleasedStats(This),
        case (fun(Target_N68512) -> (erlang:get({Target_N68512, '$class'})):processReleased(Target_N68512) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20054'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))) of
            true ->
            (fun(Target_N68570) -> (erlang:get({Target_N68570, '$class'})):processReleased(Target_N68570) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20094'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))),
            (fun(Target_N68628) -> (erlang:get({Target_N68628, '$class'})):processReleased(Target_N68628) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), 'NODE_20072'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20049GDNode'}), nodeArray}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


