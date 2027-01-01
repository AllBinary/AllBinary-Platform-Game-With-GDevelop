% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDHedgehogMotion
% import java.util.ArrayList
% import java.util.IdentityHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.canvas.GDHedgehogMotion

-module('GDHedgehogMotion_Body').
-allbinary_package('org.allbinary.game.canvas.GDHedgehogMotion').
-allbinary_java_name('Body').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, x, 0.0),
    allbinary_java:init_field(This, y, 0.0),
    allbinary_java:init_field(This, vx, 0.0),
    allbinary_java:init_field(This, vy, 0.0),
    allbinary_java:init_field(This, grounded, false),
    allbinary_java:init_field(This, placed, false),
    allbinary_java:init_field(This, left, false),
    allbinary_java:init_field(This, right, false),
    allbinary_java:init_field(This, jump, false),
    allbinary_java:init_field(This, previousJump, false),
    ok.

'$fields'() -> [x, y, vx, vy, grounded, placed, left, right, jump, previousJump].


new(Layer) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Layer),
    This.

'$init'(This, Layer) ->
    init_fields(This),
        erlang:put({This, x}, (erlang:get({Layer, '$class'})):getXP(Layer)),
        erlang:put({This, y}, (erlang:get({Layer, '$class'})):getYP(Layer)).

