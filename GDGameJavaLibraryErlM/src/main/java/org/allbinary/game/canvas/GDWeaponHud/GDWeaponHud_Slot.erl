% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDWeaponHud
% import java.util.ArrayList
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDWeaponHud

-module('GDWeaponHud_Slot').
-allbinary_package('org.allbinary.game.canvas.GDWeaponHud').
-allbinary_java_name('Slot').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    erlang:put({This,name}, ""),
    allbinary_java:init_field(This, magazine, 0),
    allbinary_java:init_field(This, capacity, 0),
    allbinary_java:init_field(This, reserve, 0),
    allbinary_java:init_field(This, locked, false),
    ok.

'$fields'() -> [name, magazine, capacity, reserve, locked].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


