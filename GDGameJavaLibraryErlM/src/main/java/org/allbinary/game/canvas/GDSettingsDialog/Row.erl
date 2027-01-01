% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDSettingsDialog
% import java.util.ArrayList
% import java.util.HashMap
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.json.me.JSONObject
% import org.allbinary.game.canvas.GDSettingsDialog
% import org.allbinary.game.canvas.GDSettingsDialog.GDSettingsDialog_Item

-module('Row').
-allbinary_package('org.allbinary.game.canvas.GDSettingsDialog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, item, undefined),
    allbinary_java:init_field(This, caption, undefined),
    allbinary_java:init_field(This, category, undefined),
    erlang:put({This,description}, ""),
    ok.

'$fields'() -> [item, caption, category, description].


new(Item, Caption, Category) when (is_list(Caption) orelse Caption =:= undefined), (is_list(Category) orelse Category =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Item, Caption, Category),
    This.

'$init'(This, Item, Caption, Category) when (is_list(Caption) orelse Caption =:= undefined), (is_list(Category) orelse Category =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, item}, Item),
        allbinary_java:rput({This, caption}, Caption),
        allbinary_java:rput({This, category}, Category).

