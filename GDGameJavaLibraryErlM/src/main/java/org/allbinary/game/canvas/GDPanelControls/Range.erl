% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDPanelControls
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDPanelControls

-module('Range').
-allbinary_package('org.allbinary.game.canvas.GDPanelControls').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, min, 0.0),
    allbinary_java:init_field(This, max, 0.0),
    allbinary_java:init_field(This, step, 0.0),
    allbinary_java:init_field(This, value, 0.0),
    allbinary_java:init_field(This, percent, 0),
    ok.

'$fields'() -> [min, max, step, value, percent].


new(Min, Max, Step) when is_number(Min), is_number(Max), is_number(Step) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Min, Max, Step),
    This.

'$init'(This, Min, Max, Step) when is_number(Min), is_number(Max), is_number(Step) ->
    init_fields(This),
        erlang:put({This, min}, Min),
        erlang:put({This, max}, Max),
        erlang:put({This, step}, Step).

assign(This, Layer, Input) when is_number(Input) ->
        Normalized = case (erlang:get({This, step}) > 0.0) of true -> (erlang:get({This, min}) + (erlang:round((((Input - erlang:get({This, min}))) / erlang:get({This, step}))) * erlang:get({This, step}))); false -> Input end,
        erlang:put({This, value}, erlang:max(erlang:get({This, min}), erlang:min(erlang:get({This, max}), Normalized))),
        erlang:put({This, percent}, case (erlang:get({This, max}) > erlang:get({This, min})) of true -> trunc(erlang:round(((((erlang:get({This, value}) - erlang:get({This, min}))) * 100.0) / ((erlang:get({This, max}) - erlang:get({This, min})))))); false -> 0 end),
        (erlang:get({Layer, '$class'})):setValue(Layer, erlang:get({This, percent})).

