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

-module('GDSwtPointer_Anon_track_1').
-allbinary_package('org.allbinary.game.init.GDSwtPointer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['Listener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Listener', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.

'$fields'() -> [jouter].


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'Listener':'$init'(This),
        init_fields(This),
        allbinary_java:rput({This, jouter}, Jouter).

handleEvent(This, Event) ->
        (fun(Target_N65957) -> (erlang:get({Target_N65957, '$class'})):recordButton(Target_N65957, allbinary_java:handout({Event, button})) end)(erlang:get({This, jouter})).

