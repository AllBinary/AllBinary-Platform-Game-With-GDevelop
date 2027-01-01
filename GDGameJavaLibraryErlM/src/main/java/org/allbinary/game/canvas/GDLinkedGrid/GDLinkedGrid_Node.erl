% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDLinkedGrid
% import java.util.ArrayList
% import java.util.IdentityHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDLinkedGrid

-module('GDLinkedGrid_Node').
-allbinary_package('org.allbinary.game.canvas.GDLinkedGrid').
-allbinary_java_name('Node').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, layer, undefined),
    allbinary_java:init_field(This, cost, 0.0),
    allbinary_java:init_field(This, depth, 0),
    ok.

'$fields'() -> [layer, cost, depth].


new(Layer, Cost, Depth) when is_number(Cost), is_integer(Depth) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Layer, Cost, Depth),
    This.

'$init'(This, Layer, Cost, Depth) when is_number(Cost), is_integer(Depth) ->
    init_fields(This),
        allbinary_java:rput({This, layer}, Layer),
        erlang:put({This, cost}, Cost),
        erlang:put({This, depth}, Depth).

