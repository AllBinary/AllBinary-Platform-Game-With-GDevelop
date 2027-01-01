% Generated Code Do Not Modify
% package org.allbinary.game.layer.GDSkeletalSprite
% import java.util.HashMap
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDSkeletalSprite

-module('Factory').
-allbinary_package('org.allbinary.game.layer.GDSkeletalSprite').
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


% throws Exception
create(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        allbinary_java:handout(allbinary_java:static_key('GDSkeletalSprite', 'EMPTY')).

