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
% import org.allbinary.game.canvas.GDPathMotion.Navigation

-module('GridNavigation').
-allbinary_package('org.allbinary.game.canvas.GDPathMotion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements Navigation
-allbinary_implements(['Navigation']).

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


findPath(This, StartX, StartY, EndX, EndY) when is_number(StartX), is_number(StartY), is_number(EndX), is_number(EndY) ->
        array:new(0, {default, 0.0}).

