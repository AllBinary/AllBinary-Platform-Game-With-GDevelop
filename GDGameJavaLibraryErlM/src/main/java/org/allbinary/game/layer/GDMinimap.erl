% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.ArrayList
% import java.util.Arrays
% import javax.microedition.lcdui.Graphics
% import org.allbinary.util.BasicArrayList

-module('GDMinimap').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'NONE'}, 'GDMinimap':new()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'dots_pGDMinimap'}, 'ArrayList':new()),
    erlang:put({This,'pixels_pGDMinimap'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'used_pGDMinimap', 0),
    allbinary_java:init_field(This, 'count_pGDMinimap', 0),
    allbinary_java:init_field(This, 'width_pGDMinimap', 0),
    allbinary_java:init_field(This, 'height_pGDMinimap', 0),
    allbinary_java:init_field(This, 'shiftX_pGDMinimap', 0),
    allbinary_java:init_field(This, 'shiftY_pGDMinimap', 0),
    allbinary_java:init_field(This, 'follow_pGDMinimap', false),
    allbinary_java:init_field(This, 'round_pGDMinimap', false),
    allbinary_java:init_field(This, 'rotate_pGDMinimap', false),
    allbinary_java:init_field(This, 'sweep_pGDMinimap', 0.0),
    allbinary_java:init_field(This, 'speed_pGDMinimap', 0.0),
    allbinary_java:init_field(This, 'focusX_pGDMinimap', 0.0),
    allbinary_java:init_field(This, 'focusY_pGDMinimap', 0.0),
    allbinary_java:init_field(This, 'angle_pGDMinimap', 0.0),
    allbinary_java:init_field(This, 'radiusX_pGDMinimap', 0.0),
    allbinary_java:init_field(This, 'radiusY_pGDMinimap', 0.0),
    allbinary_java:init_field(This, 'scaleX_pGDMinimap', 0.0),
    allbinary_java:init_field(This, 'scaleY_pGDMinimap', 0.0),
    ok.

'$fields'() -> ['dots_pGDMinimap', 'pixels_pGDMinimap', 'used_pGDMinimap', 'count_pGDMinimap', 'width_pGDMinimap', 'height_pGDMinimap', 'shiftX_pGDMinimap', 'shiftY_pGDMinimap', 'follow_pGDMinimap', 'round_pGDMinimap', 'rotate_pGDMinimap', 'sweep_pGDMinimap', 'speed_pGDMinimap', 'focusX_pGDMinimap', 'focusY_pGDMinimap', 'angle_pGDMinimap', 'radiusX_pGDMinimap', 'radiusY_pGDMinimap', 'scaleX_pGDMinimap', 'scaleY_pGDMinimap'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


'begin'(This, Map, Follow, Round, Rotate, Padding, Range, Speed, Left, Top, AreaWidth, AreaHeight, ShiftX, ShiftY, Elapsed) when is_boolean(Follow), is_boolean(Round), is_boolean(Rotate), is_number(Padding), is_number(Range), is_number(Speed), is_number(Left), is_number(Top), is_number(AreaWidth), is_number(AreaHeight), is_integer(ShiftX), is_integer(ShiftY), is_integer(Elapsed) ->
        erlang:put({This, 'used_pGDMinimap'}, 0),
        erlang:put({This, 'width_pGDMinimap'}, erlang:get({erlang:get({Map, gdObject}), width})),
        erlang:put({This, 'height_pGDMinimap'}, erlang:get({erlang:get({Map, gdObject}), height})),
        erlang:put({This, 'shiftX_pGDMinimap'}, ShiftX),
        erlang:put({This, 'shiftY_pGDMinimap'}, ShiftY),
        erlang:put({This, 'follow_pGDMinimap'}, Follow),
        erlang:put({This, 'round_pGDMinimap'}, Round),
        erlang:put({This, 'rotate_pGDMinimap'}, Rotate),
        erlang:put({This, 'speed_pGDMinimap'}, Speed),
        erlang:put({This, 'sweep_pGDMinimap'}, (((erlang:get({This, 'sweep_pGDMinimap'}) + ((float(Elapsed) * Speed) * 0.001))) rem 360.0)),
        erlang:put({This, 'focusX_pGDMinimap'}, (Left + (AreaWidth / 2.0))),
        erlang:put({This, 'focusY_pGDMinimap'}, (Top + (AreaHeight / 2.0))),
        erlang:put({This, 'angle_pGDMinimap'}, 0.0),
        erlang:put({This, 'radiusX_pGDMinimap'}, erlang:max(1, ((float(erlang:get({This, 'width_pGDMinimap'})) / 2.0) - Padding))),
        erlang:put({This, 'radiusY_pGDMinimap'}, erlang:max(1, ((float(erlang:get({This, 'height_pGDMinimap'})) / 2.0) - Padding))),
        erlang:put({This, 'scaleX_pGDMinimap'}, (erlang:get({This, 'radiusX_pGDMinimap'}) / erlang:max(1, case Follow of true -> Range; false -> (AreaWidth / 2.0) end))),
        erlang:put({This, 'scaleY_pGDMinimap'}, (erlang:get({This, 'radiusY_pGDMinimap'}) / erlang:max(1, case Follow of true -> Range; false -> (AreaHeight / 2.0) end))).

focus(This, Candidates) ->
        try
        case ((not erlang:get({This, 'follow_pGDMinimap'})) orelse ((erlang:get({Candidates, '$class'})):size(Candidates) =:= 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Target = (erlang:get({Candidates, '$class'})):get(Candidates, 0),
        erlang:put({This, 'focusX_pGDMinimap'}, (((fun(Target_N67596) -> (erlang:get({Target_N67596, '$class'})):'CenterX'(Target_N67596) end)(erlang:get({Target, gdObject})) + erlang:get({This, 'shiftX_pGDMinimap'})) - erlang:get({Target, viewOriginX}))),
        erlang:put({This, 'focusY_pGDMinimap'}, (((fun(Target_N67677) -> (erlang:get({Target_N67677, '$class'})):'CenterY'(Target_N67677) end)(erlang:get({Target, gdObject})) + erlang:get({This, 'shiftY_pGDMinimap'})) - erlang:get({Target, viewOriginY}))),
        case erlang:get({This, 'rotate_pGDMinimap'}) of
            true ->
            erlang:put({This, 'angle_pGDMinimap'}, (-(fun(Target_N67773) -> (erlang:get({Target_N67773, '$class'})):'Angle'(Target_N67773) end)(erlang:get({Target, gdObject}))));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
mark(This, Layers, Color, Shape, Size, Edge, RotateMarker) when (is_list(Color) orelse Color =:= undefined), (is_list(Shape) orelse Shape =:= undefined), is_number(Size), is_boolean(Edge), is_boolean(RotateMarker) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67847'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67847'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67847', x}, {local, ?MODULE, 'N67847', y}, {local, ?MODULE, 'N67847', dot}]] end,
        try
        Rgb = 'GDRichText':rgb(Color),
        Cos = math:cos(((erlang:get({This, 'angle_pGDMinimap'})) * math:pi() / 180)),
        Sin = math:sin(((erlang:get({This, 'angle_pGDMinimap'})) * math:pi() / 180)),
        lists:foreach(fun(I) ->
            try
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case (erlang:get({Layer, '$class'})):isDestroyed(Layer) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Dx = ((((fun(Target_N68211) -> (erlang:get({Target_N68211, '$class'})):'CenterX'(Target_N68211) end)(erlang:get({Layer, gdObject})) + erlang:get({This, 'shiftX_pGDMinimap'})) - erlang:get({Layer, viewOriginX})) - erlang:get({This, 'focusX_pGDMinimap'})),
            Dy = ((((fun(Target_N68318) -> (erlang:get({Target_N68318, '$class'})):'CenterY'(Target_N68318) end)(erlang:get({Layer, gdObject})) + erlang:get({This, 'shiftY_pGDMinimap'})) - erlang:get({Layer, viewOriginY})) - erlang:get({This, 'focusY_pGDMinimap'})),
            erlang:put({local, ?MODULE, 'N67847', x}, ((((Dx * Cos) - (Dy * Sin))) * erlang:get({This, 'scaleX_pGDMinimap'}))),
            erlang:put({local, ?MODULE, 'N67847', y}, ((((Dy * Cos) + (Dx * Sin))) * erlang:get({This, 'scaleY_pGDMinimap'}))),
            Distance = case erlang:get({This, 'round_pGDMinimap'}) of true -> allbinary_java:math_hypot((erlang:get({local, ?MODULE, 'N67847', x}) / erlang:get({This, 'radiusX_pGDMinimap'})), (erlang:get({local, ?MODULE, 'N67847', y}) / erlang:get({This, 'radiusY_pGDMinimap'}))); false -> erlang:max(erlang:abs((erlang:get({local, ?MODULE, 'N67847', x}) / erlang:get({This, 'radiusX_pGDMinimap'}))), erlang:abs((erlang:get({local, ?MODULE, 'N67847', y}) / erlang:get({This, 'radiusY_pGDMinimap'})))) end,
            case (Distance > 1.0) of
                true ->
                case (not Edge) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N67847', x}, (erlang:get({local, ?MODULE, 'N67847', x}) / Distance)),
                erlang:put({local, ?MODULE, 'N67847', y}, (erlang:get({local, ?MODULE, 'N67847', y}) / Distance));
                false -> ok
            end,
            case (erlang:get({This, 'used_pGDMinimap'}) =:= (fun(Target_N68915) -> (erlang:get({Target_N68915, '$class'})):size(Target_N68915) end)(erlang:get({This, 'dots_pGDMinimap'}))) of
                true ->
                (fun(Target_N68943) -> (erlang:get({Target_N68943, '$class'})):add(Target_N68943, array:new(6, {default, 0})) end)(erlang:get({This, 'dots_pGDMinimap'}));
                false -> ok
            end,
            allbinary_java:took({local, ?MODULE, 'N67847', dot}, (fun(Target_N69006) -> (erlang:get({Target_N69006, '$class'})):get(Target_N69006, allbinary_java:first(erlang:get({This, 'used_pGDMinimap'}), erlang:put({This, 'used_pGDMinimap'}, ((erlang:get({This, 'used_pGDMinimap'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({This, 'dots_pGDMinimap'}))),
            OutWriterOld_N69064 = erlang:get({local, ?MODULE, 'N67847', dot}),
            erlang:put({local, ?MODULE, 'N67847', dot}, array:set(0, trunc(erlang:round(erlang:get({local, ?MODULE, 'N67847', x}))), erlang:get({local, ?MODULE, 'N67847', dot}))), allbinary_java:publish_array_update(OutWriterOld_N69064, erlang:get({local, ?MODULE, 'N67847', dot}), {local, ?MODULE, 'N67847', dot}),
            OutWriterOld_N69124 = erlang:get({local, ?MODULE, 'N67847', dot}),
            erlang:put({local, ?MODULE, 'N67847', dot}, array:set(1, trunc(erlang:round(erlang:get({local, ?MODULE, 'N67847', y}))), erlang:get({local, ?MODULE, 'N67847', dot}))), allbinary_java:publish_array_update(OutWriterOld_N69124, erlang:get({local, ?MODULE, 'N67847', dot}), {local, ?MODULE, 'N67847', dot}),
            OutWriterOld_N69184 = erlang:get({local, ?MODULE, 'N67847', dot}),
            erlang:put({local, ?MODULE, 'N67847', dot}, array:set(2, Rgb, erlang:get({local, ?MODULE, 'N67847', dot}))), allbinary_java:publish_array_update(OutWriterOld_N69184, erlang:get({local, ?MODULE, 'N67847', dot}), {local, ?MODULE, 'N67847', dot}),
            OutWriterOld_N69217 = erlang:get({local, ?MODULE, 'N67847', dot}),
            erlang:put({local, ?MODULE, 'N67847', dot}, array:set(3, erlang:max(1, trunc(erlang:round((Size / 2.0)))), erlang:get({local, ?MODULE, 'N67847', dot}))), allbinary_java:publish_array_update(OutWriterOld_N69217, erlang:get({local, ?MODULE, 'N67847', dot}), {local, ?MODULE, 'N67847', dot}),
            OutWriterOld_N69309 = erlang:get({local, ?MODULE, 'N67847', dot}),
            erlang:put({local, ?MODULE, 'N67847', dot}, array:set(4, case ("Square" =:= Shape) of true -> 4; false -> case ("Triangle" =:= Shape) of true -> 3; false -> case ("Star" =:= Shape) of true -> 10; false -> case ("Diamond" =:= Shape) of true -> 8; false -> 0 end end end end, erlang:get({local, ?MODULE, 'N67847', dot}))), allbinary_java:publish_array_update(OutWriterOld_N69309, erlang:get({local, ?MODULE, 'N67847', dot}), {local, ?MODULE, 'N67847', dot}),
            OutWriterOld_N69462 = erlang:get({local, ?MODULE, 'N67847', dot}),
            erlang:put({local, ?MODULE, 'N67847', dot}, array:set(5, (allbinary_java:d2i(erlang:get({This, 'angle_pGDMinimap'})) + (case RotateMarker of true -> (fun(Target_N69523) -> (erlang:get({Target_N69523, '$class'})):'Angle'(Target_N69523) end)(erlang:get({Layer, gdObject})); false -> 0 end)), erlang:get({local, ?MODULE, 'N67847', dot}))), allbinary_java:publish_array_update(OutWriterOld_N69462, erlang:get({local, ?MODULE, 'N67847', dot}), {local, ?MODULE, 'N67847', dot})
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67847'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

finish(This) ->
        erlang:put({This, 'count_pGDMinimap'}, erlang:get({This, 'used_pGDMinimap'})).

line(This, X1, Y1, X2, Y2, Rgb) when is_integer(X1), is_integer(Y1), is_integer(X2), is_integer(Y2), is_integer(Rgb) ->
        Length = erlang:max(1, erlang:max(erlang:abs((((X2 - X1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:abs((((Y2 - Y1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
        lists:foreach(fun(I) ->
            X = (X1 + erlang:round(((float(((((X2 - X1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * float(I)) / float(Length)))),
            Y = (Y1 + erlang:round(((float(((((Y2 - Y1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * float(I)) / float(Length)))),
            case ((((X >= 0) andalso (X < erlang:get({This, 'width_pGDMinimap'}))) andalso (Y >= 0)) andalso (Y < erlang:get({This, 'height_pGDMinimap'}))) of
                true ->
                OutWriterOld_N70363 = erlang:get({This, 'pixels_pGDMinimap'}),
            erlang:put({This, 'pixels_pGDMinimap'}, array:set(((((Y * erlang:get({This, 'width_pGDMinimap'})) + X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (16#ff000000 bor Rgb), erlang:get({This, 'pixels_pGDMinimap'}))), allbinary_java:publish_array_update(OutWriterOld_N70363, erlang:get({This, 'pixels_pGDMinimap'}), {This, 'pixels_pGDMinimap'});
                false -> ok
            end
        end, allbinary_java:seq(0, Length)).

paint(This, Graphics, Left, Top) when is_integer(Left), is_integer(Top) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70627'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70627'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70627', dot}, {local, ?MODULE, 'N70627', previousX}, {local, ?MODULE, 'N70627', previousY}]] end,
        try
        try
        case ((erlang:get({This, 'width_pGDMinimap'}) =< 0) orelse (erlang:get({This, 'height_pGDMinimap'}) =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (array:size(erlang:get({This, 'pixels_pGDMinimap'})) =/= (((erlang:get({This, 'width_pGDMinimap'}) * erlang:get({This, 'height_pGDMinimap'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            erlang:put({This, 'pixels_pGDMinimap'}, array:new((((erlang:get({This, 'width_pGDMinimap'}) * erlang:get({This, 'height_pGDMinimap'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0}));
            false ->
            allbinary_java:array_changed({This, 'pixels_pGDMinimap'}, 'Arrays':fill(erlang:get({This, 'pixels_pGDMinimap'}), 0))
        end,
        Cx = (erlang:get({This, 'width_pGDMinimap'}) div 2),
        Cy = (erlang:get({This, 'height_pGDMinimap'}) div 2),
        case (erlang:get({This, 'speed_pGDMinimap'}) /= 0.0) of
            true ->
            (erlang:get({This, '$class'})):line(This, Cx, Cy, (((Cx + trunc(((erlang:get({This, 'radiusX_pGDMinimap'}) * math:cos(((erlang:get({This, 'sweep_pGDMinimap'})) * math:pi() / 180)))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Cy + trunc(((erlang:get({This, 'radiusY_pGDMinimap'}) * math:sin(((erlang:get({This, 'sweep_pGDMinimap'})) * math:pi() / 180)))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#55bb99);
            false -> ok
        end,
        lists:foreach(fun(I) ->
            allbinary_java:took({local, ?MODULE, 'N70627', dot}, (fun(Target_N71238) -> (erlang:get({Target_N71238, '$class'})):get(Target_N71238, I) end)(erlang:get({This, 'dots_pGDMinimap'}))),
            X = (((Cx + array:get(0, erlang:get({local, ?MODULE, 'N70627', dot}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Y = (((Cy + array:get(1, erlang:get({local, ?MODULE, 'N70627', dot}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            R = array:get(3, erlang:get({local, ?MODULE, 'N70627', dot})),
            case ((array:get(4, erlang:get({local, ?MODULE, 'N70627', dot})) =:= 0) orelse (array:get(4, erlang:get({local, ?MODULE, 'N70627', dot})) =:= 4)) of
                true ->
                lists:foreach(fun(Row) ->
                    Extent = case (array:get(4, erlang:get({local, ?MODULE, 'N70627', dot})) =:= 4) of true -> R; false -> trunc(math:sqrt(((((R * R) - (Row * Row)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) end,
                    (erlang:get({This, '$class'})):line(This, (((X - Extent) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + Row) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((X + Extent) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + Row) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(2, erlang:get({local, ?MODULE, 'N70627', dot})))
                end, allbinary_java:seq((((-R) + 16#80000000) band 16#FFFFFFFF - 16#80000000), R));
                false ->
                Sides = case (array:get(4, erlang:get({local, ?MODULE, 'N70627', dot})) =:= 8) of true -> 4; false -> array:get(4, erlang:get({local, ?MODULE, 'N70627', dot})) end,
                erlang:put({local, ?MODULE, 'N70627', previousX}, X),
                erlang:put({local, ?MODULE, 'N70627', previousY}, Y),
                lists:foreach(fun(Point) ->
                    Angle = (((float(array:get(5, erlang:get({local, ?MODULE, 'N70627', dot}))) + ((float(Point) * 360.0) / float(Sides)))) * math:pi() / 180),
                    Radius = case ((Sides =:= 10) andalso ((Point rem 2) =:= 1)) of true -> (R div 2); false -> R end,
                    NextX = (((X + trunc(erlang:round((Radius * math:cos(Angle))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    NextY = (((Y + trunc(erlang:round((Radius * math:sin(Angle))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    case (Point > 0) of
                        true ->
                        (erlang:get({This, '$class'})):line(This, erlang:get({local, ?MODULE, 'N70627', previousX}), erlang:get({local, ?MODULE, 'N70627', previousY}), NextX, NextY, array:get(2, erlang:get({local, ?MODULE, 'N70627', dot})));
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N70627', previousX}, NextX),
                    erlang:put({local, ?MODULE, 'N70627', previousY}, NextY)
                end, allbinary_java:seq(0, Sides))
            end
        end, allbinary_java:seq(0, erlang:get({This, 'count_pGDMinimap'}) - 1)),
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N72722 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDMinimap'}), 0, erlang:get({This, 'width_pGDMinimap'}), Left, Top, erlang:get({This, 'width_pGDMinimap'}), erlang:get({This, 'height_pGDMinimap'}), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N72739 -> allbinary_java:out_array_back({This, 'pixels_pGDMinimap'}, OutArray_N72739) end, OutArrayCall_N72722 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70627'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

