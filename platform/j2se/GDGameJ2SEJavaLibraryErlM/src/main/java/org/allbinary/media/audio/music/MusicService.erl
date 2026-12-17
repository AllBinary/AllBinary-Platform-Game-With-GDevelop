% Generated Code Do Not Modify
% package org.allbinary.media.audio.music

-module('MusicService').
-allbinary_package('org.allbinary.media.audio.music').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseMusicService']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseMusicService', Function, Arguments).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseMusicService':'$init'(This),
    init_fields(This).


