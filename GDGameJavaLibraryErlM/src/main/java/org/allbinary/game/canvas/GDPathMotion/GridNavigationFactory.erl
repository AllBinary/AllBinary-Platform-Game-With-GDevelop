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
% import org.allbinary.game.canvas.GDPathMotion.NavigationFactory
% import org.allbinary.game.canvas.GDPathMotion.Navigation

-module('GridNavigationFactory').
-allbinary_package('org.allbinary.game.canvas.GDPathMotion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements NavigationFactory
-allbinary_implements(['NavigationFactory']).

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
    init_fields(This).


bake(This, Cells, Columns, Rows) when (is_list(Cells) orelse Cells =:= undefined), is_integer(Columns), is_integer(Rows) ->
        allbinary_java:handout(allbinary_java:static_key('GDPathMotion', 'GRID')).

