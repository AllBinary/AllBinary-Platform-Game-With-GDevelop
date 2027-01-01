% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.Arrays
% import javax.microedition.lcdui.Graphics

-module('GDViewControl').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDViewControl':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'width_pGDViewControl', 0),
    allbinary_java:init_field(This, 'size_pGDViewControl', 0),
    allbinary_java:init_field(This, 'color_pGDViewControl', 0),
    allbinary_java:init_field(This, 'trackHeight_pGDViewControl', 0),
    allbinary_java:init_field(This, 'low_pGDViewControl', 0.0),
    allbinary_java:init_field(This, 'high_pGDViewControl', 0.0),
    allbinary_java:init_field(This, 'spacing_pGDViewControl', 0.0),
    allbinary_java:init_field(This, 'value_pGDViewControl', 0.0),
    allbinary_java:init_field(This, 'checkbox_pGDViewControl', false),
    allbinary_java:init_field(This, 'checked_pGDViewControl', false),
    allbinary_java:init_field(This, 'readOnly_pGDViewControl', false),
    allbinary_java:init_field(This, 'topAligned_pGDViewControl', false),
    allbinary_java:init_field(This, 'border_pGDViewControl', false),
    allbinary_java:init_field(This, 'left_pGDViewControl', 0),
    allbinary_java:init_field(This, 'top_pGDViewControl', 0),
    allbinary_java:init_field(This, 'right_pGDViewControl', 0),
    allbinary_java:init_field(This, 'bottom_pGDViewControl', 0),
    allbinary_java:init_field(This, outline, 0),
    erlang:put({This,thickness}, 1),
    allbinary_java:init_field(This, 'drawBorder_pGDViewControl', false),
    erlang:put({This,'pixels_pGDViewControl'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'lineColor_pGDViewControl', 0),
    allbinary_java:rput({This,'filledWidth_pGDViewControl'}, (-1)),
    ok.

'$fields'() -> ['width_pGDViewControl', 'size_pGDViewControl', 'color_pGDViewControl', 'trackHeight_pGDViewControl', 'low_pGDViewControl', 'high_pGDViewControl', 'spacing_pGDViewControl', 'value_pGDViewControl', 'checkbox_pGDViewControl', 'checked_pGDViewControl', 'readOnly_pGDViewControl', 'topAligned_pGDViewControl', 'border_pGDViewControl', 'left_pGDViewControl', 'top_pGDViewControl', 'right_pGDViewControl', 'bottom_pGDViewControl', outline, thickness, 'drawBorder_pGDViewControl', 'pixels_pGDViewControl', 'lineColor_pGDViewControl', 'filledWidth_pGDViewControl'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


meter(This, Width, Height, Maximum, Value) when is_integer(Width), is_integer(Height), is_number(Maximum), is_number(Value) ->
        case (((((Width < 1) orelse (Height < 1)) orelse (Width > 4096)) orelse (Height > 4096)) orelse ((((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000) > 4194304)) of
            true ->
            erlang:error({'IllegalArgumentException', "Invalid continuous bar dimensions"});
            false -> ok
        end,
        (erlang:get({This, '$class'})):slider(This, Width, Height, 1, 16#1877d3, 0, Maximum, 0, Value),
        erlang:put({This, 'readOnly_pGDViewControl'}, true),
        erlang:put({This, 'topAligned_pGDViewControl'}, true).

maximum(This) ->
        erlang:get({This, 'high_pGDViewControl'}).

isMeter(This) ->
        erlang:get({This, 'topAligned_pGDViewControl'}).

parseColor(This, Tint) when (is_list(Tint) orelse Tint =:= undefined) ->
        'GDRichText':rgb((erlang:get({Tint, '$class'})):replace(Tint, " ", "")).

slider(This, Length, Height, Thumb, Tint, Minimum, Maximum, Interval, Initial) when is_integer(Length), is_integer(Height), is_integer(Thumb), is_integer(Tint), is_number(Minimum), is_number(Maximum), is_number(Interval), is_number(Initial) ->
        erlang:put({This, 'width_pGDViewControl'}, erlang:max(1, Length)),
        erlang:put({This, 'trackHeight_pGDViewControl'}, erlang:max(1, Height)),
        erlang:put({This, 'size_pGDViewControl'}, erlang:max(1, Thumb)),
        erlang:put({This, 'color_pGDViewControl'}, Tint),
        erlang:put({This, 'low_pGDViewControl'}, Minimum),
        erlang:put({This, 'high_pGDViewControl'}, Maximum),
        erlang:put({This, 'spacing_pGDViewControl'}, Interval),
        (erlang:get({This, '$class'})):setValue(This, Initial).

checkbox(This, Side, Tint, Initial) when is_integer(Side), is_integer(Tint), is_boolean(Initial) ->
        erlang:put({This, 'checkbox_pGDViewControl'}, true),
        erlang:put({This, 'color_pGDViewControl'}, Tint),
        erlang:put({This, 'size_pGDViewControl'}, Side),
        erlang:put({This, 'checked_pGDViewControl'}, Initial).

setChecked(This, Value) when is_boolean(Value) ->
        erlang:put({This, 'checked_pGDViewControl'}, Value).

setReadOnly(This, ReadOnly) when is_boolean(ReadOnly) ->
        erlang:put({This, 'readOnly_pGDViewControl'}, ReadOnly).

checked(This) ->
        erlang:get({This, 'checked_pGDViewControl'}).

setValue(This, Next) when is_number(Next) ->
        erlang:put({This, 'value_pGDViewControl'}, erlang:min(erlang:get({This, 'high_pGDViewControl'}), erlang:max(erlang:get({This, 'low_pGDViewControl'}), Next))).

setMaximum(This, Maximum) when is_number(Maximum) ->
        erlang:put({This, 'high_pGDViewControl'}, erlang:max(erlang:get({This, 'low_pGDViewControl'}), Maximum)),
        (erlang:get({This, '$class'})):setValue(This, erlang:get({This, 'value_pGDViewControl'})).

value(This) ->
        erlang:get({This, 'value_pGDViewControl'}).

contains(This, X, Y) when is_integer(X), is_integer(Y) ->
        try
        case erlang:get({This, 'readOnly_pGDViewControl'}) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case erlang:get({This, 'checkbox_pGDViewControl'}) of
            true ->
            throw({'$return', ((((X >= 0) andalso (Y >= 0)) andalso (X < erlang:get({This, 'size_pGDViewControl'}))) andalso (Y < erlang:get({This, 'size_pGDViewControl'})))});
            false -> ok
        end,
        ((((not erlang:get({This, 'border_pGDViewControl'})) andalso (X >= ((((-erlang:get({This, 'size_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 2))) andalso (X =< (((erlang:get({This, 'width_pGDViewControl'}) + (erlang:get({This, 'size_pGDViewControl'}) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (erlang:abs(Y) =< erlang:get({This, 'size_pGDViewControl'})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

input(This, X, Press) when is_integer(X), is_boolean(Press) ->
        try
        case erlang:get({This, 'readOnly_pGDViewControl'}) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case erlang:get({This, 'checkbox_pGDViewControl'}) of
            true ->
            case Press of
                true ->
                erlang:put({This, 'checked_pGDViewControl'}, (not erlang:get({This, 'checked_pGDViewControl'})));
                false -> ok
            end,
            throw({'$return', ok});
            false -> ok
        end,
        Offset = ((float(X) * ((erlang:get({This, 'high_pGDViewControl'}) - erlang:get({This, 'low_pGDViewControl'})))) / float(erlang:get({This, 'width_pGDViewControl'}))),
        case (erlang:get({This, 'spacing_pGDViewControl'}) > 0.0) of
            true ->
            Ticks = erlang:round((Offset / erlang:get({This, 'spacing_pGDViewControl'}))),
            Inverse = (1.0 / erlang:get({This, 'spacing_pGDViewControl'})),
            (erlang:get({This, '$class'})):setValue(This, (erlang:get({This, 'low_pGDViewControl'}) + (case (Inverse == allbinary_java:math_rint(Inverse)) of true -> (float(Ticks) / Inverse); false -> (float(Ticks) * erlang:get({This, 'spacing_pGDViewControl'})) end)));
            false ->
            (erlang:get({This, '$class'})):setValue(This, (erlang:get({This, 'low_pGDViewControl'}) + Offset))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

rectangle(This, X1, Y1, X2, Y2, Tint) when is_integer(X1), is_integer(Y1), is_integer(X2), is_integer(Y2), is_integer(Tint) ->
        erlang:put({This, 'border_pGDViewControl'}, true),
        erlang:put({This, 'drawBorder_pGDViewControl'}, true),
        erlang:put({This, 'left_pGDViewControl'}, X1),
        erlang:put({This, 'top_pGDViewControl'}, Y1),
        erlang:put({This, 'right_pGDViewControl'}, X2),
        erlang:put({This, 'bottom_pGDViewControl'}, Y2),
        erlang:put({This, 'color_pGDViewControl'}, Tint).

beginFrame(This) ->
        erlang:put({This, 'drawBorder_pGDViewControl'}, false).

paintMeter(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        Filled = case (erlang:get({This, 'high_pGDViewControl'}) > erlang:get({This, 'low_pGDViewControl'})) of true -> trunc(erlang:round(((float(erlang:get({This, 'width_pGDViewControl'})) * ((erlang:get({This, 'value_pGDViewControl'}) - erlang:get({This, 'low_pGDViewControl'})))) / ((erlang:get({This, 'high_pGDViewControl'}) - erlang:get({This, 'low_pGDViewControl'})))))); false -> 0 end,
        Length = (((erlang:get({This, 'width_pGDViewControl'}) * erlang:get({This, 'trackHeight_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case (((Length =/= array:size(erlang:get({This, 'pixels_pGDViewControl'}))) orelse (Filled =/= erlang:get({This, 'filledWidth_pGDViewControl'}))) orelse (erlang:get({This, 'lineColor_pGDViewControl'}) =/= erlang:get({This, 'color_pGDViewControl'}))) of
            true ->
            case (array:size(erlang:get({This, 'pixels_pGDViewControl'})) =/= Length) of
                true ->
                erlang:put({This, 'pixels_pGDViewControl'}, array:new(Length, {default, 0}));
                false -> ok
            end,
            erlang:put({This, 'lineColor_pGDViewControl'}, erlang:get({This, 'color_pGDViewControl'})),
            erlang:put({This, 'filledWidth_pGDViewControl'}, Filled),
            Paint = (16#ff000000 bor erlang:get({This, 'color_pGDViewControl'})),
            lists:foreach(fun(Column) ->
                OutWriterOld_N69948 = erlang:get({This, 'pixels_pGDViewControl'}),
            erlang:put({This, 'pixels_pGDViewControl'}, array:set(Column, case (Column < Filled) of true -> Paint; false -> 16#609ba9b8 end, erlang:get({This, 'pixels_pGDViewControl'}))), allbinary_java:publish_array_update(OutWriterOld_N69948, erlang:get({This, 'pixels_pGDViewControl'}), {This, 'pixels_pGDViewControl'})
            end, allbinary_java:seq(0, erlang:get({This, 'width_pGDViewControl'}) - 1)),
            lists:foreach(fun(Offset) ->
                allbinary_java:array_copy_into({This, 'pixels_pGDViewControl'}, erlang:get({This, 'pixels_pGDViewControl'}), 0, erlang:get({This, 'pixels_pGDViewControl'}), Offset, erlang:get({This, 'width_pGDViewControl'}))
            end, allbinary_java:seq(erlang:get({This, 'width_pGDViewControl'}), Length - 1, erlang:get({This, 'width_pGDViewControl'})));
            false -> ok
        end,
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N70249 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDViewControl'}), 0, erlang:get({This, 'width_pGDViewControl'}), X, case erlang:get({This, 'topAligned_pGDViewControl'}) of true -> Y; false -> (((Y - (erlang:get({This, 'trackHeight_pGDViewControl'}) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end, erlang:get({This, 'width_pGDViewControl'}), erlang:get({This, 'trackHeight_pGDViewControl'}), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N70266 -> allbinary_java:out_array_back({This, 'pixels_pGDViewControl'}, OutArray_N70266) end, OutArrayCall_N70249 end.

edge(This, Graphics, X, Y, Width, Height) when is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        try
        Left = erlang:max(X, (erlang:get({Graphics, '$class'})):getClipX(Graphics)),
        Top = erlang:max(Y, (erlang:get({Graphics, '$class'})):getClipY(Graphics)),
        Right = erlang:min((((X + Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((erlang:get({Graphics, '$class'})):getClipX(Graphics) + (erlang:get({Graphics, '$class'})):getClipWidth(Graphics))),
        Bottom = erlang:min((((Y + Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((erlang:get({Graphics, '$class'})):getClipY(Graphics) + (erlang:get({Graphics, '$class'})):getClipHeight(Graphics))),
        case ((Left >= Right) orelse (Top >= Bottom)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Length = (((((Right - Left)) * ((Bottom - Top))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case ((Length > array:size(erlang:get({This, 'pixels_pGDViewControl'}))) orelse (erlang:get({This, 'lineColor_pGDViewControl'}) =/= erlang:get({This, 'color_pGDViewControl'}))) of
            true ->
            erlang:put({This, 'pixels_pGDViewControl'}, array:new(Length, {default, 0})),
            erlang:put({This, 'lineColor_pGDViewControl'}, erlang:get({This, 'color_pGDViewControl'})),
            allbinary_java:array_changed({This, 'pixels_pGDViewControl'}, 'Arrays':fill(erlang:get({This, 'pixels_pGDViewControl'}), (16#ff000000 bor erlang:get({This, 'color_pGDViewControl'}))));
            false -> ok
        end,
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N71189 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDViewControl'}), 0, (((Right - Left) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Left, Top, (((Right - Left) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Bottom - Top) + 16#80000000) band 16#FFFFFFFF - 16#80000000), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N71206 -> allbinary_java:out_array_back({This, 'pixels_pGDViewControl'}, OutArray_N71206) end, OutArrayCall_N71189 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71431'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71431'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71431', width}, {local, ?MODULE, 'N71431', width}, {local, ?MODULE, 'N71431', pixel}]] end,
        try
        try
        case erlang:get({This, 'border_pGDViewControl'}) of
            true ->
            case erlang:get({This, 'drawBorder_pGDViewControl'}) of
                true ->
                erlang:put({local, ?MODULE, 'N71431', width}, (((erlang:get({This, 'right_pGDViewControl'}) - erlang:get({This, 'left_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Height = (((erlang:get({This, 'bottom_pGDViewControl'}) - erlang:get({This, 'top_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                (erlang:get({This, '$class'})):edge(This, Graphics, (((X + erlang:get({This, 'left_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + erlang:get({This, 'top_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N71431', width}), erlang:get({This, thickness})),
                (erlang:get({This, '$class'})):edge(This, Graphics, (((X + erlang:get({This, 'left_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + erlang:get({This, 'bottom_pGDViewControl'})) - erlang:get({This, thickness})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N71431', width}), erlang:get({This, thickness})),
                (erlang:get({This, '$class'})):edge(This, Graphics, (((X + erlang:get({This, 'left_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + erlang:get({This, 'top_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, thickness}), Height),
                (erlang:get({This, '$class'})):edge(This, Graphics, ((((X + erlang:get({This, 'right_pGDViewControl'})) - erlang:get({This, thickness})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + erlang:get({This, 'top_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, thickness}), Height);
                false -> ok
            end,
            throw({'$return', ok});
            false -> ok
        end,
        case ((erlang:get({This, 'readOnly_pGDViewControl'}) andalso (not erlang:get({This, 'checkbox_pGDViewControl'}))) andalso ((erlang:get({This, 'topAligned_pGDViewControl'}) orelse (erlang:get({This, 'trackHeight_pGDViewControl'}) >= erlang:get({This, 'size_pGDViewControl'}))))) of
            true ->
            (erlang:get({This, '$class'})):paintMeter(This, Graphics, X, Y),
            throw({'$return', ok});
            false -> ok
        end,
        Radius = (erlang:get({This, 'size_pGDViewControl'}) div 2),
        erlang:put({local, ?MODULE, 'N71431', width}, case erlang:get({This, 'checkbox_pGDViewControl'}) of true -> erlang:get({This, 'size_pGDViewControl'}); false -> (((erlang:get({This, 'width_pGDViewControl'}) + erlang:get({This, 'size_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end),
        case ((erlang:get({local, ?MODULE, 'N71431', width}) =< 0) orelse (erlang:get({This, 'size_pGDViewControl'}) =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (array:size(erlang:get({This, 'pixels_pGDViewControl'})) =/= (((erlang:get({local, ?MODULE, 'N71431', width}) * erlang:get({This, 'size_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            erlang:put({This, 'pixels_pGDViewControl'}, array:new((((erlang:get({local, ?MODULE, 'N71431', width}) * erlang:get({This, 'size_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0}));
            false -> ok
        end,
        Thumb = (((Radius + (case (erlang:get({This, 'high_pGDViewControl'}) > erlang:get({This, 'low_pGDViewControl'})) of true -> trunc(erlang:round(((float(erlang:get({This, 'width_pGDViewControl'})) * ((erlang:get({This, 'value_pGDViewControl'}) - erlang:get({This, 'low_pGDViewControl'})))) / ((erlang:get({This, 'high_pGDViewControl'}) - erlang:get({This, 'low_pGDViewControl'})))))); false -> 0 end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Ink = (16#ff000000 bor erlang:get({This, 'color_pGDViewControl'})),
        lists:foreach(fun(Row) ->
            lists:foreach(fun(Column) ->
                erlang:put({local, ?MODULE, 'N71431', pixel}, 0),
                case erlang:get({This, 'checkbox_pGDViewControl'}) of
                    true ->
                    Edge = ((((Row < 2) orelse (Column < 2)) orelse (Row >= (((erlang:get({This, 'size_pGDViewControl'}) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) orelse (Column >= (((erlang:get({This, 'size_pGDViewControl'}) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                    Tick = (((erlang:abs(((Row + erlang:abs((((Column - (erlang:get({This, 'size_pGDViewControl'}) div 3)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) - ((((erlang:get({This, 'size_pGDViewControl'}) * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 3))) =< 1) andalso (Column >= (erlang:get({This, 'size_pGDViewControl'}) div 6))) andalso (Column < ((((erlang:get({This, 'size_pGDViewControl'}) * 5) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 6))),
                    erlang:put({local, ?MODULE, 'N71431', pixel}, case (Edge orelse ((erlang:get({This, 'checked_pGDViewControl'}) andalso (not Tick)))) of true -> Ink; false -> 16#ffffffff end);
                    false ->
                    Dx = (((Column - Thumb) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    Dy = (((Row - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    case (((((Dx * Dx) + (Dy * Dy)) + 16#80000000) band 16#FFFFFFFF - 16#80000000) =< (((Radius * Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
                        true ->
                        erlang:put({local, ?MODULE, 'N71431', pixel}, Ink);
                        false ->
                        case ((((Column >= Radius) andalso (Column < (((erlang:get({local, ?MODULE, 'N71431', width}) - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (Row >= (((Radius - (erlang:get({This, 'trackHeight_pGDViewControl'}) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (Row < ((((Radius - (erlang:get({This, 'trackHeight_pGDViewControl'}) div 2)) + erlang:get({This, 'trackHeight_pGDViewControl'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N71431', pixel}, case (Column < Thumb) of true -> Ink; false -> 16#ff9ba9b8 end);
                        false -> ok
                    end
                    end
                end,
                OutWriterOld_N73688 = erlang:get({This, 'pixels_pGDViewControl'}),
            erlang:put({This, 'pixels_pGDViewControl'}, array:set(((((Row * erlang:get({local, ?MODULE, 'N71431', width})) + Column) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N71431', pixel}), erlang:get({This, 'pixels_pGDViewControl'}))), allbinary_java:publish_array_update(OutWriterOld_N73688, erlang:get({This, 'pixels_pGDViewControl'}), {This, 'pixels_pGDViewControl'})
            end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N71431', width}) - 1))
        end, allbinary_java:seq(0, erlang:get({This, 'size_pGDViewControl'}) - 1)),
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N73889 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDViewControl'}), 0, erlang:get({local, ?MODULE, 'N71431', width}), case erlang:get({This, 'checkbox_pGDViewControl'}) of true -> X; false -> (((X - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end, case erlang:get({This, 'checkbox_pGDViewControl'}) of true -> Y; false -> (((Y - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end, erlang:get({local, ?MODULE, 'N71431', width}), erlang:get({This, 'size_pGDViewControl'}), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N73906 -> allbinary_java:out_array_back({This, 'pixels_pGDViewControl'}, OutArray_N73906) end, OutArrayCall_N73889 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71431'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

