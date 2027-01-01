% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDPositionTweens
% import java.util.ArrayList
% import java.util.HashSet
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.canvas.GDPositionTweens
% import org.allbinary.game.canvas.GDInstructionState

-module('CameraTransition').
-allbinary_package('org.allbinary.game.canvas.GDPositionTweens').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, state, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, layer, undefined),
    allbinary_java:init_field(This, easing, undefined),
    allbinary_java:init_field(This, fromX, 0),
    allbinary_java:init_field(This, fromY, 0),
    allbinary_java:init_field(This, toX, 0.0),
    allbinary_java:init_field(This, toY, 0.0),
    allbinary_java:init_field(This, start, 0),
    allbinary_java:init_field(This, duration, 0),
    ok.

'$fields'() -> [state, name, layer, easing, fromX, fromY, toX, toY, start, duration].


new(State, Name, Layer, X, Y, Easing, Duration) when (is_list(Name) orelse Name =:= undefined), (is_list(Layer) orelse Layer =:= undefined), is_number(X), is_number(Y), (is_list(Easing) orelse Easing =:= undefined), is_integer(Duration) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, State, Name, Layer, X, Y, Easing, Duration),
    This.

'$init'(This, State, Name, Layer, X, Y, Easing, Duration) when (is_list(Name) orelse Name =:= undefined), (is_list(Layer) orelse Layer =:= undefined), is_number(X), is_number(Y), (is_list(Easing) orelse Easing =:= undefined), is_integer(Duration) ->
    init_fields(This),
        allbinary_java:rput({This, state}, State),
        allbinary_java:rput({This, name}, Name),
        allbinary_java:rput({This, layer}, Layer),
        allbinary_java:rput({This, easing}, Easing),
        erlang:put({This, fromX}, (erlang:get({State, '$class'})):cameraLeft(State, Layer)),
        erlang:put({This, fromY}, (erlang:get({State, '$class'})):cameraTop(State, Layer)),
        erlang:put({This, toX}, X),
        erlang:put({This, toY}, Y),
        erlang:put({This, start}, (erlang:get({State, '$class'})):sceneTime(State)),
        erlang:put({This, duration}, Duration).

update(This, Now) when is_integer(Now) ->
        T = case (erlang:get({This, duration}) =< 0) of true -> 1; false -> erlang:max(0, erlang:min(1, (float(((((Now - erlang:get({This, start})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000))) / float(erlang:get({This, duration}))))) end,
        Progress = case (T >= 1.0) of true -> 1; false -> 'GDPositionTweens':eased(T, erlang:get({This, easing})) end,
        (fun(Target_N66769) -> (erlang:get({Target_N66769, '$class'})):centerWorldView(Target_N66769, erlang:get({This, layer}), trunc(erlang:round((float(erlang:get({This, fromX})) + (((erlang:get({This, toX}) - float(erlang:get({This, fromX})))) * Progress)))), trunc(erlang:round((float(erlang:get({This, fromY})) + (((erlang:get({This, toY}) - float(erlang:get({This, fromY})))) * Progress))))) end)(erlang:get({This, state})),
        (T >= 1.0).

