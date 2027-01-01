% Generated Code Do Not Modify
% package org.allbinary.game.init
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDCameraProjection
% import org.allbinary.game.layout.GDUtil
% import org.eclipse.swt.graphics.Transform
% import org.eclipse.swt.graphics.ImageData
% import org.microemu.device.swt.SwtMutableImage
% import org.eclipse.swt.widgets.Display
% import org.microemu.device.swt.SwtDisplayGraphics
% import org.allbinary.game.init.GDSwtCameraProjection.WidthGraphics

-module('GDSwtCameraProjection').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDCameraProjection']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDCameraProjection', Function, Arguments).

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
    'GDCameraProjection':'$init'(This),
    init_fields(This).


readFrame(This, Graphics, Pixels, Width, Height) when (is_tuple(Pixels) orelse Pixels =:= undefined), is_integer(Width), is_integer(Height) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65873'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65873'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65873', pixels}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N65873', pixels}, Pixels),
        try
        case (not allbinary_java:instance_of(Graphics, 'SwtDisplayGraphics')) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Display = Graphics,
        case (not allbinary_java:instance_of((erlang:get({Display, '$class'})):getImage(Display), 'SwtMutableImage')) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Image = (erlang:get({Display, '$class'})):getImage(Display),
        case (((erlang:get({Image, '$class'})):getWidth(Image) < Width) orelse ((erlang:get({Image, '$class'})):getHeight(Image) < Height)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Data = (fun(Target_N66201) -> (erlang:get({Target_N66201, '$class'})):getImageData(Target_N66201) end)(((erlang:get({Image, '$class'})):getImage(Image))),
        case (not erlang:get({erlang:get({Data, palette}), isDirect})) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        lists:foreach(fun(Y) ->
            begin erlang:erase({'$out_array', 'getPixels', 5, 4}), erlang:put({'$out_array_taking', 'getPixels', 5, 4}, true), OutArrayCall_N66352 = (erlang:get({Data, '$class'})):getPixels(Data, 0, Y, Width, allbinary_java:handout({local, ?MODULE, 'N65873', pixels}), (((Y * Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:erase({'$out_array_taking', 'getPixels', 5, 4}), case erlang:erase({'$out_array', 'getPixels', 5, 4}) of undefined -> ok; OutArray_N66389 -> allbinary_java:out_array_back({local, ?MODULE, 'N65873', pixels}, OutArray_N66389), erlang:put({'$out_array', 'readFrame', 4, 2}, OutArray_N66389) end, OutArrayCall_N66352 end
        end, allbinary_java:seq(0, Height - 1)),
        Red = allbinary_java:handout({erlang:get({Data, palette}), redMask}),
        Green = allbinary_java:handout({erlang:get({Data, palette}), greenMask}),
        Blue = allbinary_java:handout({erlang:get({Data, palette}), blueMask}),
        case (((Red =/= 16#ff0000) orelse (Green =/= 16#ff00)) orelse (Blue =/= 16#ff)) of
            true ->
            R = 'Integer':numberOfTrailingZeros(Red),
            G = 'Integer':numberOfTrailingZeros(Green),
            B = 'Integer':numberOfTrailingZeros(Blue),
            lists:foreach(fun(I) ->
                Pixel = array:get(I, erlang:get({local, ?MODULE, 'N65873', pixels})),
                erlang:put({local, ?MODULE, 'N65873', pixels}, array:set(I, ((((((((((((Pixel band Red))) band 16#FFFFFFFF) bsr (R))) bsl 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor ((((((((((Pixel band Green))) band 16#FFFFFFFF) bsr (G))) bsl 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor ((((((Pixel band Blue))) band 16#FFFFFFFF) bsr (B)))), erlang:get({local, ?MODULE, 'N65873', pixels}))), erlang:put({'$out_array', 'readFrame', 4, 2}, erlang:get({local, ?MODULE, 'N65873', pixels}))
            end, allbinary_java:seq(0, (((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - 1));
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue
        after
            case erlang:get({'$out_array_taking', 'readFrame', 4, 2}) of true -> erlang:put({'$out_array', 'readFrame', 4, 2}, erlang:get({local, ?MODULE, 'N65873', pixels})); _ -> allbinary_java:publish_array_update(Pixels, erlang:get({local, ?MODULE, 'N65873', pixels})) end,
            ok end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65873'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
readFrame(This, Argument1, Argument2, Argument3, Argument4) ->
    'GDCameraProjection':readFrame(This, Argument1, Argument2, Argument3, Argument4).

viewport(This, Graphics, X, Y, ScaleX, ScaleY) when is_integer(X), is_integer(Y), is_number(ScaleX), is_number(ScaleY) ->
        try
        case (not allbinary_java:instance_of(Graphics, 'SwtDisplayGraphics')) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Transform = 'Transform':new('Display':getDefault()),
        try
            (erlang:get({Transform, '$class'})):setElements(Transform, ScaleX, 0, 0, ScaleY, X, Y),
            (fun(Target_N67571) -> (erlang:get({Target_N67571, '$class'})):setTransform(Target_N67571, Transform) end)(erlang:get({(Graphics), g}))
        after
            (erlang:get({Transform, '$class'})):dispose(Transform)
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
viewport(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'GDCameraProjection':viewport(This, Argument1, Argument2, Argument3, Argument4, Argument5).

supportsSliderRotation(This) ->
        true.

rotateSlider(This, Graphics, Zoom, Angle, CenterX, CenterY) when is_number(Zoom), is_integer(Angle), is_integer(CenterX), is_integer(CenterY) ->
        try
        case (not allbinary_java:instance_of(Graphics, 'SwtDisplayGraphics')) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Matrix = 'Transform':new('Display':getDefault()),
        try
            Swt = Graphics,
            Util = 'GDUtil':getInstance(),
            Scale = Zoom,
            (erlang:get({Matrix, '$class'})):setElements(Matrix, Scale, 0, 0, Scale, allbinary_java:divide(((erlang:get({Util, '$class'})):'SceneWindowWidth'(Util) * ((1.0 - Scale))), 2), allbinary_java:divide(((erlang:get({Util, '$class'})):'SceneWindowHeight'(Util) * ((1.0 - Scale))), 2)),
            (erlang:get({Matrix, '$class'})):translate(Matrix, CenterX, CenterY),
            (erlang:get({Matrix, '$class'})):rotate(Matrix, Angle),
            (erlang:get({Matrix, '$class'})):translate(Matrix, (((-CenterX) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((-CenterY) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            (fun(Target_N68387) -> (erlang:get({Target_N68387, '$class'})):setTransform(Target_N68387, Matrix) end)(erlang:get({Swt, g}))
        after
            (erlang:get({Matrix, '$class'})):dispose(Matrix)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
rotateSlider(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'GDCameraProjection':rotateSlider(This, Argument1, Argument2, Argument3, Argument4, Argument5).

supportsWidthScale(This) ->
        true.

scaleWidth(This, Graphics, WidthScale, OriginX) when is_number(WidthScale), is_integer(OriginX) ->
        try
        case (not allbinary_java:instance_of(Graphics, 'SwtDisplayGraphics')) of
            true ->
            throw({'$return', Graphics});
            false -> ok
        end,
        'WidthGraphics':new(Graphics, WidthScale, OriginX)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
scaleWidth(This, Argument1, Argument2, Argument3) ->
    'GDCameraProjection':scaleWidth(This, Argument1, Argument2, Argument3).

reflect(This, Graphics, Zoom, Y, Height) when is_number(Zoom), is_integer(Y), is_integer(Height) ->
        try
        case (not allbinary_java:instance_of(Graphics, 'SwtDisplayGraphics')) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Matrix = 'Transform':new('Display':getDefault()),
        try
            Util = 'GDUtil':getInstance(),
            Scale = Zoom,
            (erlang:get({Matrix, '$class'})):setElements(Matrix, Scale, 0, 0, (-Scale), allbinary_java:divide(((erlang:get({Util, '$class'})):'SceneWindowWidth'(Util) * ((1.0 - Scale))), 2), (allbinary_java:divide(((erlang:get({Util, '$class'})):'SceneWindowHeight'(Util) * ((1.0 - Scale))), 2) + (float((((((2 * Y) + Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * Scale))),
            (fun(Target_N69277) -> (erlang:get({Target_N69277, '$class'})):setTransform(Target_N69277, Matrix) end)(erlang:get({(Graphics), g}))
        after
            (erlang:get({Matrix, '$class'})):dispose(Matrix)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
reflect(This, Argument1, Argument2, Argument3, Argument4) ->
    'GDCameraProjection':reflect(This, Argument1, Argument2, Argument3, Argument4).

transform(This, Graphics, Zoom) when is_number(Zoom) ->
        try
        case (not allbinary_java:instance_of(Graphics, 'SwtDisplayGraphics')) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Matrix = 'Transform':new('Display':getDefault()),
        try
            Util = 'GDUtil':getInstance(),
            Scale = Zoom,
            (erlang:get({Matrix, '$class'})):setElements(Matrix, Scale, 0, 0, Scale, allbinary_java:divide(((erlang:get({Util, '$class'})):'SceneWindowWidth'(Util) * ((1.0 - Scale))), 2), allbinary_java:divide(((erlang:get({Util, '$class'})):'SceneWindowHeight'(Util) * ((1.0 - Scale))), 2)),
            (fun(Target_N69846) -> (erlang:get({Target_N69846, '$class'})):setTransform(Target_N69846, Matrix) end)(erlang:get({(Graphics), g}))
        after
            (erlang:get({Matrix, '$class'})):dispose(Matrix)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
transform(This, Argument1, Argument2) ->
    'GDCameraProjection':transform(This, Argument1, Argument2).

