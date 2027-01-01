% Generated Code Do Not Modify
% package org.allbinary.game.init
% import org.allbinary.game.canvas.GDTextInputFocus
% import org.allbinary.game.layout.GDClipboard
% import org.eclipse.swt.SWT
% import org.eclipse.swt.dnd.Clipboard
% import org.eclipse.swt.dnd.TextTransfer
% import org.eclipse.swt.dnd.Transfer
% import org.eclipse.swt.widgets.Display
% import org.eclipse.swt.widgets.Event
% import org.eclipse.swt.widgets.Listener
% import org.allbinary.game.init.GDSwtClipboard.GDSwtClipboard_Anon_watchPaste_1
% import org.allbinary.game.init.GDSwtClipboard.GDSwtClipboard_Anon_watch_1

-module('GDSwtClipboard').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDClipboard']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDClipboard', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'isWatching_pGDSwtClipboard', false),
    ok.

'$fields'() -> ['isWatching_pGDSwtClipboard'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDClipboard':'$init'(This),
    init_fields(This).


watchPaste(This) ->
        try
        Display = 'Display':getDefault(),
        case (erlang:get({Display, '$class'})):isDisposed(Display) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({Display, '$class'})):asyncExec(Display, 'GDSwtClipboard_Anon_watchPaste_1':new(Display, This))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

watch(This, Display) ->
        try
        case (erlang:get({This, 'isWatching_pGDSwtClipboard'}) orelse (erlang:get({Display, '$class'})):isDisposed(Display)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'isWatching_pGDSwtClipboard'}, true),
        (erlang:get({Display, '$class'})):addFilter(Display, allbinary_java:handout(allbinary_java:static_key('SWT', 'KeyDown')), 'GDSwtClipboard_Anon_watch_1':new(Display))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isTaken(Display, Event) ->
        try
        Keys = (erlang:get({Event, stateMask}) band erlang:get(allbinary_java:static_key('SWT', 'MODIFIER_MASK'))),
        IsControl = ((Keys =:= erlang:get(allbinary_java:static_key('SWT', 'MOD1'))) orelse (Keys =:= ((erlang:get(allbinary_java:static_key('SWT', 'MOD1')) bor erlang:get(allbinary_java:static_key('SWT', 'SHIFT')))))),
        case (((Keys =:= erlang:get(allbinary_java:static_key('SWT', 'MOD1'))) andalso (erlang:get({Event, keyCode}) =:= $v)) orelse ((Keys =:= erlang:get(allbinary_java:static_key('SWT', 'SHIFT'))) andalso (erlang:get({Event, keyCode}) =:= erlang:get(allbinary_java:static_key('SWT', 'INSERT'))))) of
            true ->
            throw({'$return', 'GDSwtClipboard':paste(Display)});
            false -> ok
        end,
        case ((Keys =:= erlang:get(allbinary_java:static_key('SWT', 'MOD1'))) andalso (((erlang:get({Event, keyCode}) =:= $c) orelse (erlang:get({Event, keyCode}) =:= $x)))) of
            true ->
            Text = (fun(Target_N66752) -> (erlang:get({Target_N66752, '$class'})):copy(Target_N66752, (erlang:get({Event, keyCode}) =:= $x)) end)('GDTextInputFocus':getInstance()),
            case (string:length(Text) > 0) of
                true ->
                'GDSwtClipboard':copy(Display, Text),
                throw({'$return', true});
                false -> ok
            end;
            false -> ok
        end,
        Typed = case ((IsControl andalso (erlang:get({Event, keyCode}) > 31)) andalso (erlang:get({Event, keyCode}) < 127)) of true -> trunc(allbinary_java:handout({Event, keyCode})); false -> allbinary_java:handout({Event, character}) end,
        (fun(Target_N67055) -> (erlang:get({Target_N67055, '$class'})):key(Target_N67055, 'GDSwtClipboard':key(allbinary_java:handout({Event, keyCode})), case ((Typed < 32) orelse (Typed =:= 127)) of true -> ((0) band 16#FFFF); false -> Typed end, (((Keys band erlang:get(allbinary_java:static_key('SWT', 'SHIFT')))) =/= 0), IsControl) end)('GDTextInputFocus':getInstance())
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

key(Code) when is_integer(Code) ->
        try
        case (Code =:= erlang:get(allbinary_java:static_key('SWT', 'BS'))) of
            true ->
            throw({'$return', allbinary_java:handout(allbinary_java:static_key('GDTextInputFocus', 'KEY_BACKSPACE'))});
            false -> ok
        end,
        case (Code =:= erlang:get(allbinary_java:static_key('SWT', 'DEL'))) of
            true ->
            throw({'$return', allbinary_java:handout(allbinary_java:static_key('GDTextInputFocus', 'KEY_DELETE'))});
            false -> ok
        end,
        case (Code =:= erlang:get(allbinary_java:static_key('SWT', 'ARROW_LEFT'))) of
            true ->
            throw({'$return', allbinary_java:handout(allbinary_java:static_key('GDTextInputFocus', 'KEY_LEFT'))});
            false -> ok
        end,
        case (Code =:= erlang:get(allbinary_java:static_key('SWT', 'ARROW_RIGHT'))) of
            true ->
            throw({'$return', allbinary_java:handout(allbinary_java:static_key('GDTextInputFocus', 'KEY_RIGHT'))});
            false -> ok
        end,
        case (Code =:= erlang:get(allbinary_java:static_key('SWT', 'HOME'))) of
            true ->
            throw({'$return', allbinary_java:handout(allbinary_java:static_key('GDTextInputFocus', 'KEY_HOME'))});
            false -> ok
        end,
        case (Code =:= erlang:get(allbinary_java:static_key('SWT', 'END'))) of
            true ->
            throw({'$return', allbinary_java:handout(allbinary_java:static_key('GDTextInputFocus', 'KEY_END'))});
            false -> ok
        end,
        case ((Code =:= erlang:get(allbinary_java:static_key('SWT', 'CR'))) orelse (Code =:= erlang:get(allbinary_java:static_key('SWT', 'KEYPAD_CR')))) of
            true ->
            throw({'$return', allbinary_java:handout(allbinary_java:static_key('GDTextInputFocus', 'KEY_ENTER'))});
            false -> ok
        end,
        case (Code =:= erlang:get(allbinary_java:static_key('SWT', 'ESC'))) of true -> allbinary_java:handout(allbinary_java:static_key('GDTextInputFocus', 'KEY_ESCAPE')); false -> allbinary_java:handout(allbinary_java:static_key('GDTextInputFocus', 'KEY_NONE')) end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
key(Argument1) ->
    'GDClipboard':key(Argument1).

copy(Display, Text) when (is_list(Text) orelse Text =:= undefined) ->
        Clipboard = 'Clipboard':new(Display),
        try
            (erlang:get({Clipboard, '$class'})):setContents(Clipboard, array:from_list([allbinary_java:rc_slot(Text)]), array:from_list([allbinary_java:rc_slot('TextTransfer':getInstance())]))
        after
            (erlang:get({Clipboard, '$class'})):dispose(Clipboard)
        end;
copy(Argument1, Argument2) ->
    'GDClipboard':copy(Argument1, Argument2).

paste(Display) ->
        try
        Clipboard = 'Clipboard':new(Display),
        try
            Text = (erlang:get({Clipboard, '$class'})):getContents(Clipboard, 'TextTransfer':getInstance()),
            throw({'$return', (fun(Target_N68324) -> (erlang:get({Target_N68324, '$class'})):paste(Target_N68324, case (Text =:= undefined) of true -> ""; false -> Text end) end)('GDTextInputFocus':getInstance())})
        after
            (erlang:get({Clipboard, '$class'})):dispose(Clipboard)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

