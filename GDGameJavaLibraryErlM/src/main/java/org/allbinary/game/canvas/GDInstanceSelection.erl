% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.IdentityHashMap
% import java.util.Random
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject

-module('GDInstanceSelection').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'members_pGDInstanceSelection'}, 'IdentityHashMap':new()),
    ok.

'$fields'() -> ['members_pGDInstanceSelection'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


reset(This) ->
        (fun(Target_N65781) -> (erlang:get({Target_N65781, '$class'})):clear(Target_N65781) end)(erlang:get({This, 'members_pGDInstanceSelection'})).

include(This, Layer) ->
        (fun(Target_N65822) -> (erlang:get({Target_N65822, '$class'})):put(Target_N65822, Layer, true) end)(erlang:get({This, 'members_pGDInstanceSelection'})).

includes(This, Layer) ->
        (erlang:get({true, '$class'})):equals(true, (fun(Target_N65942) -> (erlang:get({Target_N65942, '$class'})):get(Target_N65942, Layer) end)(erlang:get({This, 'members_pGDInstanceSelection'}))).

consider(This, Layer) ->
        case (not (fun(Target_N66028) -> (erlang:get({Target_N66028, '$class'})):containsKey(Target_N66028, Layer) end)(erlang:get({This, 'members_pGDInstanceSelection'}))) of
            true ->
            (fun(Target_N66067) -> (erlang:get({Target_N66067, '$class'})):put(Target_N66067, Layer, false) end)(erlang:get({This, 'members_pGDInstanceSelection'}));
            false -> ok
        end.

restrict(This, Layers) ->
        lists:foreach(fun(I) ->
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case (erlang:get({false, '$class'})):equals(false, (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):get(Target_N66259, Layer) end)(erlang:get({This, 'members_pGDInstanceSelection'}))) of
                true ->
                (erlang:get({Layers, '$class'})):remove(Layers, I);
                false -> ok
            end
        end, allbinary_java:seq(((((erlang:get({Layers, '$class'})):size(Layers) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)).

% throws Exception
choose(This, Layers, Random) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66461'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66461'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66461', live}, {local, ?MODULE, 'N66461', layer}, {local, ?MODULE, 'N66461', index}, {local, ?MODULE, 'N66461', layer}]] end,
        try
        try
        erlang:put({local, ?MODULE, 'N66461', live}, 0),
        lists:foreach(fun(Item_N66496) -> erlang:put({local, ?MODULE, 'N66461', layer}, Item_N66496),
            (erlang:get({This, '$class'})):consider(This, erlang:get({local, ?MODULE, 'N66461', layer})),
            case (not (fun(Target_N66537) -> (erlang:get({Target_N66537, '$class'})):isDestroyed(Target_N66537) end)(erlang:get({local, ?MODULE, 'N66461', layer}))) of
                true ->
                erlang:put({local, ?MODULE, 'N66461', live}, ((erlang:get({local, ?MODULE, 'N66461', live}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end
        end, allbinary_java:for_each_list(Layers)),
        case (erlang:get({local, ?MODULE, 'N66461', live}) =:= 0) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66461', index}, (erlang:get({Random, '$class'})):nextInt(Random, erlang:get({local, ?MODULE, 'N66461', live}))),
        lists:foreach(fun(Item_N66706) -> erlang:put({local, ?MODULE, 'N66461', layer}, Item_N66706),
            case ((not (fun(Target_N66725) -> (erlang:get({Target_N66725, '$class'})):isDestroyed(Target_N66725) end)(erlang:get({local, ?MODULE, 'N66461', layer}))) andalso (allbinary_java:first(erlang:get({local, ?MODULE, 'N66461', index}), erlang:put({local, ?MODULE, 'N66461', index}, ((erlang:get({local, ?MODULE, 'N66461', index}) - 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))) =:= 0)) of
                true ->
                (erlang:get({This, '$class'})):include(This, erlang:get({local, ?MODULE, 'N66461', layer})),
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list(Layers)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66461'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
facing(This, Subjects, Targets, Tolerance, Inverted) when is_number(Tolerance), is_boolean(Inverted) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66940'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66940'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66940', matched}, {local, ?MODULE, 'N66940', any}]] end,
        try
        erlang:put({local, ?MODULE, 'N66940', matched}, false),
        case (not Inverted) of
            true ->
            lists:foreach(fun(Layer) ->
                (erlang:get({This, '$class'})):consider(This, Layer)
            end, allbinary_java:for_each_list(Targets));
            false -> ok
        end,
        lists:foreach(fun(First) ->
            try
            (erlang:get({This, '$class'})):consider(This, First),
            case (erlang:get({First, '$class'})):isDestroyed(First) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Subject = allbinary_java:handout({First, gdObject}),
            X = ((erlang:get({Subject, '$class'})):'X'(Subject) + (erlang:get({Subject, width}) * 0.5)),
            Y = ((erlang:get({Subject, '$class'})):'Y'(Subject) + (erlang:get({Subject, height}) * 0.5)),
            erlang:put({local, ?MODULE, 'N66940', any}, false),
            lists:foreach(fun(Second) ->
                try
                case ((First =:= Second) orelse (erlang:get({Second, '$class'})):isDestroyed(Second)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Target = allbinary_java:handout({Second, gdObject}),
                Dx = (((erlang:get({Target, '$class'})):'X'(Target) + (erlang:get({Target, width}) * 0.5)) - X),
                Dy = (((erlang:get({Target, '$class'})):'Y'(Target) + (erlang:get({Target, height}) * 0.5)) - Y),
                Angle = ((math:atan2(Dy, Dx)) * 180 / math:pi()),
                Delta = allbinary_java:math_IEEEremainder(((erlang:get({Subject, '$class'})):'Angle'(Subject) - Angle), 360.0),
                case (erlang:abs(Delta) =< (Tolerance * 0.5)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66940', any}, true),
                    case (not Inverted) of
                        true ->
                        (erlang:get({This, '$class'})):include(This, Second);
                        false -> ok
                    end;
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(Targets)),
            case (erlang:get({local, ?MODULE, 'N66940', any}) =/= Inverted) of
                true ->
                (erlang:get({This, '$class'})):include(This, First),
                erlang:put({local, ?MODULE, 'N66940', matched}, true);
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Subjects)),
        erlang:get({local, ?MODULE, 'N66940', matched})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66940'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

