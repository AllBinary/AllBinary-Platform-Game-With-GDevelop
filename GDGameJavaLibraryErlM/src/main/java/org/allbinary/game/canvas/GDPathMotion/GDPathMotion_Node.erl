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

-module('GDPathMotion_Node').
-allbinary_package('org.allbinary.game.canvas.GDPathMotion').
-allbinary_java_name('Node').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements Comparable
-allbinary_implements(['Comparable']).

init_fields(This) ->
    allbinary_java:init_field(This, id, 0),
    allbinary_java:init_field(This, score, 0.0),
    ok.

'$fields'() -> [id, score].


new(Id, Score) when is_integer(Id), is_number(Score) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Score),
    This.

'$init'(This, Id, Score) when is_integer(Id), is_number(Score) ->
    init_fields(This),
        erlang:put({This, id}, Id),
        erlang:put({This, score}, Score).

compareTo(This, Other) ->
        'Double':compare(erlang:get({This, score}), erlang:get({Other, score})).

