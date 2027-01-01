% Generated Code Do Not Modify
% package org.allbinary.game.layer.GDWorldImage
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDWorldImage

-module('Source').
-allbinary_package('org.allbinary.game.layer.GDWorldImage').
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
load(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        'MidpImage':createImage(allbinary_java:string_concat(["/", Resource])).

