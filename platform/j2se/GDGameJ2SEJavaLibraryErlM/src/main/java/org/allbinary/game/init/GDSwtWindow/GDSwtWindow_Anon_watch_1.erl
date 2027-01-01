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

-module('GDSwtWindow_Anon_watch_1').
-allbinary_package('org.allbinary.game.init.GDSwtWindow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['Listener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Listener', Function, Arguments).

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
        'Listener':'$init'(This),
        init_fields(This).

handleEvent(This, Event) ->
        try
        case (not allbinary_java:instance_of(erlang:get({Event, widget}), 'JShell')) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Shell = allbinary_java:handout({Event, widget}),
        case (((erlang:get({Shell, '$class'})):getParent(Shell) =/= undefined) orelse (fun(Target_N65974) -> (erlang:get({Target_N65974, '$class'})):mayClose(Target_N65974) end)('GDProjectEditor':getInstance())) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({Event, doit}, false),
        allbinary_java:took({Event, type}, allbinary_java:handout(allbinary_java:static_key('SWT', 'None'))),
        case (erlang:get({Shell, '$class'})):getMinimized(Shell) of
            true ->
            (erlang:get({Shell, '$class'})):setMinimized(Shell, false);
            false -> ok
        end,
        (erlang:get({Shell, '$class'})):setActive(Shell)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

