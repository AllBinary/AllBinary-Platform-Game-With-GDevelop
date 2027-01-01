% Generated Code Do Not Modify
% package org.allbinary.game.canvas

-module('GDPreview').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, service}, 'GDPreview':new()),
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
        allbinary_java:rput(allbinary_java:static_key('GDPreview', service), Service).

getInstance() ->
        erlang:get(allbinary_java:static_key('GDPreview', service)).

load(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        ok.

show(This) ->
        ok.

show(This, Path, Text) when (is_list(Path) orelse Path =:= undefined), (is_list(Text) orelse Text =:= undefined) ->
        ok.

