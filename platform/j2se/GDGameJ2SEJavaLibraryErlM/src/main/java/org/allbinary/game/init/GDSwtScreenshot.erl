% Generated Code Do Not Modify
% package org.allbinary.game.init
% import java.nio.file.Files
% import java.nio.file.Path
% import java.nio.file.Paths
% import org.allbinary.game.layout.GDScreenshot
% import org.eclipse.swt.SWT
% import org.eclipse.swt.graphics.ImageData
% import org.eclipse.swt.graphics.ImageLoader
% import org.eclipse.swt.widgets.Display
% import org.microemu.device.DeviceFactory
% import org.microemu.device.swt.SwtDeviceDisplay
% import org.microemu.device.swt.SwtMutableImage
% import org.allbinary.game.init.GDSwtScreenshot.GDSwtScreenshot_Anon_save_1

-module('GDSwtScreenshot').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDScreenshot']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDScreenshot', Function, Arguments).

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
    'GDScreenshot':'$init'(This),
    init_fields(This).


% throws Exception
save(This, Filename) when (is_list(Filename) orelse Filename =:= undefined) ->
        Target = (fun(Target_N65943) -> (erlang:get({Target_N65943, '$class'})):normalize(Target_N65943) end)((fun(Target_N65950) -> (erlang:get({Target_N65950, '$class'})):toAbsolutePath(Target_N65950) end)('Paths':get(Filename))),
        Display = 'Display':getDefault(),
        Loader = 'ImageLoader':new(),
        (erlang:get({Display, '$class'})):syncExec(Display, 'GDSwtScreenshot_Anon_save_1':new(Loader)),
        'Files':createDirectories((erlang:get({Target, '$class'})):getParent(Target)),
        (erlang:get({Loader, '$class'})):save(Loader, (erlang:get({Target, '$class'})):toString(Target), allbinary_java:handout(allbinary_java:static_key('SWT', 'IMAGE_PNG')));
save(This, Argument1) ->
    'GDScreenshot':save(This, Argument1).

