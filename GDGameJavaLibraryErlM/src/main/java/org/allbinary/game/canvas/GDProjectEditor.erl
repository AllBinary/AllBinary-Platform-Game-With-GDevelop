% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics

-module('GDProjectEditor').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, service}, 'GDProjectEditor':new()),
    ok.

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


install(Service) ->
        allbinary_java:rput(allbinary_java:static_key('GDProjectEditor', service), Service).

getInstance() ->
        erlang:get(allbinary_java:static_key('GDProjectEditor', service)).

run(This, Command, Argument) when (is_list(Command) orelse Command =:= undefined), (is_list(Argument) orelse Argument =:= undefined) ->
        "".

text(This, Part, Row, Key) when (is_list(Part) orelse Part =:= undefined), is_integer(Row), (is_list(Key) orelse Key =:= undefined) ->
        "".

number(This, Part, Row, Key) when (is_list(Part) orelse Part =:= undefined), is_integer(Row), (is_list(Key) orelse Key =:= undefined) ->
        0.

mayClose(This) ->
        true.

paintPart(This, Graphics, Part, X, Y, Width, Height) when (is_list(Part) orelse Part =:= undefined), is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        ok.

