% Generated Code Do Not Modify
% package org.allbinary.game.canvas

-module('GDPlatformerTrajectory').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    ok.

'$fields'() -> [].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

jumpY(Time, Sustain, Speed, Gravity, MaxFall) when is_number(Time), is_number(Sustain), is_number(Speed), is_number(Gravity), is_number(MaxFall) ->
        try
        case (Gravity =< 0.0) of
            true ->
            throw({'$return', ((-Speed) * Time)});
            false -> ok
        end,
        FallTime = erlang:min(Time, (MaxFall / Gravity)),
        Falling = ((((Gravity * FallTime) * FallTime) / 2.0) + (MaxFall * ((Time - FallTime)))),
        Held = erlang:min(Time, Sustain),
        Decay = erlang:min((Time - Held), (Speed / Gravity)),
        ((Falling - (Speed * ((Held + Decay)))) + (((Gravity * Decay) * Decay) / 2.0))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

peakTime(Sustain, Speed, Gravity, MaxFall) when is_number(Sustain), is_number(Speed), is_number(Gravity), is_number(MaxFall) ->
        try
        case (Gravity =< 0.0) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        case (Speed =< erlang:min(MaxFall, (Gravity * Sustain))) of
            true ->
            throw({'$return', (Speed / Gravity)});
            false -> ok
        end,
        Peak = (((Sustain + (Speed / Gravity))) / 2.0),
        case (Peak =< (MaxFall / Gravity)) of
            true ->
            throw({'$return', Peak});
            false -> ok
        end,
        (Sustain + (((Speed - MaxFall)) / Gravity))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

speedForHeight(Height, Sustain, Gravity, MaxFall) when is_number(Height), is_number(Sustain), is_number(Gravity), is_number(MaxFall) ->
        try
        case (Gravity =< 0.0) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        Energy = ((2 * erlang:abs(Height)) * Gravity),
        HeldSpeed = math:sqrt(Energy),
        Change = (Gravity * Sustain),
        case (HeldSpeed =< erlang:min(Change, MaxFall)) of
            true ->
            throw({'$return', HeldSpeed});
            false -> ok
        end,
        Common = math:sqrt((2.0 * (((Change * Change) + Energy)))),
        case (Common =< (2.0 * MaxFall)) of
            true ->
            throw({'$return', (Common - Change)});
            false -> ok
        end,
        ((MaxFall - Change) + math:sqrt(erlang:max(0, (((Change * Change) + Energy) - (MaxFall * MaxFall)))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

crossingTime(Y, Descending, Sustain, Speed, Gravity, MaxFall) when is_number(Y), is_boolean(Descending), is_number(Sustain), is_number(Speed), is_number(Gravity), is_number(MaxFall) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67382'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67382'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67382', left}, {local, ?MODULE, 'N67382', right}]] end,
        try
        try
        case ((Gravity =< 0.0) orelse (MaxFall =< 0.0)) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        Peak = 'GDPlatformerTrajectory':peakTime(Sustain, Speed, Gravity, MaxFall),
        case (Y =< 'GDPlatformerTrajectory':jumpY(Peak, Sustain, Speed, Gravity, MaxFall)) of
            true ->
            throw({'$return', Peak});
            false -> ok
        end,
        case ((not Descending) andalso (Y >= 0.0)) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67382', left}, case Descending of true -> Peak; false -> 0 end),
        erlang:put({local, ?MODULE, 'N67382', right}, case Descending of true -> erlang:max((Sustain + (Speed / Gravity)), (MaxFall / Gravity)); false -> Peak end),
        case Descending of
            true ->
            TerminalY = 'GDPlatformerTrajectory':jumpY(erlang:get({local, ?MODULE, 'N67382', right}), Sustain, Speed, Gravity, MaxFall),
            case (Y >= TerminalY) of
                true ->
                throw({'$return', (erlang:get({local, ?MODULE, 'N67382', right}) + (((Y - TerminalY)) / MaxFall))});
                false -> ok
            end;
            false -> ok
        end,
        lists:foreach(fun(I) ->
            Middle = (((erlang:get({local, ?MODULE, 'N67382', left}) + erlang:get({local, ?MODULE, 'N67382', right}))) / 2.0),
            case ((('GDPlatformerTrajectory':jumpY(Middle, Sustain, Speed, Gravity, MaxFall) < Y)) =:= Descending) of
                true ->
                erlang:put({local, ?MODULE, 'N67382', left}, Middle);
                false ->
                erlang:put({local, ?MODULE, 'N67382', right}, Middle)
            end
        end, allbinary_java:seq(0, 48 - 1)),
        (((erlang:get({local, ?MODULE, 'N67382', left}) + erlang:get({local, ?MODULE, 'N67382', right}))) / 2.0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67382'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

