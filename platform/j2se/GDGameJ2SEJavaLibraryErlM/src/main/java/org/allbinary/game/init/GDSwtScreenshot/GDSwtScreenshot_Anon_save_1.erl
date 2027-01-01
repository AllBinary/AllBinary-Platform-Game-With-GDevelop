% Generated Code Do Not Modify
% package org.allbinary.game.init.GDSwtScreenshot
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
% import org.allbinary.game.init.GDSwtScreenshot

-module('GDSwtScreenshot_Anon_save_1').
-allbinary_package('org.allbinary.game.init.GDSwtScreenshot').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    allbinary_java:init_field(This, loader, undefined),
    ok.

'$fields'() -> [loader].


new(Loader) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Loader),
    This.

'$init'(This, Loader) ->
    init_fields(This),
        allbinary_java:rput({This, loader}, Loader).

run(This) ->
        Device = (fun(Target_N66014) -> (erlang:get({Target_N66014, '$class'})):getDeviceDisplay(Target_N66014) end)('DeviceFactory':getDevice()),
        Frame = (erlang:get({Device, '$class'})):getDisplayImage(Device),
        case ((Frame =:= undefined) orelse (fun(Target_N66136) -> (erlang:get({Target_N66136, '$class'})):isDisposed(Target_N66136) end)(erlang:get({Frame, image}))) of
            true ->
            erlang:error({'IllegalStateException', "No game frame available"});
            false -> ok
        end,
        erlang:put({erlang:get({This, loader}), data}, array:from_list([allbinary_java:rc_slot((fun(Target_N66231) -> (erlang:get({Target_N66231, '$class'})):getImageData(Target_N66231) end)(erlang:get({Frame, image})))])).

