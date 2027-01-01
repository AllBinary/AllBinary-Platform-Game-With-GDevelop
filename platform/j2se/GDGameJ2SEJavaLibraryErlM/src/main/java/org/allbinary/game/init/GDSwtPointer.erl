% Generated Code Do Not Modify
% package org.allbinary.game.init
% import org.allbinary.game.layout.GDPointer
% import org.eclipse.swt.SWT
% import org.eclipse.swt.graphics.Cursor
% import org.eclipse.swt.graphics.ImageData
% import org.eclipse.swt.graphics.PaletteData
% import org.eclipse.swt.widgets.Display
% import org.eclipse.swt.widgets.Event
% import org.eclipse.swt.widgets.Listener
% import org.eclipse.swt.widgets.JShell
% import org.allbinary.game.init.GDSwtPointer.GDSwtPointer_Anon_watchButtons_1
% import org.allbinary.game.init.GDSwtPointer.GDSwtPointer_Anon_track_1
% import org.allbinary.game.init.GDSwtPointer.GDSwtPointer_Anon_updateCursor_1
% import org.allbinary.game.init.GDSwtPointer.GDSwtPointer_Anon_hiddenCursor_1

-module('GDSwtPointer').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDPointer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDPointer', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'tracking_pGDSwtPointer', false),
    ok.

'$fields'() -> ['tracking_pGDSwtPointer'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDPointer':'$init'(This),
    init_fields(This).


watchButtons(This) ->
        try
        Display = 'Display':getDefault(),
        case (erlang:get({Display, '$class'})):isDisposed(Display) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({Display, '$class'})):asyncExec(Display, 'GDSwtPointer_Anon_watchButtons_1':new(Display, This))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

track(This, Display) ->
        try
        case (erlang:get({This, 'tracking_pGDSwtPointer'}) orelse (erlang:get({Display, '$class'})):isDisposed(Display)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'tracking_pGDSwtPointer'}, true),
        (erlang:get({Display, '$class'})):addFilter(Display, allbinary_java:handout(allbinary_java:static_key('SWT', 'MouseDown')), 'GDSwtPointer_Anon_track_1':new(This))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateCursor(This, Show) when is_boolean(Show) ->
        try
        Display = 'Display':getDefault(),
        case (erlang:get({Display, '$class'})):isDisposed(Display) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({Display, '$class'})):asyncExec(Display, 'GDSwtPointer_Anon_updateCursor_1':new(Display, Show, This))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
updateCursor(This, Argument1) ->
    'GDPointer':updateCursor(This, Argument1).

updateShells(This, Display, Show) when is_boolean(Show) ->
        Key = (erlang:get({'GDSwtPointer', '$class'})):getName('GDSwtPointer'),
        lists:foreach(fun(Shell) ->
            try
            case ((erlang:get({Shell, '$class'})):isDisposed(Shell) orelse ((erlang:get({Shell, '$class'})):getParent(Shell) =/= undefined)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case Show of
                true ->
                case allbinary_java:instance_of((erlang:get({Shell, '$class'})):getData(Shell, Key), 'Cursor') of
                    true ->
                    (erlang:get({Shell, '$class'})):setCursor(Shell, (erlang:get({Shell, '$class'})):getData(Shell, allbinary_java:string_concat([Key, ".original"])));
                    false -> ok
                end;
                false ->
                case (not allbinary_java:instance_of((erlang:get({Shell, '$class'})):getData(Shell, Key), 'Cursor')) of
                    true ->
                    (erlang:get({Shell, '$class'})):setData(Shell, Key, (erlang:get({This, '$class'})):hiddenCursor(This, Display, Shell));
                    false -> ok
                end,
                case ((erlang:get({Shell, '$class'})):getCursor(Shell) =/= (erlang:get({Shell, '$class'})):getData(Shell, Key)) of
                    true ->
                    (erlang:get({Shell, '$class'})):setData(Shell, allbinary_java:string_concat([Key, ".original"]), (erlang:get({Shell, '$class'})):getCursor(Shell)),
                    (erlang:get({Shell, '$class'})):setCursor(Shell, (erlang:get({Shell, '$class'})):getData(Shell, Key));
                    false -> ok
                end
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list((erlang:get({Display, '$class'})):getShells(Display)));
updateShells(This, Argument1, Argument2) ->
    'GDPointer':updateShells(This, Argument1, Argument2).

hiddenCursor(This, Display, Shell) ->
        Image = 'ImageData':new(16, 16, 24, 'PaletteData':new(16#ff0000, 16#ff00, 16#ff)),
        erlang:put({Image, alphaData}, array:new(256, {default, 0})),
        Hidden = 'Cursor':new(Display, Image, 0, 0),
        (erlang:get({Shell, '$class'})):addListener(Shell, allbinary_java:handout(allbinary_java:static_key('SWT', 'Dispose')), 'GDSwtPointer_Anon_hiddenCursor_1':new(Hidden)),
        Hidden.

