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

-module('GD18711GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD18711GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD18711GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD18711GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD18711GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD18711GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_18711_pGD18711GDNode'}, "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 18711),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18711GDNode'}), 'Invader3GDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N67323 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N67312', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N67335 -> erlang:put({local, ?MODULE, 'N67312', gameLayerArray}, OutArray_N67335), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N67335) end, OutArrayCall_N67323 end,
        GdGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18711GDNode'}), 'Invader3GDGameLayerList'}),
        (erlang:get({This, '$class'})):processList(This, GdGameLayerList),
        true;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

% throws Exception
processList(This, GdGameLayerList) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67509'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67509', 'Invader3GDGameLayer'}, {local, ?MODULE, 'N67509', index}]] end,
        try
        erlang:put({local, ?MODULE, 'N67509', 'Invader3GDGameLayer'}, undefined),
        erlang:put({local, ?MODULE, 'N67509', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67509', index}) < (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of true ->
            InitialSize = (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList),
            erlang:put({local, ?MODULE, 'N67509', 'Invader3GDGameLayer'}, (erlang:get({GdGameLayerList, '$class'})):get(GdGameLayerList, erlang:get({local, ?MODULE, 'N67509', index}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), tempGameLayerArray}, array:set(6, erlang:get({local, ?MODULE, 'N67509', 'Invader3GDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), tempGameLayerArray}))),
            (fun(Target_N67736) -> (erlang:get({Target_N67736, '$class'})):processGD(Target_N67736, erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), 'NODE_18716'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), nodeArray}))),
            (fun(Target_N67816) -> (erlang:get({Target_N67816, '$class'})):processGD(Target_N67816, erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), 'NODE_18734'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), nodeArray}))),
            (fun(Target_N67896) -> (erlang:get({Target_N67896, '$class'})):processGD(Target_N67896, erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), 'NODE_18752'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), nodeArray}))),
            (fun(Target_N67976) -> (erlang:get({Target_N67976, '$class'})):processGD(Target_N67976, erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), 'NODE_18770'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18711GDNode'}), nodeArray}))),
            case (InitialSize > (erlang:get({GdGameLayerList, '$class'})):size(GdGameLayerList)) of
                true ->
                erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) - 1);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67509', index}, erlang:get({local, ?MODULE, 'N67509', index}) + 1),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67509'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.


