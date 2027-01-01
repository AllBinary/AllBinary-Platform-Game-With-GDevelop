% Generated Code Do Not Modify
% package org.allbinary.game.layout
% import java.io.File

-module('GDScreenshot').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, backend}, 'GDScreenshot':new()),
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
        allbinary_java:rput(allbinary_java:static_key('GDScreenshot', backend), Service).

getInstance() ->
        erlang:get(allbinary_java:static_key('GDScreenshot', backend)).

desktopPath(This) ->
        (fun(Target_N65803) -> (erlang:get({Target_N65803, '$class'})):getPath(Target_N65803) end)('JavaFile':new('System':getProperty("user.home"), "Desktop")).

% throws Exception
save(This, Filename) when (is_list(Filename) orelse Filename =:= undefined) ->
        erlang:error({'UnsupportedOperationException', "No screenshot backend installed"}).

