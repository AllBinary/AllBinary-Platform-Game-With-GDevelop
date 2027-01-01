% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDQuestUI
% import java.util.ArrayList
% import java.util.LinkedHashMap
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDQuestUI

-module('GDQuestUI_Item').
-allbinary_package('org.allbinary.game.canvas.GDQuestUI').
-allbinary_java_name('Item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, consumable, false),
    allbinary_java:init_field(This, count, 0),
    allbinary_java:init_field(This, equipped, false),
    ok.

'$fields'() -> [name, consumable, count, equipped].


new(Name, Consumable) when (is_list(Name) orelse Name =:= undefined), is_boolean(Consumable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Consumable),
    This.

'$init'(This, Name, Consumable) when (is_list(Name) orelse Name =:= undefined), is_boolean(Consumable) ->
    init_fields(This),
        allbinary_java:rput({This, name}, Name),
        erlang:put({This, consumable}, Consumable).

