% Generated Code Do Not Modify
% package org.allbinary.game.init.GDSwtCameraProjection
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDCameraProjection
% import org.allbinary.game.layout.GDUtil
% import org.eclipse.swt.graphics.Transform
% import org.eclipse.swt.graphics.ImageData
% import org.microemu.device.swt.SwtMutableImage
% import org.eclipse.swt.widgets.Display
% import org.microemu.device.swt.SwtDisplayGraphics
% import org.allbinary.game.init.GDSwtCameraProjection

-module('WidthGraphics').
-allbinary_package('org.allbinary.game.init.GDSwtCameraProjection').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['SwtDisplayGraphics']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SwtDisplayGraphics', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'scale_pWidthGraphics', 0.0),
    allbinary_java:init_field(This, 'origin_pWidthGraphics', 0),
    ok.

'$fields'() -> ['scale_pWidthGraphics', 'origin_pWidthGraphics'].


new(Graphics, Scale, Origin) when is_number(Scale), is_integer(Origin) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Graphics, Scale, Origin),
    This.

'$init'(This, Graphics, Scale, Origin) when is_number(Scale), is_integer(Origin) ->
        'SwtDisplayGraphics':'$init'(This, allbinary_java:handout({Graphics, g}), (erlang:get({Graphics, '$class'})):getImage(Graphics)),
        init_fields(This),
        erlang:put({This, 'scale_pWidthGraphics'}, Scale),
        erlang:put({This, 'origin_pWidthGraphics'}, Origin).

drawImage(This, Image, X, Y, Anchor) when is_integer(X), is_integer(Y), is_integer(Anchor) ->
        try
        SourceWidth = (erlang:get({Image, '$class'})):getWidth(Image),
        Height = (erlang:get({Image, '$class'})):getHeight(Image),
        Width = erlang:round((float(SourceWidth) * erlang:get({This, 'scale_pWidthGraphics'}))),
        case (Width =< 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Left = (erlang:get({This, 'origin_pWidthGraphics'}) + erlang:round((float(((((X - erlang:get({This, 'origin_pWidthGraphics'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * erlang:get({This, 'scale_pWidthGraphics'})))),
        Dx = case (((Anchor band erlang:get(allbinary_java:static_key('Graphics', 'RIGHT')))) =/= 0) of true -> Width; false -> case (((Anchor band erlang:get(allbinary_java:static_key('Graphics', 'HCENTER')))) =/= 0) of true -> (Width div 2); false -> 0 end end,
        Dy = case (((Anchor band erlang:get(allbinary_java:static_key('Graphics', 'BOTTOM')))) =/= 0) of true -> Height; false -> case (((Anchor band erlang:get(allbinary_java:static_key('Graphics', 'VCENTER')))) =/= 0) of true -> (Height div 2); false -> 0 end end,
        (fun(Target_N66722) -> (erlang:get({Target_N66722, '$class'})):drawImage(Target_N66722, (erlang:get({Image, '$class'})):getImage(Image), 0, 0, SourceWidth, Height, (((Left - Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y - Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Width, Height) end)(erlang:get({This, g}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
drawImage(This, Argument1, Argument2, Argument3, Argument4) ->
    'SwtDisplayGraphics':drawImage(This, Argument1, Argument2, Argument3, Argument4).

