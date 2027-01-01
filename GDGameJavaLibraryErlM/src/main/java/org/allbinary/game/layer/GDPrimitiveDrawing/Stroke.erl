% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot 
%   
% Generated Code Do Not Modify
% package org.allbinary.game.layer.GDPrimitiveDrawing
% import java.util.ArrayList
% import java.util.Arrays
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.vector.ARectangleFilledAnimation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.CircularIndexUtil
% import org.allbinary.game.layer.GDPrimitiveDrawing

-module('Stroke').
-allbinary_package('org.allbinary.game.layer.GDPrimitiveDrawing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['Animation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, x1, 0),
    allbinary_java:init_field(This, y1, 0),
    allbinary_java:init_field(This, x2, 0),
    allbinary_java:init_field(This, y2, 0),
    allbinary_java:init_field(This, size, 0),
    allbinary_java:init_field(This, fill, 0),
    allbinary_java:init_field(This, outline, 0),
    allbinary_java:init_field(This, thickness, 0),
    allbinary_java:init_field(This, opacity, 0),
    allbinary_java:init_field(This, circle, false),
    allbinary_java:init_field(This, rectangle, false),
    allbinary_java:init_field(This, outlineAlpha, 0),
    erlang:put({This,'pixels_pStroke'}, array:new(0, {default, 0})),
    ok.

'$fields'() -> [x1, y1, x2, y2, size, fill, outline, thickness, opacity, circle, rectangle, outlineAlpha, 'pixels_pStroke'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Animation':'$init'(This),
    init_fields(This).


paintWithOutline(This, Graphics, Ax, Ay, Bx, By) when is_integer(Ax), is_integer(Ay), is_integer(Bx), is_integer(By) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66127'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66127'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66127', index}]] end,
        try
        try
        SizeRadius = case erlang:get({This, rectangle}) of true -> 0; false -> (case erlang:get({This, circle}) of true -> erlang:get({This, size}); false -> (float(erlang:get({This, size})) * 0.5) end) end,
        Extent = (((trunc(erlang:ceil(SizeRadius)) + erlang:get({This, thickness})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        MinX = erlang:min(Ax, Bx),
        MinY = erlang:min(Ay, By),
        MaxX = erlang:max(Ax, Bx),
        MaxY = erlang:max(Ay, By),
        Left = erlang:max((erlang:get({Graphics, '$class'})):getClipX(Graphics), (((MinX - Extent) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        Top = erlang:max((erlang:get({Graphics, '$class'})):getClipY(Graphics), (((MinY - Extent) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        Right = erlang:min(((erlang:get({Graphics, '$class'})):getClipX(Graphics) + (erlang:get({Graphics, '$class'})):getClipWidth(Graphics)), ((((MaxX + Extent) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        Bottom = erlang:min(((erlang:get({Graphics, '$class'})):getClipY(Graphics) + (erlang:get({Graphics, '$class'})):getClipHeight(Graphics)), ((((MaxY + Extent) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        Width = (((Right - Left) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Height = (((Bottom - Top) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case ((Width =< 0) orelse (Height =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (array:size(erlang:get({This, 'pixels_pStroke'})) < (((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            erlang:put({This, 'pixels_pStroke'}, array:new((((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0}));
            false -> ok
        end,
        Inside = case (erlang:get({This, fill}) < 0) of true -> 0; false -> (((((erlang:get({This, opacity}) bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor ((erlang:get({This, fill}) band 16#ffffff))) end,
        Outside = case (erlang:get({This, outline}) < 0) of true -> 0; false -> (((((erlang:get({This, outlineAlpha}) bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor ((erlang:get({This, outline}) band 16#ffffff))) end,
        Dx = float((((Bx - Ax) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        Dy = float((((By - Ay) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        Length = ((Dx * Dx) + (Dy * Dy)),
        Edge = (SizeRadius + float(erlang:get({This, thickness}))),
        erlang:put({local, ?MODULE, 'N66127', index}, 0),
        lists:foreach(fun(Row) ->
            lists:foreach(fun(Col) ->
                case erlang:get({This, rectangle}) of
                    true ->
                    Distance = erlang:max(erlang:max((((MinX - Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Col - MaxX) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:max((((MinY - Row) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Row - MaxY) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                    OutWriterOld_N68525 = erlang:get({This, 'pixels_pStroke'}),
            erlang:put({This, 'pixels_pStroke'}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N66127', index}), erlang:put({local, ?MODULE, 'N66127', index}, ((erlang:get({local, ?MODULE, 'N66127', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), case (Distance =< 0) of true -> Inside; false -> case (Distance =< erlang:get({This, thickness})) of true -> Outside; false -> 0 end end, erlang:get({This, 'pixels_pStroke'}))), allbinary_java:publish_array_update(OutWriterOld_N68525, erlang:get({This, 'pixels_pStroke'}), {This, 'pixels_pStroke'});
                    false ->
                    S = case (Length == 0.0) of true -> 0; false -> erlang:min(1, erlang:max(0, ((((float(((((Col - Ax) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * Dx) + (float(((((Row - Ay) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * Dy))) / Length))) end,
                    X = (float((((Col - Ax) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (S * Dx)),
                    Y = (float((((Row - Ay) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (S * Dy)),
                    Square = ((X * X) + (Y * Y)),
                    OutWriterOld_N68196 = erlang:get({This, 'pixels_pStroke'}),
            erlang:put({This, 'pixels_pStroke'}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N66127', index}), erlang:put({local, ?MODULE, 'N66127', index}, ((erlang:get({local, ?MODULE, 'N66127', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), case (Square =< (SizeRadius * SizeRadius)) of true -> Inside; false -> case (Square =< (Edge * Edge)) of true -> Outside; false -> 0 end end, erlang:get({This, 'pixels_pStroke'}))), allbinary_java:publish_array_update(OutWriterOld_N68196, erlang:get({This, 'pixels_pStroke'}), {This, 'pixels_pStroke'})
                end
            end, allbinary_java:seq(Left, Right - 1))
        end, allbinary_java:seq(Top, Bottom - 1)),
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N68774 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pStroke'}), 0, Width, Left, Top, Width, Height, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N68791 -> allbinary_java:out_array_back({This, 'pixels_pStroke'}, OutArray_N68791) end, OutArrayCall_N68774 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66127'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
paintWithOutline(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'Animation':paintWithOutline(This, Argument1, Argument2, Argument3, Argument4, Argument5).

paintFill(This, Graphics, Ax, Ay, Bx, By) when is_integer(Ax), is_integer(Ay), is_integer(Bx), is_integer(By) ->
        try
        case ((erlang:get({This, opacity}) =:= 0) orelse (erlang:get({This, fill}) < 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Radius = case erlang:get({This, circle}) of true -> erlang:get({This, size}); false -> (((((erlang:get({This, size}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2) end,
        Left = erlang:max((erlang:get({Graphics, '$class'})):getClipX(Graphics), (erlang:min(Ax, Bx) - Radius)),
        Top = erlang:max((erlang:get({Graphics, '$class'})):getClipY(Graphics), (erlang:min(Ay, By) - Radius)),
        Right = erlang:min(((erlang:get({Graphics, '$class'})):getClipX(Graphics) + (erlang:get({Graphics, '$class'})):getClipWidth(Graphics)), ((erlang:max(Ax, Bx) + Radius) + 1)),
        Bottom = erlang:min(((erlang:get({Graphics, '$class'})):getClipY(Graphics) + (erlang:get({Graphics, '$class'})):getClipHeight(Graphics)), ((erlang:max(Ay, By) + Radius) + 1)),
        Width = (((Right - Left) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Height = (((Bottom - Top) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case ((Width =< 0) orelse (Height =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (array:size(erlang:get({This, 'pixels_pStroke'})) < (((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            erlang:put({This, 'pixels_pStroke'}, array:new((((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0}));
            false -> ok
        end,
        allbinary_java:array_changed({This, 'pixels_pStroke'}, 'Arrays':fill(erlang:get({This, 'pixels_pStroke'}), 0, (((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0)),
        begin erlang:erase({'$out_array', 'raster', 7, 1}), erlang:put({'$out_array_taking', 'raster', 7, 1}, true), OutArrayCall_N70028 = (erlang:get({This, '$class'})):raster(This, allbinary_java:handout({This, 'pixels_pStroke'}), Left, Top, Width, Height, (((Ax - erlang:get({This, x1})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Ay - erlang:get({This, y1})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:erase({'$out_array_taking', 'raster', 7, 1}), case erlang:erase({'$out_array', 'raster', 7, 1}) of undefined -> ok; OutArray_N70040 -> allbinary_java:out_array_back({This, 'pixels_pStroke'}, OutArray_N70040) end, OutArrayCall_N70028 end,
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N70137 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pStroke'}), 0, Width, Left, Top, Width, Height, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N70154 -> allbinary_java:out_array_back({This, 'pixels_pStroke'}, OutArray_N70154) end, OutArrayCall_N70137 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
paintFill(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'Animation':paintFill(This, Argument1, Argument2, Argument3, Argument4, Argument5).

raster(This, Buffer, MinX, MinY, Width, Height, OriginX, OriginY) when (is_tuple(Buffer) orelse Buffer =:= undefined), is_integer(MinX), is_integer(MinY), is_integer(Width), is_integer(Height), is_integer(OriginX), is_integer(OriginY) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70340'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70340'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70340', index}, {local, ?MODULE, 'N70340', buffer}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N70340', buffer}, Buffer),
        try
        case ((erlang:get({This, opacity}) =:= 0) orelse (erlang:get({This, fill}) < 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Ax = (((OriginX + erlang:get({This, x1})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Ay = (((OriginY + erlang:get({This, y1})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Bx = case erlang:get({This, circle}) of true -> Ax; false -> (((OriginX + erlang:get({This, x2})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
        By = case erlang:get({This, circle}) of true -> Ay; false -> (((OriginY + erlang:get({This, y2})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
        Radius = case erlang:get({This, circle}) of true -> erlang:get({This, size}); false -> (((((erlang:get({This, size}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2) end,
        Left = erlang:max(MinX, (erlang:min(Ax, Bx) - Radius)),
        Top = erlang:max(MinY, (erlang:min(Ay, By) - Radius)),
        Right = erlang:min((((MinX + Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((erlang:max(Ax, Bx) + Radius) + 1)),
        Bottom = erlang:min((((MinY + Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((erlang:max(Ay, By) + Radius) + 1)),
        Color = (((((erlang:get({This, opacity}) bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor ((erlang:get({This, fill}) band 16#ffffff))),
        Dx = float((((Bx - Ax) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        Dy = float((((By - Ay) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        Length = ((Dx * Dx) + (Dy * Dy)),
        Extent = case erlang:get({This, circle}) of true -> erlang:get({This, size}); false -> (float(erlang:get({This, size})) * 0.5) end,
        lists:foreach(fun(Row) ->
            erlang:put({local, ?MODULE, 'N70340', index}, (((((((Row - MinY)) * Width) + Left) - MinX) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            lists:foreach(fun(Col) ->
                T = case (Length == 0.0) of true -> 0; false -> erlang:max(0, erlang:min(1, ((((float(((((Col - Ax) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * Dx) + (float(((((Row - Ay) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * Dy))) / Length))) end,
                X = (float((((Col - Ax) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (T * Dx)),
                Y = (float((((Row - Ay) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (T * Dy)),
                case (((X * X) + (Y * Y)) =< (Extent * Extent)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N70340', buffer}, array:set(erlang:get({local, ?MODULE, 'N70340', index}), 'GDPrimitiveDrawing':over(Color, array:get(erlang:get({local, ?MODULE, 'N70340', index}), erlang:get({local, ?MODULE, 'N70340', buffer}))), erlang:get({local, ?MODULE, 'N70340', buffer}))), erlang:put({'$out_array', 'raster', 7, 1}, erlang:get({local, ?MODULE, 'N70340', buffer}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N70340', index}, ((erlang:get({local, ?MODULE, 'N70340', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))
            end, allbinary_java:seq(Left, Right - 1))
        end, allbinary_java:seq(Top, Bottom - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue
        after
            case erlang:get({'$out_array_taking', 'raster', 7, 1}) of true -> erlang:put({'$out_array', 'raster', 7, 1}, erlang:get({local, ?MODULE, 'N70340', buffer})); _ -> allbinary_java:publish_array_update(Buffer, erlang:get({local, ?MODULE, 'N70340', buffer})) end,
            ok end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70340'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
raster(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'Animation':raster(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        try
        Ax = (((X + erlang:get({This, x1})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Ay = (((Y + erlang:get({This, y1})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case (erlang:get({This, rectangle}) orelse (erlang:get({This, outlineAlpha}) < 255)) of
            true ->
            (erlang:get({This, '$class'})):paintWithOutline(This, Graphics, Ax, Ay, case erlang:get({This, circle}) of true -> Ax; false -> (((X + erlang:get({This, x2})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end, case erlang:get({This, circle}) of true -> Ay; false -> (((Y + erlang:get({This, y2})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end),
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, opacity}) < 255) of
            true ->
            (erlang:get({This, '$class'})):paintFill(This, Graphics, Ax, Ay, case erlang:get({This, circle}) of true -> Ax; false -> (((X + erlang:get({This, x2})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end, case erlang:get({This, circle}) of true -> Ay; false -> (((Y + erlang:get({This, y2})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end);
            false -> ok
        end,
        case erlang:get({This, circle}) of
            true ->
            case ((erlang:get({This, fill}) >= 0) andalso (erlang:get({This, opacity}) =:= 255)) of
                true ->
                (erlang:get({Graphics, '$class'})):setColor(Graphics, (16#ff000000 bor erlang:get({This, fill}))),
                (erlang:get({Graphics, '$class'})):fillArc(Graphics, (((Ax - erlang:get({This, size})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Ay - erlang:get({This, size})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((2 * erlang:get({This, size})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((2 * erlang:get({This, size})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, 360);
                false -> ok
            end,
            case (erlang:get({This, outline}) >= 0) of
                true ->
                (erlang:get({Graphics, '$class'})):setColor(Graphics, (16#ff000000 bor erlang:get({This, outline}))),
                lists:foreach(fun(I) ->
                    Radius = (((erlang:get({This, size}) + I) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    (erlang:get({Graphics, '$class'})):drawArc(Graphics, (((Ax - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Ay - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((2 * Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((2 * Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, 360)
                end, allbinary_java:seq(0, erlang:get({This, thickness}) - 1));
                false -> ok
            end,
            throw({'$return', ok});
            false -> ok
        end,
        Bx = (((X + erlang:get({This, x2})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        By = (((Y + erlang:get({This, y2})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Horizontal = (erlang:abs((((Bx - Ax) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) >= erlang:abs((((By - Ay) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        First = (((-(erlang:get({This, size}) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        lists:foreach(fun(Index) ->
            try
            case (((Index >= 0) andalso (Index < erlang:get({This, size}))) andalso (erlang:get({This, opacity}) < 255)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Color = case ((Index < 0) orelse (Index >= erlang:get({This, size}))) of true -> erlang:get({This, outline}); false -> erlang:get({This, fill}) end,
            case (Color < 0) of
                true ->
                throw('$continue');
                false -> ok
            end,
            (erlang:get({Graphics, '$class'})):setColor(Graphics, (16#ff000000 bor Color)),
            Dx = case Horizontal of true -> 0; false -> (((First + Index) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
            Dy = case Horizontal of true -> (((First + Index) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> 0 end,
            (erlang:get({Graphics, '$class'})):drawLine(Graphics, (((Ax + Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Ay + Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Bx + Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((By + Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq((((-erlang:get({This, thickness})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((erlang:get({This, size}) + erlang:get({This, thickness})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

