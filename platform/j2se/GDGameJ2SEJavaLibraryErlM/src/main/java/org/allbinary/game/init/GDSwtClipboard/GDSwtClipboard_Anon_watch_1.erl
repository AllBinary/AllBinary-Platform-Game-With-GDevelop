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

-module('GDSwtClipboard_Anon_watch_1').
-allbinary_package('org.allbinary.game.init.GDSwtClipboard').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['Listener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Listener', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, display, undefined),
    ok.

'$fields'() -> [display].


new(Display) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Display),
    This.

'$init'(This, Display) ->
        'Listener':'$init'(This),
        init_fields(This),
        allbinary_java:rput({This, display}, Display).

handleEvent(This, Event) ->
        case 'GDSwtClipboard':isTaken(erlang:get({This, display}), Event) of
            true ->
            allbinary_java:took({Event, type}, allbinary_java:handout(allbinary_java:static_key('SWT', 'None'))),
            erlang:put({Event, doit}, false);
            false -> ok
        end.

