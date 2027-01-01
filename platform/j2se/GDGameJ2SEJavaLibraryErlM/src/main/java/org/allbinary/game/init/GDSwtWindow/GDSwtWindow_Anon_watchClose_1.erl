% Generated Code Do Not Modify
% package org.allbinary.game.init.GDSwtWindow
% import org.allbinary.game.canvas.GDProjectEditor
% import org.allbinary.game.layout.GDWindow
% import org.eclipse.swt.SWT
% import org.eclipse.swt.widgets.Display
% import org.eclipse.swt.widgets.Event
% import org.eclipse.swt.widgets.Listener
% import org.eclipse.swt.widgets.JShell
% import org.allbinary.game.init.GDSwtWindow

-module('GDSwtWindow_Anon_watchClose_1').
-allbinary_package('org.allbinary.game.init.GDSwtWindow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    allbinary_java:init_field(This, display, undefined),
    allbinary_java:init_field(This, jouter, undefined),
    ok.

'$fields'() -> [display, jouter].


new(Display, Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Display, Jouter),
    This.

'$init'(This, Display, Jouter) ->
    init_fields(This),
        allbinary_java:rput({This, display}, Display),
        allbinary_java:rput({This, jouter}, Jouter).

run(This) ->
        (fun(Target_N65961) -> (erlang:get({Target_N65961, '$class'})):watch(Target_N65961, erlang:get({This, display})) end)(erlang:get({This, jouter})).

