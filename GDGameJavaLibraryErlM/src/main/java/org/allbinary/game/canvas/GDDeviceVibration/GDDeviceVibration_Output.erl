% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDDeviceVibration
% import org.allbinary.game.canvas.GDDeviceVibration

-module('GDDeviceVibration_Output').
-allbinary_package('org.allbinary.game.canvas.GDDeviceVibration').
-allbinary_java_name('Output').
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


vibrate(This, Milliseconds) when is_integer(Milliseconds) ->
        ok.

