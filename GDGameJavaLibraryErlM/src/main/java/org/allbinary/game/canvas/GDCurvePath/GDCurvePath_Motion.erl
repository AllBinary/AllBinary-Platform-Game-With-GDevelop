% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDCurvePath
% import java.util.ArrayList
% import java.util.HashMap
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDCurvePath
% import org.allbinary.game.canvas.GDCurvePath.Track

-module('GDCurvePath_Motion').
-allbinary_package('org.allbinary.game.canvas.GDCurvePath').
-allbinary_java_name('Motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, track, undefined),
    allbinary_java:init_field(This, x, 0.0),
    allbinary_java:init_field(This, y, 0.0),
    allbinary_java:init_field(This, repeat, false),
    allbinary_java:init_field(This, speed, 0.0),
    allbinary_java:init_field(This, target, 0.0),
    allbinary_java:init_field(This, acceleration, 0.0),
    allbinary_java:init_field(This, offset, 0.0),
    allbinary_java:init_field(This, angle, 0.0),
    ok.

'$fields'() -> [track, x, y, repeat, speed, target, acceleration, offset, angle].


new(Track, Layer, Repeat) when is_boolean(Repeat) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Track, Layer, Repeat),
    This.

'$init'(This, Track, Layer, Repeat) when is_boolean(Repeat) ->
    init_fields(This),
        allbinary_java:rput({This, track}, Track),
        erlang:put({This, x}, ((erlang:get({Layer, '$class'})):getXP(Layer) - array:get(0, (fun(Target_N65991) -> (erlang:get({Target_N65991, '$class'})):get(Target_N65991, 0) end)(erlang:get({Track, points}))))),
        erlang:put({This, y}, ((erlang:get({Layer, '$class'})):getYP(Layer) - array:get(1, (fun(Target_N66071) -> (erlang:get({Target_N66071, '$class'})):get(Target_N66071, 0) end)(erlang:get({Track, points}))))),
        erlang:put({This, repeat}, Repeat).

