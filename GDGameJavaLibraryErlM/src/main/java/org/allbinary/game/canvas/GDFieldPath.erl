% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.Arrays
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDMarchingField
% import org.allbinary.game.layer.GDPrimitiveDrawing

-module('GDFieldPath').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'width_pGDFieldPath', 0.0),
    allbinary_java:init_field(This, 'height_pGDFieldPath', 0.0),
    allbinary_java:init_field(This, 'minimumLength_pGDFieldPath', 0.0),
    erlang:put({This,'x_pGDFieldPath'}, array:new(32, {default, 0.0})),
    erlang:put({This,'y_pGDFieldPath'}, array:new(32, {default, 0.0})),
    allbinary_java:init_field(This, 'count_pGDFieldPath', 0),
    allbinary_java:rput({This,'frame_pGDFieldPath'}, (-1)),
    allbinary_java:init_field(This, 'length_pGDFieldPath', 0.0),
    allbinary_java:init_field(This, 'start_pGDFieldPath', false),
    allbinary_java:init_field(This, 'vertex_pGDFieldPath', false),
    allbinary_java:init_field(This, 'done_pGDFieldPath', false),
    allbinary_java:init_field(This, 'drawing_pGDFieldPath', false),
    allbinary_java:init_field(This, hitX, 0.0),
    allbinary_java:init_field(This, hitY, 0.0),
    ok.

'$fields'() -> ['width_pGDFieldPath', 'height_pGDFieldPath', 'minimumLength_pGDFieldPath', 'x_pGDFieldPath', 'y_pGDFieldPath', 'count_pGDFieldPath', 'frame_pGDFieldPath', 'length_pGDFieldPath', 'start_pGDFieldPath', 'vertex_pGDFieldPath', 'done_pGDFieldPath', 'drawing_pGDFieldPath', hitX, hitY].


new(Width, Height, MinimumLength) when is_number(Width), is_number(Height), is_number(MinimumLength) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, MinimumLength),
    This.

'$init'(This, Width, Height, MinimumLength) when is_number(Width), is_number(Height), is_number(MinimumLength) ->
    init_fields(This),
        erlang:put({This, 'width_pGDFieldPath'}, erlang:max(1, Width)),
        erlang:put({This, 'height_pGDFieldPath'}, erlang:max(1, Height)),
        erlang:put({This, 'minimumLength_pGDFieldPath'}, MinimumLength).

append(This, X, Y) when is_number(X), is_number(Y) ->
        case (erlang:get({This, 'count_pGDFieldPath'}) =:= array:size(erlang:get({This, 'x_pGDFieldPath'}))) of
            true ->
            allbinary_java:took({This, 'x_pGDFieldPath'}, 'Arrays':copyOf(allbinary_java:handout({This, 'x_pGDFieldPath'}), (((erlang:get({This, 'count_pGDFieldPath'}) * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            allbinary_java:took({This, 'y_pGDFieldPath'}, 'Arrays':copyOf(allbinary_java:handout({This, 'y_pGDFieldPath'}), (((erlang:get({This, 'count_pGDFieldPath'}) * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)));
            false -> ok
        end,
        case (erlang:get({This, 'count_pGDFieldPath'}) > 0) of
            true ->
            erlang:put({This, 'length_pGDFieldPath'}, (erlang:get({This, 'length_pGDFieldPath'}) + allbinary_java:math_hypot((array:get((((erlang:get({This, 'count_pGDFieldPath'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'x_pGDFieldPath'})) - X), (array:get((((erlang:get({This, 'count_pGDFieldPath'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'y_pGDFieldPath'})) - Y))));
            false -> ok
        end,
        OutWriterOld_N66683 = erlang:get({This, 'x_pGDFieldPath'}),
            erlang:put({This, 'x_pGDFieldPath'}, array:set(erlang:get({This, 'count_pGDFieldPath'}), X, erlang:get({This, 'x_pGDFieldPath'}))), allbinary_java:publish_array_update(OutWriterOld_N66683, erlang:get({This, 'x_pGDFieldPath'}), {This, 'x_pGDFieldPath'}),
        OutWriterOld_N66726 = erlang:get({This, 'y_pGDFieldPath'}),
            erlang:put({This, 'y_pGDFieldPath'}, array:set(erlang:get({This, 'count_pGDFieldPath'}), Y, erlang:get({This, 'y_pGDFieldPath'}))), allbinary_java:publish_array_update(OutWriterOld_N66726, erlang:get({This, 'y_pGDFieldPath'}), {This, 'y_pGDFieldPath'}),
        erlang:put({This, 'count_pGDFieldPath'}, ((erlang:get({This, 'count_pGDFieldPath'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)).

reset(This, Down, X, Y) when is_boolean(Down), is_number(X), is_number(Y) ->
        erlang:put({This, 'start_pGDFieldPath'}, false),
        erlang:put({This, 'vertex_pGDFieldPath'}, false),
        erlang:put({This, 'done_pGDFieldPath'}, false),
        erlang:put({This, 'drawing_pGDFieldPath'}, Down),
        erlang:put({This, 'count_pGDFieldPath'}, 0),
        erlang:put({This, 'length_pGDFieldPath'}, 0.0),
        case Down of
            true ->
            (erlang:get({This, '$class'})):append(This, X, Y);
            false -> ok
        end.

step(This, Frame, Down, X, Y) when is_integer(Frame), is_boolean(Down), is_number(X), is_number(Y) ->
        try
        case (erlang:get({This, 'frame_pGDFieldPath'}) =:= Frame) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        erlang:put({This, 'frame_pGDFieldPath'}, Frame),
        erlang:put({This, 'start_pGDFieldPath'}, false),
        erlang:put({This, 'vertex_pGDFieldPath'}, false),
        erlang:put({This, 'done_pGDFieldPath'}, false),
        case ((not erlang:get({This, 'drawing_pGDFieldPath'})) andalso Down) of
            true ->
            (erlang:get({This, '$class'})):reset(This, true, X, Y),
            erlang:put({This, 'start_pGDFieldPath'}, true);
            false ->
            case erlang:get({This, 'drawing_pGDFieldPath'}) of
            true ->
            Last = (((erlang:get({This, 'count_pGDFieldPath'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            case ((erlang:floor((X / erlang:get({This, 'width_pGDFieldPath'}))) =/= erlang:floor((array:get(Last, erlang:get({This, 'x_pGDFieldPath'})) / erlang:get({This, 'width_pGDFieldPath'})))) orelse (erlang:floor((Y / erlang:get({This, 'height_pGDFieldPath'}))) =/= erlang:floor((array:get(Last, erlang:get({This, 'y_pGDFieldPath'})) / erlang:get({This, 'height_pGDFieldPath'}))))) of
                true ->
                (erlang:get({This, '$class'})):append(This, X, Y),
                erlang:put({This, 'vertex_pGDFieldPath'}, true);
                false -> ok
            end,
            case (not Down) of
                true ->
                erlang:put({This, 'drawing_pGDFieldPath'}, false),
                erlang:put({This, 'done_pGDFieldPath'}, (erlang:get({This, 'length_pGDFieldPath'}) >= erlang:get({This, 'minimumLength_pGDFieldPath'}))),
                erlang:put({This, 'vertex_pGDFieldPath'}, false);
                false -> ok
            end;
            false -> ok
        end
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

condition(This, Type) when (is_list(Type) orelse Type =:= undefined) ->
        try
        case lists:suffix("::PathIsStarted", Type) of
            true ->
            throw({'$return', erlang:get({This, 'start_pGDFieldPath'})});
            false -> ok
        end,
        case lists:suffix("::VertexIsAdded", Type) of
            true ->
            throw({'$return', erlang:get({This, 'vertex_pGDFieldPath'})});
            false -> ok
        end,
        case lists:suffix("::PathIsDone", Type) of
            true ->
            throw({'$return', erlang:get({This, 'done_pGDFieldPath'})});
            false -> ok
        end,
        case lists:suffix("::IsDrawingPath", Type) of
            true ->
            throw({'$return', erlang:get({This, 'drawing_pGDFieldPath'})});
            false -> ok
        end,
        case lists:suffix("::PathIsLongEnough", Type) of
            true ->
            throw({'$return', (erlang:get({This, 'length_pGDFieldPath'}) >= erlang:get({This, 'minimumLength_pGDFieldPath'}))});
            false -> ok
        end,
        case lists:suffix("::HasIntersection", Type) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):crossed(This)});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

crossed(This) ->
        try
        Last = (((erlang:get({This, 'count_pGDFieldPath'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case (Last < 3) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Ax = array:get((((Last - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'x_pGDFieldPath'})),
        Ay = array:get((((Last - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'y_pGDFieldPath'})),
        Dx = (array:get(Last, erlang:get({This, 'x_pGDFieldPath'})) - Ax),
        Dy = (array:get(Last, erlang:get({This, 'y_pGDFieldPath'})) - Ay),
        lists:foreach(fun(I) ->
            try
            Ex = (array:get(I, erlang:get({This, 'x_pGDFieldPath'})) - array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'x_pGDFieldPath'}))),
            Ey = (array:get(I, erlang:get({This, 'y_pGDFieldPath'})) - array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'y_pGDFieldPath'}))),
            Divisor = ((Dx * Ey) - (Dy * Ex)),
            case (Divisor == 0.0) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Ux = (array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'x_pGDFieldPath'})) - Ax),
            Uy = (array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'y_pGDFieldPath'})) - Ay),
            T = ((((Ux * Ey) - (Uy * Ex))) / Divisor),
            U = ((((Ux * Dy) - (Uy * Dx))) / Divisor),
            case ((((T >= 0.0) andalso (T =< 1.0)) andalso (U >= 0.0)) andalso (U =< 1.0)) of
                true ->
                erlang:put({This, hitX}, (Ax + (T * Dx))),
                erlang:put({This, hitY}, (Ay + (T * Dy))),
                throw({'$return', true});
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(1, (((Last - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

intersects(This, Field, X, Y) when is_number(X), is_number(Y) ->
        try
        lists:foreach(fun(I) ->
            Px = case (I =:= erlang:get({This, 'count_pGDFieldPath'})) of true -> X; false -> array:get(I, erlang:get({This, 'x_pGDFieldPath'})) end,
            Py = case (I =:= erlang:get({This, 'count_pGDFieldPath'})) of true -> Y; false -> array:get(I, erlang:get({This, 'y_pGDFieldPath'})) end,
            case (erlang:get({Field, '$class'})):contains(Field, Px, Py) of
                true ->
                erlang:put({This, hitX}, Px),
                erlang:put({This, hitY}, Py),
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:seq(0, erlang:get({This, 'count_pGDFieldPath'}))),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

deposit(This, Field) ->
        lists:foreach(fun(I) ->
            (erlang:get({Field, '$class'})):stroke(Field, array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'x_pGDFieldPath'})), array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'y_pGDFieldPath'})), array:get(I, erlang:get({This, 'x_pGDFieldPath'})), array:get(I, erlang:get({This, 'y_pGDFieldPath'})), 10, 1.5, false)
        end, allbinary_java:seq(1, erlang:get({This, 'count_pGDFieldPath'}) - 1)).

display(This, Layer, X, Y) when is_number(X), is_number(Y) ->
        try
        case (not allbinary_java:instance_of(erlang:get({Layer, primitiveDrawing}), 'GDPrimitiveDrawing')) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Painter = allbinary_java:handout({Layer, primitiveDrawing}),
        (erlang:get({Painter, '$class'})):clearShapes(Painter),
        case (not erlang:get({This, 'drawing_pGDFieldPath'})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        lists:foreach(fun(I) ->
            Px = case (I =:= erlang:get({This, 'count_pGDFieldPath'})) of true -> X; false -> array:get(I, erlang:get({This, 'x_pGDFieldPath'})) end,
            Py = case (I =:= erlang:get({This, 'count_pGDFieldPath'})) of true -> Y; false -> array:get(I, erlang:get({This, 'y_pGDFieldPath'})) end,
            (erlang:get({Painter, '$class'})):draw(Painter, false, (allbinary_java:d2i(array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'x_pGDFieldPath'}))) - (erlang:get({Layer, '$class'})):getXP(Layer)), (allbinary_java:d2i(array:get((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'y_pGDFieldPath'}))) - (erlang:get({Layer, '$class'})):getYP(Layer)), (allbinary_java:d2i(Px) - (erlang:get({Layer, '$class'})):getXP(Layer)), (allbinary_java:d2i(Py) - (erlang:get({Layer, '$class'})):getYP(Layer)), 4)
        end, allbinary_java:seq(1, erlang:get({This, 'count_pGDFieldPath'})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

