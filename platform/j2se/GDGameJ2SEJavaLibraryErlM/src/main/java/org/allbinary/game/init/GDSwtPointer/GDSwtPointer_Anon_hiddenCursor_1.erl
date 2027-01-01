% Generated Code Do Not Modify
% package org.allbinary.game.init.GDSwtPointer
% import org.allbinary.game.layout.GDPointer
% import org.eclipse.swt.SWT
% import org.eclipse.swt.graphics.Cursor
% import org.eclipse.swt.graphics.ImageData
% import org.eclipse.swt.graphics.PaletteData
% import org.eclipse.swt.widgets.Display
% import org.eclipse.swt.widgets.Event
% import org.eclipse.swt.widgets.Listener
% import org.eclipse.swt.widgets.JShell
% import org.allbinary.game.init.GDSwtPointer

-module('GDSwtPointer_Anon_hiddenCursor_1').
-allbinary_package('org.allbinary.game.init.GDSwtPointer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['Listener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Listener', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, hidden, undefined),
    ok.

'$fields'() -> [hidden].


new(Hidden) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hidden),
    This.

'$init'(This, Hidden) ->
        'Listener':'$init'(This),
        init_fields(This),
        allbinary_java:rput({This, hidden}, Hidden).

handleEvent(This, Event) ->
        (fun(Target_N65961) -> (erlang:get({Target_N65961, '$class'})):dispose(Target_N65961) end)(erlang:get({This, hidden})).

