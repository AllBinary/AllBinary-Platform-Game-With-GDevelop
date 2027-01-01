% Generated Code Do Not Modify
% package org.allbinary.game.layout

-module('GDWindow').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, instance}, 'GDWindow':new()),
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


getInstance() ->
        erlang:get(allbinary_java:static_key('GDWindow', instance)).

install(Window) ->
        allbinary_java:rput(allbinary_java:static_key('GDWindow', instance), Window).

watchClose(This) ->
        ok.

close(This) ->
        ok.

