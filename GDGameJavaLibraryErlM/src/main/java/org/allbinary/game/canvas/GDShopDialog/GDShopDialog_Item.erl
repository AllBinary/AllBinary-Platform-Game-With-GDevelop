% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDShopDialog
% import java.util.ArrayList
% import java.util.HashMap
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDWorldImage
% import org.json.me.JSONObject
% import org.allbinary.game.canvas.GDShopDialog

-module('GDShopDialog_Item').
-allbinary_package('org.allbinary.game.canvas.GDShopDialog').
-allbinary_java_name('Item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, title, undefined),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, icon, undefined),
    allbinary_java:init_field(This, category, undefined),
    allbinary_java:init_field(This, base, 0),
    erlang:put({This,currency}, "Coins"),
    erlang:put({This,lockReason}, ""),
    erlang:put({This,multiplier}, 1.0),
    allbinary_java:init_field(This, level, 0),
    erlang:put({This,max}, 1),
    allbinary_java:init_field(This, equip, false),
    allbinary_java:init_field(This, locked, false),
    ok.

'$fields'() -> [id, title, description, icon, category, base, currency, lockReason, multiplier, level, max, equip, locked].


new(Id, Title, Description, Price, Icon, Category) when (is_list(Id) orelse Id =:= undefined), (is_list(Title) orelse Title =:= undefined), (is_list(Description) orelse Description =:= undefined), is_integer(Price), (is_list(Icon) orelse Icon =:= undefined), (is_list(Category) orelse Category =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id, Title, Description, Price, Icon, Category),
    This.

'$init'(This, Id, Title, Description, Price, Icon, Category) when (is_list(Id) orelse Id =:= undefined), (is_list(Title) orelse Title =:= undefined), (is_list(Description) orelse Description =:= undefined), is_integer(Price), (is_list(Icon) orelse Icon =:= undefined), (is_list(Category) orelse Category =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, id}, Id),
        allbinary_java:rput({This, title}, Title),
        allbinary_java:rput({This, description}, Description),
        erlang:put({This, base}, erlang:max(0, Price)),
        allbinary_java:rput({This, icon}, Icon),
        allbinary_java:rput({This, category}, Category).

price(This) ->
        trunc(erlang:min('Integer':'MAX_VALUE'(), erlang:round((erlang:get({This, base}) * math:pow(erlang:get({This, multiplier}), erlang:get({This, level})))))).

maxed(This) ->
        ((erlang:get({This, max}) > 0) andalso (erlang:get({This, level}) >= erlang:get({This, max}))).

