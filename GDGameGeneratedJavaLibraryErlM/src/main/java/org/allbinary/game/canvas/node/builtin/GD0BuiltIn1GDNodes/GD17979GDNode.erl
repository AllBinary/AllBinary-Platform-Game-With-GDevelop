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

-module('GD17979GDNode').
-allbinary_package('org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD17979GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD17979GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD17979GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD17979GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD17979GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdStrings_pGD17979GDNode'}, 'GDStrings':getInstance()),
    erlang:put({This, 'EVENT_AS_STRING_17979_pGD17979GDNode'}, "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable="),
    allbinary_java:init_field(This, 'iterationTotal_pGD17979GDNode', 0),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 17979),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        erlang:put({This, 'iterationTotal_pGD17979GDNode'}, 0),
        (fun Loop() -> case (fun(Target_N67832) -> (erlang:get({Target_N67832, '$class'})):process(Target_N67832) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_17981'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))) of true ->
            erlang:put({This, 'iterationTotal_pGD17979GDNode'}, erlang:get({This, 'iterationTotal_pGD17979GDNode'}) + 1),
            case ((erlang:get({This, 'iterationTotal_pGD17979GDNode'}) rem 10000) =:= 0) of
                true ->
                (fun(Target_N67209) -> (erlang:get({Target_N67209, '$class'})):putF(Target_N67209, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'EVENT_AS_STRING_17979_pGD17979GDNode'}), erlang:get({erlang:get({This, 'gdStrings_pGD17979GDNode'}), 'LONG_RUNNING_WHILE_LOOP'})]), erlang:get({This, 'iterationTotal_pGD17979GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N67311) -> (erlang:get({Target_N67311, '$class'})):processCreate(Target_N67311) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18005'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N67369) -> (erlang:get({Target_N67369, '$class'})):process(Target_N67369) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18027'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N67427) -> (erlang:get({Target_N67427, '$class'})):processCreate(Target_N67427) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18045'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N67485) -> (erlang:get({Target_N67485, '$class'})):process(Target_N67485) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18067'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N67543) -> (erlang:get({Target_N67543, '$class'})):processCreate(Target_N67543) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18085'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N67601) -> (erlang:get({Target_N67601, '$class'})):process(Target_N67601) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18107'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N67659) -> (erlang:get({Target_N67659, '$class'})):processEnd(Target_N67659) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18005'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N67717) -> (erlang:get({Target_N67717, '$class'})):processEnd(Target_N67717) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18045'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N67775) -> (erlang:get({Target_N67775, '$class'})):processEnd(Target_N67775) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18085'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            Loop();
        false -> ok end end)(),
        true.

% throws Exception
processIndex(This, Index3) when is_integer(Index3) ->
        'GDNode':processStats(This),
        erlang:put({This, 'iterationTotal_pGD17979GDNode'}, 0),
        (fun Loop() -> case (fun(Target_N68710) -> (erlang:get({Target_N68710, '$class'})):processIndex(Target_N68710, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_17981'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))) of true ->
            erlang:put({This, 'iterationTotal_pGD17979GDNode'}, erlang:get({This, 'iterationTotal_pGD17979GDNode'}) + 1),
            case ((erlang:get({This, 'iterationTotal_pGD17979GDNode'}) rem 10000) =:= 0) of
                true ->
                (fun(Target_N68054) -> (erlang:get({Target_N68054, '$class'})):putF(Target_N68054, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'EVENT_AS_STRING_17979_pGD17979GDNode'}), erlang:get({erlang:get({This, 'gdStrings_pGD17979GDNode'}), 'LONG_RUNNING_WHILE_LOOP'})]), erlang:get({This, 'iterationTotal_pGD17979GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N68156) -> (erlang:get({Target_N68156, '$class'})):processCreate(Target_N68156) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18005'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N68214) -> (erlang:get({Target_N68214, '$class'})):processIndex(Target_N68214, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18027'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N68283) -> (erlang:get({Target_N68283, '$class'})):processCreate(Target_N68283) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18045'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N68341) -> (erlang:get({Target_N68341, '$class'})):processIndex(Target_N68341, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18067'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N68410) -> (erlang:get({Target_N68410, '$class'})):processCreate(Target_N68410) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18085'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N68468) -> (erlang:get({Target_N68468, '$class'})):processIndex(Target_N68468, Index3) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18107'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N68537) -> (erlang:get({Target_N68537, '$class'})):processEnd(Target_N68537) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18005'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N68595) -> (erlang:get({Target_N68595, '$class'})):processEnd(Target_N68595) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18045'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N68653) -> (erlang:get({Target_N68653, '$class'})):processEnd(Target_N68653) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18085'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            Loop();
        false -> ok end end)(),
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        erlang:put({This, 'iterationTotal_pGD17979GDNode'}, 0),
        (fun Loop() -> case (fun(Target_N69653) -> (erlang:get({Target_N69653, '$class'})):processMotion(Target_N69653, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_17981'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))) of true ->
            erlang:put({This, 'iterationTotal_pGD17979GDNode'}, erlang:get({This, 'iterationTotal_pGD17979GDNode'}) + 1),
            case ((erlang:get({This, 'iterationTotal_pGD17979GDNode'}) rem 10000) =:= 0) of
                true ->
                (fun(Target_N68973) -> (erlang:get({Target_N68973, '$class'})):putF(Target_N68973, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'EVENT_AS_STRING_17979_pGD17979GDNode'}), erlang:get({erlang:get({This, 'gdStrings_pGD17979GDNode'}), 'LONG_RUNNING_WHILE_LOOP'})]), erlang:get({This, 'iterationTotal_pGD17979GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N69075) -> (erlang:get({Target_N69075, '$class'})):processCreate(Target_N69075) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18005'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N69133) -> (erlang:get({Target_N69133, '$class'})):processMotion(Target_N69133, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18027'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N69210) -> (erlang:get({Target_N69210, '$class'})):processCreate(Target_N69210) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18045'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N69268) -> (erlang:get({Target_N69268, '$class'})):processMotion(Target_N69268, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18067'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N69345) -> (erlang:get({Target_N69345, '$class'})):processCreate(Target_N69345) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18085'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N69403) -> (erlang:get({Target_N69403, '$class'})):processMotion(Target_N69403, MotionGestureEvent, LastMotionGestureInput) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18107'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N69480) -> (erlang:get({Target_N69480, '$class'})):processEnd(Target_N69480) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18005'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N69538) -> (erlang:get({Target_N69538, '$class'})):processEnd(Target_N69538) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18045'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N69596) -> (erlang:get({Target_N69596, '$class'})):processEnd(Target_N69596) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18085'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            Loop();
        false -> ok end end)(),
        true.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69822'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69822'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69822', gameLayerArray}]] end,
        try
        erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N69833 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N69822', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N69845 -> erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, OutArray_N69845), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N69845) end, OutArrayCall_N69833 end,
        erlang:put({This, 'iterationTotal_pGD17979GDNode'}, 0),
        (fun Loop() -> case begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N70674 = (fun(Target_N70674) -> (erlang:get({Target_N70674, '$class'})):processGD(Target_N70674, erlang:get({local, ?MODULE, 'N69822', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_17981'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N70725 -> erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, OutArray_N70725), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N70725) end, OutArrayCall_N70674 end of true ->
            erlang:put({This, 'iterationTotal_pGD17979GDNode'}, erlang:get({This, 'iterationTotal_pGD17979GDNode'}) + 1),
            case ((erlang:get({This, 'iterationTotal_pGD17979GDNode'}) rem 10000) =:= 0) of
                true ->
                (fun(Target_N69952) -> (erlang:get({Target_N69952, '$class'})):putF(Target_N69952, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'EVENT_AS_STRING_17979_pGD17979GDNode'}), erlang:get({erlang:get({This, 'gdStrings_pGD17979GDNode'}), 'LONG_RUNNING_WHILE_LOOP'})]), erlang:get({This, 'iterationTotal_pGD17979GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N70054) -> (erlang:get({Target_N70054, '$class'})):processGD(Target_N70054, erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18005'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N70134 = (fun(Target_N70134) -> (erlang:get({Target_N70134, '$class'})):processGD(Target_N70134, erlang:get({local, ?MODULE, 'N69822', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18027'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N70185 -> erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, OutArray_N70185), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N70185) end, OutArrayCall_N70134 end,
            (fun(Target_N70203) -> (erlang:get({Target_N70203, '$class'})):processGD(Target_N70203, erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18045'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N70283 = (fun(Target_N70283) -> (erlang:get({Target_N70283, '$class'})):processGD(Target_N70283, erlang:get({local, ?MODULE, 'N69822', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18067'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N70334 -> erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, OutArray_N70334), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N70334) end, OutArrayCall_N70283 end,
            (fun(Target_N70352) -> (erlang:get({Target_N70352, '$class'})):processGD(Target_N70352, erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), tempGameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18085'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            begin erlang:erase({'$out_array', 'processGD', 1, 1}), erlang:put({'$out_array_taking', 'processGD', 1, 1}, true), OutArrayCall_N70432 = (fun(Target_N70432) -> (erlang:get({Target_N70432, '$class'})):processGD(Target_N70432, erlang:get({local, ?MODULE, 'N69822', gameLayerArray})) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18107'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))), erlang:erase({'$out_array_taking', 'processGD', 1, 1}), case erlang:erase({'$out_array', 'processGD', 1, 1}) of undefined -> ok; OutArray_N70483 -> erlang:put({local, ?MODULE, 'N69822', gameLayerArray}, OutArray_N70483), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N70483) end, OutArrayCall_N70432 end,
            (fun(Target_N70501) -> (erlang:get({Target_N70501, '$class'})):processEnd(Target_N70501) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18005'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N70559) -> (erlang:get({Target_N70559, '$class'})):processEnd(Target_N70559) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18045'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            (fun(Target_N70617) -> (erlang:get({Target_N70617, '$class'})):processEnd(Target_N70617) end)(array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), 'NODE_18085'}), erlang:get({erlang:get({This, 'gameGlobals_pGD17979GDNode'}), nodeArray}))),
            Loop();
        false -> ok end end)(),
        true
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69822'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).


