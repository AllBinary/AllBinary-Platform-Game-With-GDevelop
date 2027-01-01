% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDCharacterSelector
% import java.util.ArrayList
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.canvas.GDCharacterSelector

-module('GDCharacterSelector_Card').
-allbinary_package('org.allbinary.game.canvas.GDCharacterSelector').
-allbinary_java_name('Card').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, animation, undefined),
    erlang:put({This,stats}, array:new(3, {default, 0})),
    erlang:put({This,images}, array:new(0, {default, undefined})),
    allbinary_java:init_field(This, locked, false),
    allbinary_java:init_field(This, price, 0),
    ok.

'$fields'() -> [id, name, description, animation, stats, images, locked, price].


new(Id, Name, Description, Animation) when (is_list(Id) orelse Id =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Animation) orelse Animation =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Name, Description, Animation),
    This.

'$init'(This, Id, Name, Description, Animation) when (is_list(Id) orelse Id =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Animation) orelse Animation =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, id}, Id),
        allbinary_java:rput({This, name}, Name),
        allbinary_java:rput({This, description}, Description),
        allbinary_java:rput({This, animation}, Animation).

