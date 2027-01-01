% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.graphics.color.BasicColor

-module('GDFlash').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'kind_pGDFlash', undefined),
    allbinary_java:init_field(This, 'halfPeriod_pGDFlash', 0.0),
    allbinary_java:init_field(This, 'elapsed_pGDFlash', 0),
    allbinary_java:init_field(This, 'duration_pGDFlash', 0),
    allbinary_java:init_field(This, 'running_pGDFlash', false),
    allbinary_java:init_field(This, 'original_pGDFlash', false),
    allbinary_java:init_field(This, 'opacity_pGDFlash', 0.0),
    allbinary_java:init_field(This, 'target_pGDFlash', 0.0),
    allbinary_java:init_field(This, 'color_pGDFlash', undefined),
    allbinary_java:init_field(This, 'tint_pGDFlash', undefined),
    erlang:put({This,'effect_pGDFlash'}, ""),
    ok.

'$fields'() -> ['kind_pGDFlash', 'halfPeriod_pGDFlash', 'elapsed_pGDFlash', 'duration_pGDFlash', 'running_pGDFlash', 'original_pGDFlash', 'opacity_pGDFlash', 'target_pGDFlash', 'color_pGDFlash', 'tint_pGDFlash', 'effect_pGDFlash'].


new(Kind, Period) when (is_list(Kind) orelse Kind =:= undefined), is_number(Period) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Kind, Period),
    This.

'$init'(This, Kind, Period) when (is_list(Kind) orelse Kind =:= undefined), is_number(Period) ->
    init_fields(This),
        allbinary_java:rput({This, 'kind_pGDFlash'}, Kind),
        erlang:put({This, 'halfPeriod_pGDFlash'}, Period).

running(This) ->
        erlang:get({This, 'running_pGDFlash'}).

period(This) ->
        erlang:get({This, 'halfPeriod_pGDFlash'}).

period(This, Seconds) when is_number(Seconds) ->
        erlang:put({This, 'halfPeriod_pGDFlash'}, erlang:max(0.001, Seconds)).

% throws Exception
start(This, Layer, State, Seconds, Tint, Target, Effect) when is_number(Seconds), is_number(Target), (is_list(Effect) orelse Effect =:= undefined) ->
        case (erlang:get({This, 'running_pGDFlash'}) andalso (not (erlang:get({This, 'effect_pGDFlash'}) =:= Effect))) of
            true ->
            (erlang:get({This, '$class'})):stop(This, Layer, State);
            false -> ok
        end,
        case (not erlang:get({This, 'running_pGDFlash'})) of
            true ->
            allbinary_java:rput({This, 'color_pGDFlash'}, allbinary_java:handout({erlang:get({Layer, gdObject}), basicColor})),
            erlang:put({This, 'opacity_pGDFlash'}, erlang:get({erlang:get({Layer, gdObject}), opacity})),
            erlang:put({This, 'original_pGDFlash'}, case (erlang:get({This, 'kind_pGDFlash'}) =:= "FlashEffect") of true -> (string:lowercase((fun(Target_N66527) -> (erlang:get({Target_N66527, '$class'})):getOrDefault(Target_N66527, Effect, "false") end)((erlang:get({State, '$class'})):effects(State, Layer))) =:= "true"); false -> (erlang:get({Layer, '$class'})):isVisible(Layer) end),
            erlang:put({This, 'running_pGDFlash'}, true),
            erlang:put({This, 'elapsed_pGDFlash'}, 0);
            false -> ok
        end,
        allbinary_java:rput({This, 'tint_pGDFlash'}, Tint),
        allbinary_java:rput({This, 'effect_pGDFlash'}, Effect),
        erlang:put({This, 'target_pGDFlash'}, erlang:max(0, erlang:min(255, Target))),
        erlang:put({This, 'duration_pGDFlash'}, case (Seconds > 0.0) of true -> (erlang:get({This, 'elapsed_pGDFlash'}) + erlang:max(1, erlang:round((Seconds * 1000.0)))); false -> 0 end),
        (erlang:get({This, '$class'})):step(This, Layer, State, 0).

% throws Exception
stop(This, Layer, State) ->
        case erlang:get({This, 'running_pGDFlash'}) of
            true ->
            erlang:put({This, 'running_pGDFlash'}, false),
            (erlang:get({This, '$class'})):apply(This, Layer, State, false, 0);
            false -> ok
        end.

% throws Exception
step(This, Layer, State, Delta) when is_integer(Delta) ->
        try
        case (not erlang:get({This, 'running_pGDFlash'})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'elapsed_pGDFlash'}, (((erlang:get({This, 'elapsed_pGDFlash'}) + Delta) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)),
        case ((erlang:get({This, 'duration_pGDFlash'}) > 0) andalso (erlang:get({This, 'elapsed_pGDFlash'}) >= erlang:get({This, 'duration_pGDFlash'}))) of
            true ->
            (erlang:get({This, '$class'})):stop(This, Layer, State),
            throw({'$return', ok});
            false -> ok
        end,
        Phase = (allbinary_java:divide(erlang:get({This, 'elapsed_pGDFlash'}), erlang:max(1.0, (1000.0 * erlang:get({This, 'halfPeriod_pGDFlash'})))) rem 2),
        T = case (Phase =< 1.0) of true -> Phase; false -> (2.0 - Phase) end,
        Ease = case (T < 0.5) of true -> (((4.0 * T) * T) * T); false -> (1.0 - (((4.0 * ((1.0 - T))) * ((1.0 - T))) * ((1.0 - T)))) end,
        (erlang:get({This, '$class'})):apply(This, Layer, State, (Phase < 1.0), Ease)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
apply(This, Layer, State, On, Ease) when is_boolean(On), is_number(Ease) ->
        begin
            Switch_N67933 = erlang:get({This, 'kind_pGDFlash'}),
            case lists:member(Switch_N67933, ["Flash"]) of true ->
                (erlang:get({Layer, '$class'})):setVisible(Layer, (On =/= erlang:get({This, 'original_pGDFlash'}))),
                ok; false ->
            case lists:member(Switch_N67933, ["FlashColor"]) of true ->
                allbinary_java:took({erlang:get({Layer, gdObject}), basicColor}, case On of true -> erlang:get({This, 'tint_pGDFlash'}); false -> erlang:get({This, 'color_pGDFlash'}) end),
                (erlang:get({Layer, '$class'})):setBasicColor(Layer, allbinary_java:handout({erlang:get({Layer, gdObject}), basicColor})),
                ok; false ->
            case lists:member(Switch_N67933, ["FlashOpacity"]) of true ->
                erlang:put({erlang:get({Layer, gdObject}), opacity}, ((erlang:get({This, 'opacity_pGDFlash'}) + (((erlang:get({This, 'target_pGDFlash'}) - erlang:get({This, 'opacity_pGDFlash'}))) * Ease)))),
                (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
                ok; false ->
            case lists:member(Switch_N67933, ["FlashEffect"]) of true ->
                (fun(Target_N68316) -> (erlang:get({Target_N68316, '$class'})):put(Target_N68316, erlang:get({This, 'effect_pGDFlash'}), allbinary_java:to_string((On =/= erlang:get({This, 'original_pGDFlash'})))) end)((erlang:get({State, '$class'})):effects(State, Layer)),
                ok; false -> ok end end end end
        end.

