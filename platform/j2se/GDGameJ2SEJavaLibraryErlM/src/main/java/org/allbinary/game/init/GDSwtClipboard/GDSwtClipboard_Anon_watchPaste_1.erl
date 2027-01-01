% Generated Code Do Not Modify
% package org.allbinary.game.init.GDSwtClipboard
% import org.allbinary.game.canvas.GDTextInputFocus
% import org.allbinary.game.layout.GDClipboard
% import org.eclipse.swt.SWT
% import org.eclipse.swt.dnd.Clipboard
% import org.eclipse.swt.dnd.TextTransfer
% import org.eclipse.swt.dnd.Transfer
% import org.eclipse.swt.widgets.Display
% import org.eclipse.swt.widgets.Event
% import org.eclipse.swt.widgets.Listener
% import org.allbinary.game.init.GDSwtClipboard

-module('GDSwtClipboard_Anon_watchPaste_1').
-allbinary_package('org.allbinary.game.init.GDSwtClipboard').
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
        (fun(Target_N66020) -> (erlang:get({Target_N66020, '$class'})):watch(Target_N66020, erlang:get({This, display})) end)(erlang:get({This, jouter})).

