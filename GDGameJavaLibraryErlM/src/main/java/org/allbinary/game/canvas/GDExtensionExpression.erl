% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.lang.reflect.Array
% import java.util.ArrayList
% import java.util.Arrays
% import java.util.HashMap
% import java.util.Map
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDGlobals
% import org.allbinary.game.canvas.GDExtensionExpression.GDExtensionExpression_Frame
% import org.allbinary.game.canvas.GDInstruction
% import org.allbinary.game.canvas.GDSceneGlobals
% import org.allbinary.game.canvas.GDExtensionObjectList
% import org.allbinary.game.canvas.GDInstructionVariables

-module('GDExtensionExpression').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'game_pGDExtensionExpression', undefined),
    allbinary_java:init_field(This, 'registry_pGDExtensionExpression', undefined),
    allbinary_java:init_field(This, 'names_pGDExtensionExpression', undefined),
    erlang:put({This,'result_pGDExtensionExpression'}, 0),
    ok.

'$fields'() -> ['game_pGDExtensionExpression', 'registry_pGDExtensionExpression', 'names_pGDExtensionExpression', 'result_pGDExtensionExpression'].


new(Id, Game, Registry, Names) when is_integer(Id), (is_tuple(Names) orelse Names =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Game, Registry, Names),
    This.

'$init'(This, Id, Game, Registry, Names) when is_integer(Id), (is_tuple(Names) orelse Names =:= undefined) ->
        'GDNode':'$init'(This, Id),
        init_fields(This),
        allbinary_java:rput({This, 'game_pGDExtensionExpression'}, Game),
        allbinary_java:took({This, 'names_pGDExtensionExpression'}, Names),
        allbinary_java:took({This, 'registry_pGDExtensionExpression'}, Registry).

processExtensionParams(This, Objects, Ints, Longs, Floats) when (is_tuple(Objects) orelse Objects =:= undefined), (is_tuple(Ints) orelse Ints =:= undefined), (is_tuple(Longs) orelse Longs =:= undefined), (is_tuple(Floats) orelse Floats =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66355'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66355'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66355', entry}, {local, ?MODULE, 'N66355', entry}]] end,
        try
        try
        Frame = 'GDExtensionExpression_Frame':new('GDSceneGlobals':current(), erlang:get({This, 'game_pGDExtensionExpression'}), allbinary_java:handout({This, 'registry_pGDExtensionExpression'})),
        case (((Objects =/= undefined) andalso (array:size(Objects) > 0)) andalso allbinary_java:instance_of(array:get(0, Objects), 'HashMap')) of
            true ->
            lists:foreach(fun(Item_N66539) -> erlang:put({local, ?MODULE, 'N66355', entry}, Item_N66539),
                case allbinary_java:instance_of((fun(Target_N66553) -> (erlang:get({Target_N66553, '$class'})):getValue(Target_N66553) end)(erlang:get({local, ?MODULE, 'N66355', entry})), 'GDGameLayer') of
                    true ->
                    (erlang:get({Frame, '$class'})):bind(Frame, allbinary_java:to_string((fun(Target_N66620) -> (erlang:get({Target_N66620, '$class'})):getKey(Target_N66620) end)(erlang:get({local, ?MODULE, 'N66355', entry}))), (fun(Target_N66638) -> (erlang:get({Target_N66638, '$class'})):getValue(Target_N66638) end)(erlang:get({local, ?MODULE, 'N66355', entry})));
                    false -> ok
                end
            end, allbinary_java:for_each_list((fun(Target_N66662) -> (erlang:get({Target_N66662, '$class'})):entrySet(Target_N66662) end)((array:get(0, Objects)))));
            false -> ok
        end,
        lists:foreach(fun(I) ->
            case (((Objects =/= undefined) andalso (I < array:size(Objects))) andalso (array:get(I, Objects) =/= undefined)) of
                true ->
                (erlang:get({Frame, '$class'})):bind(Frame, array:get(I, erlang:get({This, 'names_pGDExtensionExpression'})), array:get(I, Objects));
                false ->
                case ((Ints =/= undefined) andalso (I < array:size(Ints))) of
                true ->
                (erlang:get({Frame, '$class'})):bind(Frame, array:get(I, erlang:get({This, 'names_pGDExtensionExpression'})), array:get(I, Ints));
                false -> ok
            end
            end
        end, allbinary_java:seq(1, array:size(erlang:get({This, 'names_pGDExtensionExpression'})) - 1)),
        try
            case (((Objects =/= undefined) andalso (array:size(Objects) > 0)) andalso allbinary_java:instance_of(array:get(0, Objects), '')) of
                true ->
                lists:foreach(fun(Item_N67239) -> erlang:put({local, ?MODULE, 'N66355', entry}, Item_N67239),
                    (erlang:get({Frame, '$class'})):defaultValue(Frame, array:get(0, erlang:get({local, ?MODULE, 'N66355', entry})), array:get(1, erlang:get({local, ?MODULE, 'N66355', entry})), array:get(2, erlang:get({local, ?MODULE, 'N66355', entry})))
                end, allbinary_java:for_each_list(array:get(0, Objects)));
                false -> ok
            end,
            (erlang:get({This, '$class'})):evaluate(This, Frame),
            allbinary_java:took({This, 'result_pGDExtensionExpression'}, case erlang:get({Frame, hasReturn}) of true -> allbinary_java:handout({Frame, returned}); false -> 'Double':valueOf(allbinary_java:handout({Frame, result})) end),
            throw({'$return', true})
        catch Class_N67134:Exception_N67134:Stack_N67134 when Exception_N67134 =/= '$break', Exception_N67134 =/= '$continue', (not is_tuple(Exception_N67134) orelse (element(1, Exception_N67134) =/= '$return' andalso element(1, Exception_N67134) =/= '$break' andalso element(1, Exception_N67134) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N67134, [['Exception']]) of
            1 -> Problem = Exception_N67134,
            erlang:error({'IllegalStateException', Problem});
            _ -> erlang:raise(Class_N67134, Exception_N67134, Stack_N67134) end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66355'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processExtensionParams(This, Argument1, Argument2, Argument3, Argument4) ->
    'GDNode':processExtensionParams(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
applyTo(This, Caller, Layer, Defaults) when (is_tuple(Defaults) orelse Defaults =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67730'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67730'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67730', args}]] end,
        try
        erlang:put({local, ?MODULE, 'N67730', args}, array:new(array:size(erlang:get({This, 'names_pGDExtensionExpression'})), {default, undefined})),
        OutWriterOld_N67818 = erlang:get({local, ?MODULE, 'N67730', args}),
            erlang:put({local, ?MODULE, 'N67730', args}, allbinary_java:rc_set(0, Defaults, erlang:get({local, ?MODULE, 'N67730', args}))), allbinary_java:publish_array_update(OutWriterOld_N67818, erlang:get({local, ?MODULE, 'N67730', args}), {local, ?MODULE, 'N67730', args}), allbinary_java:took_element({local, ?MODULE, 'N67730', args}, 0),
        OutWriterOld_N67851 = erlang:get({local, ?MODULE, 'N67730', args}),
            erlang:put({local, ?MODULE, 'N67730', args}, allbinary_java:rc_set(1, Layer, erlang:get({local, ?MODULE, 'N67730', args}))), allbinary_java:publish_array_update(OutWriterOld_N67851, erlang:get({local, ?MODULE, 'N67730', args}), {local, ?MODULE, 'N67730', args}),
        OutWriterOld_N67884 = erlang:get({local, ?MODULE, 'N67730', args}),
            erlang:put({local, ?MODULE, 'N67730', args}, allbinary_java:rc_set(2, (erlang:get({Caller, '$class'})):p(Caller, 1), erlang:get({local, ?MODULE, 'N67730', args}))), allbinary_java:publish_array_update(OutWriterOld_N67884, erlang:get({local, ?MODULE, 'N67730', args}), {local, ?MODULE, 'N67730', args}), allbinary_java:took_element({local, ?MODULE, 'N67730', args}, 2),
        lists:foreach(fun(I) ->
            Argument = (erlang:get({Caller, '$class'})):p(Caller, (((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (erlang:get({This, '$class'})):numericParameter(This, I) of
                true ->
                OutWriterOld_N68084 = erlang:get({local, ?MODULE, 'N67730', args}),
            erlang:put({local, ?MODULE, 'N67730', args}, allbinary_java:rc_set(I, 'Double':valueOf((erlang:get({Caller, '$class'})):n(Caller, (((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))), erlang:get({local, ?MODULE, 'N67730', args}))), allbinary_java:publish_array_update(OutWriterOld_N68084, erlang:get({local, ?MODULE, 'N67730', args}), {local, ?MODULE, 'N67730', args}), allbinary_java:took_element({local, ?MODULE, 'N67730', args}, I);
                false ->
                OutWriterOld_N68040 = erlang:get({local, ?MODULE, 'N67730', args}),
            erlang:put({local, ?MODULE, 'N67730', args}, allbinary_java:rc_set(I, Argument, erlang:get({local, ?MODULE, 'N67730', args}))), allbinary_java:publish_array_update(OutWriterOld_N68040, erlang:get({local, ?MODULE, 'N67730', args}), {local, ?MODULE, 'N67730', args})
            end
        end, allbinary_java:seq(3, array:size(erlang:get({local, ?MODULE, 'N67730', args})) - 1)),
        (erlang:get({This, '$class'})):processExtensionParams(This, allbinary_java:handout({local, ?MODULE, 'N67730', args}), array:new(array:size(erlang:get({local, ?MODULE, 'N67730', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N67730', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N67730', args})), {default, 0.0}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67730'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
applyTo(This, Argument1, Argument2, Argument3) ->
    'GDNode':applyTo(This, Argument1, Argument2, Argument3).

% throws Exception
processBehavior(This, Scene, Params, Types, Index, Picks, Factories) when (is_tuple(Params) orelse Params =:= undefined), (is_tuple(Types) orelse Types =:= undefined), is_integer(Index), (is_tuple(Picks) orelse Picks =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68471'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68471'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68471', args}, {local, ?MODULE, 'N68471', p}, {local, ?MODULE, 'N68471', picks}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N68471', picks}, Picks),
        Frame = 'GDExtensionExpression_Frame':new(Scene, erlang:get({This, 'game_pGDExtensionExpression'}), allbinary_java:handout({This, 'registry_pGDExtensionExpression'})),
        Layers = 'ArrayList':new(),
        allbinary_java:took({Frame, context}, allbinary_java:handout({local, ?MODULE, 'N68471', picks})),
        (erlang:get({Frame, '$class'})):collect(Frame, array:get(0, Params), Layers),
        lists:foreach(fun(I) ->
            try
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case ((Index >= 0) andalso (I =/= Index)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (((array:size(erlang:get({local, ?MODULE, 'N68471', picks})) > 0) andalso (not begin erlang:erase({'$out_array', 'contains', 2, 1}), erlang:put({'$out_array_taking', 'contains', 2, 1}, true), OutArrayCall_N68865 = 'GDExtensionExpression':contains(allbinary_java:handout({local, ?MODULE, 'N68471', picks}), Layer), erlang:erase({'$out_array_taking', 'contains', 2, 1}), case erlang:erase({'$out_array', 'contains', 2, 1}) of undefined -> ok; OutArray_N68882 -> allbinary_java:out_array_back({local, ?MODULE, 'N68471', picks}, OutArray_N68882), erlang:put({'$out_array', 'processBehavior', 6, 5}, OutArray_N68882) end, OutArrayCall_N68865 end)) andalso begin erlang:erase({'$out_array', 'hasSelection', 2, 1}), erlang:put({'$out_array_taking', 'hasSelection', 2, 1}, true), OutArrayCall_N68902 = 'GDExtensionExpression':hasSelection(allbinary_java:handout({local, ?MODULE, 'N68471', picks}), Layers), erlang:erase({'$out_array_taking', 'hasSelection', 2, 1}), case erlang:erase({'$out_array', 'hasSelection', 2, 1}) of undefined -> ok; OutArray_N68919 -> allbinary_java:out_array_back({local, ?MODULE, 'N68471', picks}, OutArray_N68919), erlang:put({'$out_array', 'processBehavior', 6, 5}, OutArray_N68919) end, OutArrayCall_N68902 end) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N68471', args}, array:new(array:size(erlang:get({This, 'names_pGDExtensionExpression'})), {default, undefined})),
            OutWriterOld_N69029 = erlang:get({local, ?MODULE, 'N68471', args}),
            erlang:put({local, ?MODULE, 'N68471', args}, allbinary_java:rc_set(1, Layer, erlang:get({local, ?MODULE, 'N68471', args}))), allbinary_java:publish_array_update(OutWriterOld_N69029, erlang:get({local, ?MODULE, 'N68471', args}), {local, ?MODULE, 'N68471', args}),
            erlang:put({local, ?MODULE, 'N68471', p}, 1),
            (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N68471', p}) < array:size(Types)) andalso (erlang:get({local, ?MODULE, 'N68471', p}) < array:size(Params))) of true ->
                case (((("objectListOrEmptyIfJustDeclared" =:= array:get(erlang:get({local, ?MODULE, 'N68471', p}), Types)) orelse ("objectList" =:= array:get(erlang:get({local, ?MODULE, 'N68471', p}), Types)))) andalso (array:size(Factories) > 0)) of
                    true ->
                    OutWriterOld_N69413 = erlang:get({local, ?MODULE, 'N68471', args}),
            erlang:put({local, ?MODULE, 'N68471', args}, allbinary_java:rc_set((((erlang:get({local, ?MODULE, 'N68471', p}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(0, Factories), erlang:get({local, ?MODULE, 'N68471', args}))), allbinary_java:publish_array_update(OutWriterOld_N69413, erlang:get({local, ?MODULE, 'N68471', args}), {local, ?MODULE, 'N68471', args});
                    false ->
                    case ("expression" =:= array:get(erlang:get({local, ?MODULE, 'N68471', p}), Types)) of
                    true ->
                    OutWriterOld_N69309 = erlang:get({local, ?MODULE, 'N68471', args}),
            erlang:put({local, ?MODULE, 'N68471', args}, allbinary_java:rc_set((((erlang:get({local, ?MODULE, 'N68471', p}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 'Double':valueOf((erlang:get({Frame, '$class'})):number(Frame, array:get(erlang:get({local, ?MODULE, 'N68471', p}), Params))), erlang:get({local, ?MODULE, 'N68471', args}))), allbinary_java:publish_array_update(OutWriterOld_N69309, erlang:get({local, ?MODULE, 'N68471', args}), {local, ?MODULE, 'N68471', args});
                    false ->
                    OutWriterOld_N69225 = erlang:get({local, ?MODULE, 'N68471', args}),
            erlang:put({local, ?MODULE, 'N68471', args}, allbinary_java:rc_set((((erlang:get({local, ?MODULE, 'N68471', p}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({Frame, '$class'})):text(Frame, array:get(erlang:get({local, ?MODULE, 'N68471', p}), Params)), erlang:get({local, ?MODULE, 'N68471', args}))), allbinary_java:publish_array_update(OutWriterOld_N69225, erlang:get({local, ?MODULE, 'N68471', args}), {local, ?MODULE, 'N68471', args})
                end
                end,
                erlang:put({local, ?MODULE, 'N68471', p}, ((erlang:get({local, ?MODULE, 'N68471', p}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)(),
            case (((array:size(erlang:get({local, ?MODULE, 'N68471', args})) =:= (((array:size(Types) + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) andalso ("Value" =:= array:get((((array:size(erlang:get({This, 'names_pGDExtensionExpression'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'names_pGDExtensionExpression'})))) andalso (array:size(Params) > array:size(Types))) of
                true ->
                ValueIndex = case ("=" =:= array:get((((array:size(Types) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Params)) of true -> array:size(Types); false -> (((array:size(Types) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                case (ValueIndex < array:size(Params)) of
                    true ->
                    OutWriterOld_N69905 = erlang:get({local, ?MODULE, 'N68471', args}),
            erlang:put({local, ?MODULE, 'N68471', args}, allbinary_java:rc_set((((array:size(erlang:get({local, ?MODULE, 'N68471', args})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({Frame, '$class'})):number(Frame, array:get(ValueIndex, Params)), erlang:get({local, ?MODULE, 'N68471', args}))), allbinary_java:publish_array_update(OutWriterOld_N69905, erlang:get({local, ?MODULE, 'N68471', args}), {local, ?MODULE, 'N68471', args});
                    false -> ok
                end;
                false -> ok
            end,
            (erlang:get({This, '$class'})):processExtensionParams(This, allbinary_java:handout({local, ?MODULE, 'N68471', args}), array:new(array:size(erlang:get({local, ?MODULE, 'N68471', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N68471', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N68471', args})), {default, 0.0}))
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1)),
        true
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68471'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
processBehavior(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'GDNode':processBehavior(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

contains(Picks, Layer) when (is_tuple(Picks) orelse Picks =:= undefined) ->
        try
        lists:foreach(fun(Picked) ->
            case (Picked =:= Layer) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list(Picks)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
contains(Argument1, Argument2) ->
    'GDNode':contains(Argument1, Argument2).

hasSelection(Picks, Layers) when (is_tuple(Picks) orelse Picks =:= undefined) ->
        try
        lists:foreach(fun(Picked) ->
            case (erlang:get({Layers, '$class'})):contains(Layers, Picked) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list(Picks)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
hasSelection(Argument1, Argument2) ->
    'GDNode':hasSelection(Argument1, Argument2).

% throws Exception
initializeBehavior(This, Layers, Behavior, Defaults) when (is_list(Behavior) orelse Behavior =:= undefined), (is_tuple(Defaults) orelse Defaults =:= undefined) ->
        Variables = erlang:get({erlang:get({'GDSceneGlobals':current(), instructions}), variables}),
        Initialized = allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", Behavior]), ".__initialized"]),
        lists:foreach(fun(I) ->
            try
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case (erlang:get({Variables, '$class'})):has(Variables, allbinary_java:handout({Layer, gdObject}), Initialized) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Parameters = array:from_list([allbinary_java:rc_slot(Defaults), allbinary_java:rc_slot(Layer), allbinary_java:rc_slot(Behavior)]),
            (erlang:get({This, '$class'})):processExtensionParams(This, Parameters, array:new(3, {default, 0}), array:new(3, {default, 0}), array:new(3, {default, 0.0})),
            (erlang:get({Variables, '$class'})):set(Variables, allbinary_java:handout({Layer, gdObject}), Initialized, true)
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1));
initializeBehavior(This, Argument1, Argument2, Argument3) ->
    'GDNode':initializeBehavior(This, Argument1, Argument2, Argument3).

stepBehavior(This, Layers, Behavior, Defaults) when (is_list(Behavior) orelse Behavior =:= undefined), (is_tuple(Defaults) orelse Defaults =:= undefined) ->
        lists:foreach(fun(I) ->
            try
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case (not (fun(Target_N71527) -> (erlang:get({Target_N71527, '$class'})):enabled(Target_N71527, Layer, Behavior) end)(erlang:get({'GDSceneGlobals':current(), instructions}))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Parameters = array:from_list([allbinary_java:rc_slot(Defaults), allbinary_java:rc_slot(Layer), allbinary_java:rc_slot(Behavior)]),
            (erlang:get({This, '$class'})):processExtensionParams(This, Parameters, array:new(3, {default, 0}), array:new(3, {default, 0}), array:new(3, {default, 0.0}))
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1));
stepBehavior(This, Argument1, Argument2, Argument3) ->
    'GDNode':stepBehavior(This, Argument1, Argument2, Argument3).

operatorGetter(This) ->
        "".

numericParameter(This, Position) when is_integer(Position) ->
        false;
numericParameter(This, Argument1) ->
    'GDNode':numericParameter(This, Argument1).

% throws Exception
evaluate(This, Frame) ->
        erlang:error({'UnsupportedOperationException', "Missing expression body"}).

getReturnValue(This) ->
        allbinary_java:handout({This, 'result_pGDExtensionExpression'}).

