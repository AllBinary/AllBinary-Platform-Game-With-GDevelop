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

-module('GDPathMotion_Obstacle').
-allbinary_package('org.allbinary.game.canvas.GDPathMotion').
-allbinary_java_name('Obstacle').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, objects, undefined),
    allbinary_java:init_field(This, cost, 0.0),
    ok.

'$fields'() -> [objects, cost].


new(Objects, Cost) when is_number(Cost) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Objects, Cost),
    This.

'$init'(This, Objects, Cost) when is_number(Cost) ->
    init_fields(This),
        allbinary_java:rput({This, objects}, Objects),
        erlang:put({This, cost}, Cost).

