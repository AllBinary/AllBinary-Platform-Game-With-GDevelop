% Generated Code Do Not Modify
% package org.allbinary.game.layer.GDRichText
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.game.layer.GDGameLayer

-module('GDRichText_Renderer').
-allbinary_package('org.allbinary.game.layer.GDRichText').
-allbinary_java_name('Renderer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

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


paint(This, Style, Graphics, Layer, X, Y) when is_integer(X), is_integer(Y) ->
        false.

