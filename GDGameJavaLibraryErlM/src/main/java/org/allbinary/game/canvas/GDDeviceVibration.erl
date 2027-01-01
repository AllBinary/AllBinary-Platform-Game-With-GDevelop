% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.game.canvas.GDDeviceVibration.GDDeviceVibration_Output

-module('GDDeviceVibration').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, output}, 'GDDeviceVibration_Output':new()),
    erlang:put({?MODULE, platformInstalled}, false),
    erlang:put({?MODULE, 'EMPTY'}, array:new(0, {default, 0})),
    ok.

init_fields(This) ->
    allbinary_java:took({This,'pattern_pGDDeviceVibration'}, allbinary_java:handout(allbinary_java:static_key('GDDeviceVibration', 'EMPTY'))),
    allbinary_java:init_field(This, 'index_pGDDeviceVibration', 0),
    allbinary_java:init_field(This, 'remaining_pGDDeviceVibration', 0),
    allbinary_java:init_field(This, 'pulseCount_pGDDeviceVibration', 0),
    allbinary_java:init_field(This, 'lastPulse_pGDDeviceVibration', 0),
    ok.

'$fields'() -> ['pattern_pGDDeviceVibration', 'index_pGDDeviceVibration', 'remaining_pGDDeviceVibration', 'pulseCount_pGDDeviceVibration', 'lastPulse_pGDDeviceVibration'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


installPlatform(Output) ->
        allbinary_java:rput(allbinary_java:static_key('GDDeviceVibration', output), Output),
        erlang:put(allbinary_java:static_key('GDDeviceVibration', platformInstalled), true).

installDisplay(Output) ->
        case (not erlang:get(allbinary_java:static_key('GDDeviceVibration', platformInstalled))) of
            true ->
            allbinary_java:rput(allbinary_java:static_key('GDDeviceVibration', output), Output);
            false -> ok
        end.

pulseCount(This) ->
        erlang:get({This, 'pulseCount_pGDDeviceVibration'}).

lastPulse(This) ->
        erlang:get({This, 'lastPulse_pGDDeviceVibration'}).

active(This) ->
        (erlang:get({This, 'index_pGDDeviceVibration'}) < array:size(erlang:get({This, 'pattern_pGDDeviceVibration'}))).

stop(This) ->
        case (erlang:get({This, '$class'})):active(This) of
            true ->
            (fun(Target_N66309) -> (erlang:get({Target_N66309, '$class'})):vibrate(Target_N66309, 0) end)(erlang:get(allbinary_java:static_key('GDDeviceVibration', output)));
            false -> ok
        end,
        allbinary_java:took({This, 'pattern_pGDDeviceVibration'}, allbinary_java:handout(allbinary_java:static_key('GDDeviceVibration', 'EMPTY'))),
        erlang:put({This, 'index_pGDDeviceVibration'}, 0),
        erlang:put({This, 'remaining_pGDDeviceVibration'}, 0).

start(This, Duration) when is_integer(Duration) ->
        (erlang:get({This, '$class'})):stop(This),
        case (Duration > 0) of
            true ->
            (erlang:get({This, '$class'})):play(This, array:from_list([Duration]));
            false -> ok
        end.

startPattern(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66583'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66583'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66583', parts}, {local, ?MODULE, 'N66583', values}]] end,
        try
        try
        allbinary_java:took({local, ?MODULE, 'N66583', parts}, (erlang:get({Text, '$class'})):split(Text, ",", (-1))),
        erlang:put({local, ?MODULE, 'N66583', values}, array:new(array:size(erlang:get({local, ?MODULE, 'N66583', parts})), {default, 0})),
        lists:foreach(fun(I) ->
            try
                OutWriterOld_N66747 = erlang:get({local, ?MODULE, 'N66583', values}),
            erlang:put({local, ?MODULE, 'N66583', values}, array:set(I, erlang:max(0, 'Integer':parseInt((fun(Target_N66809) -> (erlang:get({Target_N66809, '$class'})):trim(Target_N66809) end)(array:get(I, erlang:get({local, ?MODULE, 'N66583', parts}))))), erlang:get({local, ?MODULE, 'N66583', values}))), allbinary_java:publish_array_update(OutWriterOld_N66747, erlang:get({local, ?MODULE, 'N66583', values}), {local, ?MODULE, 'N66583', values})
            catch Class_N66736:Exception_N66736:Stack_N66736 when Exception_N66736 =/= '$break', Exception_N66736 =/= '$continue', (not is_tuple(Exception_N66736) orelse (element(1, Exception_N66736) =/= '$return' andalso element(1, Exception_N66736) =/= '$break' andalso element(1, Exception_N66736) =/= '$continue')) ->
                case allbinary_java:catch_index(Exception_N66736, [['NumberFormatException']]) of
                1 -> Invalid = Exception_N66736,
                throw({'$return', ok});
                _ -> erlang:raise(Class_N66736, Exception_N66736, Stack_N66736) end
            end
        end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N66583', parts})) - 1)),
        (erlang:get({This, '$class'})):stop(This),
        (erlang:get({This, '$class'})):play(This, allbinary_java:handout({local, ?MODULE, 'N66583', values}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66583'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

play(This, Values) when (is_tuple(Values) orelse Values =:= undefined) ->
        allbinary_java:took({This, 'pattern_pGDDeviceVibration'}, Values),
        erlang:put({This, 'remaining_pGDDeviceVibration'}, array:get(0, Values)),
        (erlang:get({This, '$class'})):advance(This, 0, true).

advance(This, Elapsed) when is_integer(Elapsed) ->
        case (Elapsed > 0) of
            true ->
            (erlang:get({This, '$class'})):advance(This, Elapsed, false);
            false -> ok
        end.

advance(This, Elapsed, Starting) when is_integer(Elapsed), is_boolean(Starting) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67295'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67295'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67295', delta}]] end,
        try
        try
        case (not (erlang:get({This, '$class'})):active(This)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Previous = erlang:get({This, 'index_pGDDeviceVibration'}),
        erlang:put({local, ?MODULE, 'N67295', delta}, erlang:max(0, Elapsed)),
        (fun Loop() -> case ((erlang:get({This, '$class'})):active(This) andalso (erlang:get({local, ?MODULE, 'N67295', delta}) >= erlang:get({This, 'remaining_pGDDeviceVibration'}))) of true ->
            erlang:put({local, ?MODULE, 'N67295', delta}, (((erlang:get({local, ?MODULE, 'N67295', delta}) - erlang:get({This, 'remaining_pGDDeviceVibration'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)),
            erlang:put({This, 'index_pGDDeviceVibration'}, ((erlang:get({This, 'index_pGDDeviceVibration'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (erlang:get({This, '$class'})):active(This) of
                true ->
                erlang:put({This, 'remaining_pGDDeviceVibration'}, array:get(erlang:get({This, 'index_pGDDeviceVibration'}), erlang:get({This, 'pattern_pGDDeviceVibration'})));
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        case (not (erlang:get({This, '$class'})):active(This)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'remaining_pGDDeviceVibration'}, (((erlang:get({This, 'remaining_pGDDeviceVibration'}) - ((erlang:get({local, ?MODULE, 'N67295', delta}) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        case ((((erlang:get({This, 'index_pGDDeviceVibration'}) band 1)) =:= 0) andalso (((Previous =/= erlang:get({This, 'index_pGDDeviceVibration'})) orelse Starting))) of
            true ->
            erlang:put({This, 'pulseCount_pGDDeviceVibration'}, ((erlang:get({This, 'pulseCount_pGDDeviceVibration'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({This, 'lastPulse_pGDDeviceVibration'}, array:get(erlang:get({This, 'index_pGDDeviceVibration'}), erlang:get({This, 'pattern_pGDDeviceVibration'}))),
            (fun(Target_N67817) -> (erlang:get({Target_N67817, '$class'})):vibrate(Target_N67817, erlang:get({This, 'remaining_pGDDeviceVibration'})) end)(erlang:get(allbinary_java:static_key('GDDeviceVibration', output)));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67295'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

