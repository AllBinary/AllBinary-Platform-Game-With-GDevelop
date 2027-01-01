% Generated Code Do Not Modify
% package org.allbinary.game.layer.GDLightMap
% import java.util.ArrayList
% import java.util.Arrays
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.layer.GDLightMap
% import org.allbinary.game.layer.GDGameLayer

-module('GDLightMap_Obstacle').
-allbinary_package('org.allbinary.game.layer.GDLightMap').
-allbinary_java_name('Obstacle').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, layer, undefined),
    allbinary_java:init_field(This, vertices, undefined),
    allbinary_java:init_field(This, world, undefined),
    allbinary_java:init_field(This, width, 0.0),
    allbinary_java:init_field(This, height, 0.0),
    ok.

'$fields'() -> [layer, vertices, world, width, height].


new(Layer, Width, Height, Vertices) when is_number(Width), is_number(Height), (is_tuple(Vertices) orelse Vertices =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Layer, Width, Height, Vertices),
    This.

'$init'(This, Layer, Width, Height, Vertices) when is_number(Width), is_number(Height), (is_tuple(Vertices) orelse Vertices =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, layer}, Layer),
        erlang:put({This, width}, Width),
        erlang:put({This, height}, Height),
        allbinary_java:took({This, vertices}, Vertices),
        erlang:put({This, world}, array:new(array:size(Vertices), {default, 0.0})).

update(This) ->
        Angle = (((fun(Target_N66187) -> (erlang:get({Target_N66187, '$class'})):'Angle'(Target_N66187) end)(erlang:get({erlang:get({This, layer}), gdObject}))) * math:pi() / 180),
        Cos = math:cos(Angle),
        Sin = math:sin(Angle),
        W = erlang:get({erlang:get({erlang:get({This, layer}), gdObject}), width}),
        H = erlang:get({erlang:get({erlang:get({This, layer}), gdObject}), height}),
        lists:foreach(fun(I) ->
            X = ((((array:get(I, erlang:get({This, vertices})) / erlang:get({This, width})) - 0.5)) * float(W)),
            Y = ((((array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, vertices})) / erlang:get({This, height})) - 0.5)) * float(H)),
            OutWriterOld_N66666 = erlang:get({This, world}),
            erlang:put({This, world}, array:set(I, ((((fun(Target_N66705) -> (erlang:get({Target_N66705, '$class'})):getXP(Target_N66705) end)(erlang:get({This, layer})) + (float(W) * 0.5)) + (Cos * X)) - (Sin * Y)), erlang:get({This, world}))), allbinary_java:publish_array_update(OutWriterOld_N66666, erlang:get({This, world}), {This, world}),
            OutWriterOld_N66791 = erlang:get({This, world}),
            erlang:put({This, world}, array:set((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((fun(Target_N66839) -> (erlang:get({Target_N66839, '$class'})):getYP(Target_N66839) end)(erlang:get({This, layer})) + (float(H) * 0.5)) + (Sin * X)) + (Cos * Y)), erlang:get({This, world}))), allbinary_java:publish_array_update(OutWriterOld_N66791, erlang:get({This, world}), {This, world})
        end, allbinary_java:seq(0, array:size(erlang:get({This, vertices})) - 1, 2)).

