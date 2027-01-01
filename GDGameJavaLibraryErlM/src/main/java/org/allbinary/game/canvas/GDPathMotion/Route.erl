% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDPathMotion
% import javax.microedition.lcdui.Graphics
% import java.util.ArrayList
% import java.util.Collections
% import java.util.PriorityQueue
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDPathMotion

-module('Route').
-allbinary_package('org.allbinary.game.canvas.GDPathMotion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,points}, 'ArrayList':new()),
    allbinary_java:init_field(This, x, 0.0),
    allbinary_java:init_field(This, y, 0.0),
    allbinary_java:init_field(This, speed, 0.0),
    allbinary_java:init_field(This, angle, 0.0),
    allbinary_java:init_field(This, heading, 0.0),
    allbinary_java:init_field(This, targetX, 0),
    allbinary_java:init_field(This, targetY, 0),
    allbinary_java:init_field(This, next, 0),
    erlang:put({This,pending}, true),
    allbinary_java:init_field(This, failedRefresh, false),
    ok.

'$fields'() -> [points, x, y, speed, angle, heading, targetX, targetY, next, pending, failedRefresh].


new(AnyType, X, Y) when is_integer(X), is_integer(Y) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType, X, Y),
    This.

'$init'(This, AnyType, X, Y) when is_integer(X), is_integer(Y) ->
    init_fields(This),
        erlang:put({This, x}, (erlang:get({AnyType, '$class'})):'X'(AnyType)),
        erlang:put({This, y}, (erlang:get({AnyType, '$class'})):'Y'(AnyType)),
        erlang:put({This, angle}, (erlang:get({AnyType, '$class'})):'Angle'(AnyType)),
        erlang:put({This, targetX}, X),
        erlang:put({This, targetY}, Y).

