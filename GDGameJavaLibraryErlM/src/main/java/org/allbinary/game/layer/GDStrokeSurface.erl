% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.Arrays
% import javax.microedition.lcdui.Graphics

-module('GDStrokeSurface').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDStrokeSurface':new(0, 0)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'stride_pGDStrokeSurface', 0),
    allbinary_java:init_field(This, 'rows_pGDStrokeSurface', 0),
    allbinary_java:init_field(This, 'pixels_pGDStrokeSurface', undefined),
    allbinary_java:init_field(This, 'left_pGDStrokeSurface', 0),
    allbinary_java:init_field(This, 'top_pGDStrokeSurface', 0),
    allbinary_java:init_field(This, 'right_pGDStrokeSurface', 0),
    allbinary_java:init_field(This, 'bottom_pGDStrokeSurface', 0),
    erlang:put({This,'color_pGDStrokeSurface'}, 16#ff000000),
    ok.

'$fields'() -> ['stride_pGDStrokeSurface', 'rows_pGDStrokeSurface', 'pixels_pGDStrokeSurface', 'left_pGDStrokeSurface', 'top_pGDStrokeSurface', 'right_pGDStrokeSurface', 'bottom_pGDStrokeSurface', 'color_pGDStrokeSurface'].


new(Width, Height) when is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height),
    This.

'$init'(This, Width, Height) when is_integer(Width), is_integer(Height) ->
    init_fields(This),
        erlang:put({This, 'stride_pGDStrokeSurface'}, Width),
        erlang:put({This, 'rows_pGDStrokeSurface'}, Height),
        erlang:put({This, 'pixels_pGDStrokeSurface'}, array:new((((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        erlang:put({This, 'left_pGDStrokeSurface'}, Width),
        erlang:put({This, 'top_pGDStrokeSurface'}, Height).

width(This) ->
        erlang:max(0, (((erlang:get({This, 'right_pGDStrokeSurface'}) - erlang:get({This, 'left_pGDStrokeSurface'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)).

height(This) ->
        erlang:max(0, (((erlang:get({This, 'bottom_pGDStrokeSurface'}) - erlang:get({This, 'top_pGDStrokeSurface'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)).

left(This) ->
        erlang:get({This, 'left_pGDStrokeSurface'}).

top(This) ->
        erlang:get({This, 'top_pGDStrokeSurface'}).

setColor(This, Rgb) when is_integer(Rgb) ->
        case (This =/= erlang:get(allbinary_java:static_key('GDStrokeSurface', 'EMPTY'))) of
            true ->
            erlang:put({This, 'color_pGDStrokeSurface'}, (16#ff000000 bor Rgb));
            false -> ok
        end.

clear(This) ->
        try
        case ((erlang:get({This, '$class'})):width(This) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        lists:foreach(fun(Y) ->
            allbinary_java:array_changed({This, 'pixels_pGDStrokeSurface'}, 'Arrays':fill(erlang:get({This, 'pixels_pGDStrokeSurface'}), ((((Y * erlang:get({This, 'stride_pGDStrokeSurface'})) + erlang:get({This, 'left_pGDStrokeSurface'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y * erlang:get({This, 'stride_pGDStrokeSurface'})) + erlang:get({This, 'right_pGDStrokeSurface'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0))
        end, allbinary_java:seq(erlang:get({This, 'top_pGDStrokeSurface'}), erlang:get({This, 'bottom_pGDStrokeSurface'}) - 1)),
        erlang:put({This, 'left_pGDStrokeSurface'}, erlang:get({This, 'stride_pGDStrokeSurface'})),
        erlang:put({This, 'right_pGDStrokeSurface'}, 0),
        erlang:put({This, 'top_pGDStrokeSurface'}, erlang:get({This, 'rows_pGDStrokeSurface'})),
        erlang:put({This, 'bottom_pGDStrokeSurface'}, 0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

stroke(This, X1, Y1, X2, Y2, Diameter) when is_number(X1), is_number(Y1), is_number(X2), is_number(Y2), is_number(Diameter) ->
        try
        case ((Diameter =< 0.0) orelse (This =:= erlang:get(allbinary_java:static_key('GDStrokeSurface', 'EMPTY')))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Radius = erlang:max(0.5, (Diameter / 2.0)),
        MinX = erlang:max(0, trunc(erlang:floor((erlang:min(X1, X2) - Radius)))),
        MinY = erlang:max(0, trunc(erlang:floor((erlang:min(Y1, Y2) - Radius)))),
        MaxX = erlang:min((((erlang:get({This, 'stride_pGDStrokeSurface'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), trunc(erlang:ceil((erlang:max(X1, X2) + Radius)))),
        MaxY = erlang:min((((erlang:get({This, 'rows_pGDStrokeSurface'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), trunc(erlang:ceil((erlang:max(Y1, Y2) + Radius)))),
        Dx = (X2 - X1),
        Dy = (Y2 - Y1),
        Squared = ((Dx * Dx) + (Dy * Dy)),
        lists:foreach(fun(Y) ->
            lists:foreach(fun(X) ->
                T = case (Squared == 0.0) of true -> 0; false -> erlang:max(0, erlang:min(1, ((((((float(X) - X1)) * Dx) + (((float(Y) - Y1)) * Dy))) / Squared))) end,
                Rx = ((float(X) - X1) - (T * Dx)),
                Ry = ((float(Y) - Y1) - (T * Dy)),
                case (((Rx * Rx) + (Ry * Ry)) =< (Radius * Radius)) of
                    true ->
                    OutWriterOld_N68198 = erlang:get({This, 'pixels_pGDStrokeSurface'}),
            erlang:put({This, 'pixels_pGDStrokeSurface'}, array:set(((((Y * erlang:get({This, 'stride_pGDStrokeSurface'})) + X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'color_pGDStrokeSurface'}), erlang:get({This, 'pixels_pGDStrokeSurface'}))), allbinary_java:publish_array_update(OutWriterOld_N68198, erlang:get({This, 'pixels_pGDStrokeSurface'}), {This, 'pixels_pGDStrokeSurface'}),
                    erlang:put({This, 'left_pGDStrokeSurface'}, erlang:min(erlang:get({This, 'left_pGDStrokeSurface'}), X)),
                    erlang:put({This, 'top_pGDStrokeSurface'}, erlang:min(erlang:get({This, 'top_pGDStrokeSurface'}), Y)),
                    erlang:put({This, 'right_pGDStrokeSurface'}, erlang:max(erlang:get({This, 'right_pGDStrokeSurface'}), (((X + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                    erlang:put({This, 'bottom_pGDStrokeSurface'}, erlang:max(erlang:get({This, 'bottom_pGDStrokeSurface'}), (((Y + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)));
                    false -> ok
                end
            end, allbinary_java:seq(MinX, MaxX))
        end, allbinary_java:seq(MinY, MaxY))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

pixel(This, X, Y) when is_integer(X), is_integer(Y) ->
        try
        case ((((X < erlang:get({This, 'left_pGDStrokeSurface'})) orelse (X >= erlang:get({This, 'right_pGDStrokeSurface'}))) orelse (Y < erlang:get({This, 'top_pGDStrokeSurface'}))) orelse (Y >= erlang:get({This, 'bottom_pGDStrokeSurface'}))) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        array:get(((((Y * erlang:get({This, 'stride_pGDStrokeSurface'})) + X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'pixels_pGDStrokeSurface'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

snapshot(This) ->
        try
        case ((erlang:get({This, '$class'})):width(This) =:= 0) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('GDStrokeSurface', 'EMPTY'))});
            false -> ok
        end,
        Image = 'GDStrokeSurface':new((erlang:get({This, '$class'})):width(This), (erlang:get({This, '$class'})):height(This)),
        erlang:put({Image, 'left_pGDStrokeSurface'}, 0),
        erlang:put({Image, 'top_pGDStrokeSurface'}, 0),
        allbinary_java:rput({Image, 'right_pGDStrokeSurface'}, erlang:get({Image, 'stride_pGDStrokeSurface'})),
        allbinary_java:rput({Image, 'bottom_pGDStrokeSurface'}, erlang:get({Image, 'rows_pGDStrokeSurface'})),
        lists:foreach(fun(Row) ->
            allbinary_java:array_copy_into({Image, 'pixels_pGDStrokeSurface'}, erlang:get({This, 'pixels_pGDStrokeSurface'}), ((((((Row + erlang:get({This, 'top_pGDStrokeSurface'}))) * erlang:get({This, 'stride_pGDStrokeSurface'})) + erlang:get({This, 'left_pGDStrokeSurface'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({Image, 'pixels_pGDStrokeSurface'}), (Row * erlang:get({Image, 'stride_pGDStrokeSurface'})), erlang:get({Image, 'stride_pGDStrokeSurface'}))
        end, allbinary_java:seq(0, erlang:get({Image, 'rows_pGDStrokeSurface'}) - 1)),
        Image
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        case (((erlang:get({This, '$class'})):width(This) > 0) andalso ((erlang:get({This, '$class'})):height(This) > 0)) of
            true ->
            begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N69640 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDStrokeSurface'}), ((((erlang:get({This, 'top_pGDStrokeSurface'}) * erlang:get({This, 'stride_pGDStrokeSurface'})) + erlang:get({This, 'left_pGDStrokeSurface'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'stride_pGDStrokeSurface'}), (((X + erlang:get({This, 'left_pGDStrokeSurface'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + erlang:get({This, 'top_pGDStrokeSurface'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({This, '$class'})):width(This), (erlang:get({This, '$class'})):height(This), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N69657 -> allbinary_java:out_array_back({This, 'pixels_pGDStrokeSurface'}, OutArray_N69657) end, OutArrayCall_N69640 end;
            false -> ok
        end.

