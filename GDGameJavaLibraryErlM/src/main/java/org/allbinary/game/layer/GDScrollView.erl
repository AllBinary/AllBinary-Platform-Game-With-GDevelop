% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage

-module('GDScrollView').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDScrollView':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'width_pGDScrollView', 0),
    allbinary_java:init_field(This, 'height_pGDScrollView', 0),
    allbinary_java:init_field(This, 'track_pGDScrollView', 0),
    allbinary_java:init_field(This, 'thumb_pGDScrollView', 0),
    allbinary_java:init_field(This, 'stride_pGDScrollView', 0),
    allbinary_java:init_field(This, 'limit_pGDScrollView', 0),
    erlang:put({This,'pixels_pGDScrollView'}, array:new(0, {default, 0})),
    erlang:put({This,'view_pGDScrollView'}, array:new(0, {default, 0})),
    allbinary_java:rput({This,'pointer_pGDScrollView'}, (-1)),
    allbinary_java:init_field(This, 'start_pGDScrollView', 0),
    allbinary_java:init_field(This, 'initial_pGDScrollView', 0),
    allbinary_java:init_field(This, 'thumbDrag_pGDScrollView', false),
    allbinary_java:init_field(This, 'page_pGDScrollView', false),
    allbinary_java:init_field(This, 'offset_pGDScrollView', 0),
    ok.

'$fields'() -> ['width_pGDScrollView', 'height_pGDScrollView', 'track_pGDScrollView', 'thumb_pGDScrollView', 'stride_pGDScrollView', 'limit_pGDScrollView', 'pixels_pGDScrollView', 'view_pGDScrollView', 'pointer_pGDScrollView', 'start_pGDScrollView', 'initial_pGDScrollView', 'thumbDrag_pGDScrollView', 'page_pGDScrollView', 'offset_pGDScrollView'].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(Asset, Width, Height, Track, Thumb) when (is_list(Asset) orelse Asset =:= undefined), is_integer(Width), is_integer(Height), is_integer(Track), is_integer(Thumb) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Asset, Width, Height, Track, Thumb),
    This.

'$init'(This, Asset, Width, Height, Track, Thumb) when (is_list(Asset) orelse Asset =:= undefined), is_integer(Width), is_integer(Height), is_integer(Track), is_integer(Thumb) ->
    init_fields(This),
        Atlas = 'GDWorldImage':load(Asset),
        erlang:put({This, 'width_pGDScrollView'}, Width),
        erlang:put({This, 'height_pGDScrollView'}, Height),
        erlang:put({This, 'track_pGDScrollView'}, Track),
        erlang:put({This, 'thumb_pGDScrollView'}, Thumb),
        erlang:put({This, 'stride_pGDScrollView'}, (erlang:get({Atlas, '$class'})):getWidth(Atlas)),
        erlang:put({This, 'limit_pGDScrollView'}, ((erlang:get({Atlas, '$class'})):getHeight(Atlas) - Height)),
        case (((erlang:get({This, 'limit_pGDScrollView'}) < 0) orelse (erlang:get({This, 'stride_pGDScrollView'}) < (((Width + Track) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) orelse (Thumb > Height)) of
            true ->
            erlang:error({'IllegalArgumentException', Asset});
            false -> ok
        end,
        erlang:put({This, 'pixels_pGDScrollView'}, array:new((erlang:get({This, 'stride_pGDScrollView'}) * (erlang:get({Atlas, '$class'})):getHeight(Atlas)), {default, 0})),
        erlang:put({This, 'view_pGDScrollView'}, array:new((((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N66646 = (erlang:get({Atlas, '$class'})):getRGB(Atlas, allbinary_java:handout({This, 'pixels_pGDScrollView'}), 0, erlang:get({This, 'stride_pGDScrollView'}), 0, 0, erlang:get({This, 'stride_pGDScrollView'}), (erlang:get({Atlas, '$class'})):getHeight(Atlas)), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N66663 -> allbinary_java:out_array_back({This, 'pixels_pGDScrollView'}, OutArray_N66663) end, OutArrayCall_N66646 end.

position(This) ->
        erlang:get({This, 'offset_pGDScrollView'}).

range(This) ->
        erlang:get({This, 'limit_pGDScrollView'}).

thumbY(This, Position) when is_integer(Position) ->
        case (erlang:get({This, 'limit_pGDScrollView'}) =:= 0) of true -> 0; false -> erlang:round(((float(Position) * float(((((erlang:get({This, 'height_pGDScrollView'}) - erlang:get({This, 'thumb_pGDScrollView'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) / float(erlang:get({This, 'limit_pGDScrollView'})))) end.

drag(This, Id, X, Y, CurrentY, Released) when is_integer(Id), is_integer(X), is_integer(Y), is_integer(CurrentY), is_boolean(Released) ->
        try
        case (((((erlang:get({This, 'limit_pGDScrollView'}) =:= 0) orelse (X < 0)) orelse (Y < 0)) orelse (X >= erlang:get({This, 'width_pGDScrollView'}))) orelse (Y >= erlang:get({This, 'height_pGDScrollView'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, 'pointer_pGDScrollView'}) =:= (-1)) of
            true ->
            erlang:put({This, 'pointer_pGDScrollView'}, Id),
            erlang:put({This, 'initial_pGDScrollView'}, erlang:get({This, 'offset_pGDScrollView'})),
            erlang:put({This, 'start_pGDScrollView'}, Y),
            erlang:put({This, 'thumbDrag_pGDScrollView'}, ((erlang:get({This, 'track_pGDScrollView'}) > 0) andalso (X >= (((erlang:get({This, 'width_pGDScrollView'}) - erlang:get({This, 'track_pGDScrollView'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
            Top = (erlang:get({This, '$class'})):thumbY(This, erlang:get({This, 'offset_pGDScrollView'})),
            erlang:put({This, 'page_pGDScrollView'}, (erlang:get({This, 'thumbDrag_pGDScrollView'}) andalso (((Y < Top) orelse (Y >= (((Top + erlang:get({This, 'thumb_pGDScrollView'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))));
            false -> ok
        end,
        case (erlang:get({This, 'pointer_pGDScrollView'}) =/= Id) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case erlang:get({This, 'page_pGDScrollView'}) of
            true ->
            case Released of
                true ->
                erlang:put({This, 'offset_pGDScrollView'}, case (CurrentY < (erlang:get({This, '$class'})):thumbY(This, erlang:get({This, 'initial_pGDScrollView'}))) of true -> 0; false -> erlang:get({This, 'limit_pGDScrollView'}) end);
                false -> ok
            end;
            false ->
            Delta = (((CurrentY - erlang:get({This, 'start_pGDScrollView'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Change = case erlang:get({This, 'thumbDrag_pGDScrollView'}) of true -> erlang:round(((float(Delta) * float(erlang:get({This, 'limit_pGDScrollView'}))) / erlang:max(1, (((erlang:get({This, 'height_pGDScrollView'}) - erlang:get({This, 'thumb_pGDScrollView'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))); false -> (((-Delta) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
            erlang:put({This, 'offset_pGDScrollView'}, erlang:max(0, erlang:min(erlang:get({This, 'limit_pGDScrollView'}), (((erlang:get({This, 'initial_pGDScrollView'}) + Change) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))
        end,
        case Released of
            true ->
            erlang:put({This, 'pointer_pGDScrollView'}, (-1));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

'end'(This) ->
        erlang:put({This, 'pointer_pGDScrollView'}, (-1)).

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        Position = erlang:get({This, 'offset_pGDScrollView'}),
        Top = (erlang:get({This, '$class'})):thumbY(This, Position),
        TextWidth = (((erlang:get({This, 'width_pGDScrollView'}) - erlang:get({This, 'track_pGDScrollView'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        lists:foreach(fun(Row) ->
            try
            Dest = (((Row * erlang:get({This, 'width_pGDScrollView'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            allbinary_java:array_copy_into({This, 'view_pGDScrollView'}, erlang:get({This, 'pixels_pGDScrollView'}), (((((Position + Row)) * erlang:get({This, 'stride_pGDScrollView'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'view_pGDScrollView'}), Dest, TextWidth),
            case (erlang:get({This, 'track_pGDScrollView'}) =:= 0) of
                true ->
                throw('$continue');
                false -> ok
            end,
            allbinary_java:array_copy_into({This, 'view_pGDScrollView'}, erlang:get({This, 'pixels_pGDScrollView'}), ((((Row * erlang:get({This, 'stride_pGDScrollView'})) + TextWidth) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'view_pGDScrollView'}), (((Dest + TextWidth) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'track_pGDScrollView'})),
            case ((Row >= Top) andalso (Row < (((Top + erlang:get({This, 'thumb_pGDScrollView'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
                true ->
                Start = ((((((Row - Top)) * erlang:get({This, 'stride_pGDScrollView'})) + erlang:get({This, 'width_pGDScrollView'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                lists:foreach(fun(Col) ->
                    Color = array:get((((Start + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'pixels_pGDScrollView'})),
                    case (((((Color) band 16#FFFFFFFF) bsr (24))) > 127) of
                        true ->
                        OutWriterOld_N69062 = erlang:get({This, 'view_pGDScrollView'}),
            erlang:put({This, 'view_pGDScrollView'}, array:set(((((Dest + TextWidth) + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Color, erlang:get({This, 'view_pGDScrollView'}))), allbinary_java:publish_array_update(OutWriterOld_N69062, erlang:get({This, 'view_pGDScrollView'}), {This, 'view_pGDScrollView'});
                        false -> ok
                    end
                end, allbinary_java:seq(0, erlang:get({This, 'track_pGDScrollView'}) - 1));
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, erlang:get({This, 'height_pGDScrollView'}) - 1)),
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N69272 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'view_pGDScrollView'}), 0, erlang:get({This, 'width_pGDScrollView'}), X, Y, erlang:get({This, 'width_pGDScrollView'}), erlang:get({This, 'height_pGDScrollView'}), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N69289 -> allbinary_java:out_array_back({This, 'view_pGDScrollView'}, OutArray_N69289) end, OutArrayCall_N69272 end.

