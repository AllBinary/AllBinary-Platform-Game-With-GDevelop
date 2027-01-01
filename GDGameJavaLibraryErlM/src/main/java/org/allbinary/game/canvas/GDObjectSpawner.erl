% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import org.allbinary.game.layer.GDGameLayer

-module('GDObjectSpawner').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'children_pGDObjectSpawner'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'maximum_pGDObjectSpawner', 0),
    allbinary_java:init_field(This, 'offsetX_pGDObjectSpawner', 0),
    allbinary_java:init_field(This, 'offsetY_pGDObjectSpawner', 0),
    allbinary_java:init_field(This, 'last_pGDObjectSpawner', 0),
    allbinary_java:init_field(This, 'full_pGDObjectSpawner', false),
    allbinary_java:init_field(This, 'unlimited_pGDObjectSpawner', false),
    allbinary_java:init_field(This, capacity, 0),
    allbinary_java:init_field(This, period, 0.0),
    allbinary_java:init_field(This, spawned, false),
    ok.

'$fields'() -> ['children_pGDObjectSpawner', 'maximum_pGDObjectSpawner', 'offsetX_pGDObjectSpawner', 'offsetY_pGDObjectSpawner', 'last_pGDObjectSpawner', 'full_pGDObjectSpawner', 'unlimited_pGDObjectSpawner', capacity, period, spawned].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


configure(This, Period, Capacity, Maximum, OffsetX, OffsetY, Unlimited) when is_number(Period), is_integer(Capacity), is_integer(Maximum), is_integer(OffsetX), is_integer(OffsetY), is_boolean(Unlimited) ->
        erlang:put({This, period}, Period),
        erlang:put({This, capacity}, Capacity),
        erlang:put({This, 'maximum_pGDObjectSpawner'}, Maximum),
        erlang:put({This, 'offsetX_pGDObjectSpawner'}, OffsetX),
        erlang:put({This, 'offsetY_pGDObjectSpawner'}, OffsetY),
        erlang:put({This, 'unlimited_pGDObjectSpawner'}, Unlimited).

capacity(This) ->
        erlang:get({This, capacity}).

period(This) ->
        erlang:get({This, period}).

active(This) ->
        (fun(Target_N66314) -> (erlang:get({Target_N66314, '$class'})):size(Target_N66314) end)(erlang:get({This, 'children_pGDObjectSpawner'})).

% throws Exception
spawn(This, State, Owner, Target) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66352'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66352'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66352', child}, {local, ?MODULE, 'N66352', child}]] end,
        try
        try
        erlang:put({This, spawned}, false),
        Now = (erlang:get({State, '$class'})):sceneTime(State),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N66352', child}, (fun(Target_N66456) -> (erlang:get({Target_N66456, '$class'})):get(Target_N66456, I) end)(erlang:get({This, 'children_pGDObjectSpawner'}))),
            case ((fun(Target_N66509) -> (erlang:get({Target_N66509, '$class'})):isDestroyed(Target_N66509) end)(erlang:get({local, ?MODULE, 'N66352', child})) orelse (not (fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):contains(Target_N66529, erlang:get({local, ?MODULE, 'N66352', child})) end)(erlang:get({Target, instances})))) of
                true ->
                (fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):remove(Target_N66574, I) end)(erlang:get({This, 'children_pGDObjectSpawner'}));
                false -> ok
            end
        end, allbinary_java:seq(((((fun(Target_N66641) -> (erlang:get({Target_N66641, '$class'})):size(Target_N66641) end)(erlang:get({This, 'children_pGDObjectSpawner'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
        case ((erlang:get({This, 'maximum_pGDObjectSpawner'}) > 0) andalso ((fun(Target_N66725) -> (erlang:get({Target_N66725, '$class'})):size(Target_N66725) end)(erlang:get({This, 'children_pGDObjectSpawner'})) >= erlang:get({This, 'maximum_pGDObjectSpawner'}))) of
            true ->
            erlang:put({This, 'full_pGDObjectSpawner'}, true),
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, 'full_pGDObjectSpawner'}) orelse (Now < erlang:get({This, 'last_pGDObjectSpawner'}))) of
            true ->
            erlang:put({This, 'last_pGDObjectSpawner'}, Now),
            erlang:put({This, 'full_pGDObjectSpawner'}, false);
            false -> ok
        end,
        case ((((not erlang:get({This, 'unlimited_pGDObjectSpawner'})) andalso (erlang:get({This, capacity}) =< 0))) orelse (float((((Now - erlang:get({This, 'last_pGDObjectSpawner'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) =< (1000.0 * erlang:get({This, period})))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66352', child}, (erlang:get({Target, '$class'})):create(Target, State, ((fun(Target_N67055) -> (erlang:get({Target_N67055, '$class'})):'BoundingBoxCenterX'(Target_N67055) end)(erlang:get({Owner, gdObject})) + erlang:get({This, 'offsetX_pGDObjectSpawner'})), ((fun(Target_N67095) -> (erlang:get({Target_N67095, '$class'})):'BoundingBoxCenterY'(Target_N67095) end)(erlang:get({Owner, gdObject})) + erlang:get({This, 'offsetY_pGDObjectSpawner'})), allbinary_java:handout({erlang:get({Owner, gdObject}), gdLayerName}))),
        (fun(Target_N67176) -> (erlang:get({Target_N67176, '$class'})):add(Target_N67176, Owner) end)(erlang:get({erlang:get({local, ?MODULE, 'N66352', child}), linkedGDGameLayerList})),
        (fun(Target_N67215) -> (erlang:get({Target_N67215, '$class'})):add(Target_N67215, erlang:get({local, ?MODULE, 'N66352', child})) end)(erlang:get({Owner, linkedGDGameLayerList})),
        (fun(Target_N67254) -> (erlang:get({Target_N67254, '$class'})):add(Target_N67254, erlang:get({local, ?MODULE, 'N66352', child})) end)(erlang:get({This, 'children_pGDObjectSpawner'})),
        case (not erlang:get({This, 'unlimited_pGDObjectSpawner'})) of
            true ->
            erlang:put({This, capacity}, ((erlang:get({This, capacity}) - 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
            false -> ok
        end,
        erlang:put({This, 'last_pGDObjectSpawner'}, Now),
        erlang:put({This, spawned}, true)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66352'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

