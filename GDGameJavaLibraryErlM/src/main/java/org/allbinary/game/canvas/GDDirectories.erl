% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.logic.io.file.FileSystem

-module('GDDirectories').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'OK'}, "ok"),
    erlang:put({?MODULE, 'ERROR'}, "error"),
    allbinary_java:rput({?MODULE, service}, 'GDDirectories':new()),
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
        allbinary_java:rput(allbinary_java:static_key('GDDirectories', service), Service).

getInstance() ->
        erlang:get(allbinary_java:static_key('GDDirectories', service)).

desktopPath(This) ->
        'FileSystem':'DesktopPath'().

documentsPath(This) ->
        "".

makeDirectory(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        false.

