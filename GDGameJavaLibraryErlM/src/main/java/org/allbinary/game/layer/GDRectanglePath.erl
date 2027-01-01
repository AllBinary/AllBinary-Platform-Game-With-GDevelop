% Generated Code Do Not Modify
% package org.allbinary.game.layer

-module('GDRectanglePath').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDRectanglePath':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'left_pGDRectanglePath', 0.0),
    allbinary_java:init_field(This, 'right_pGDRectanglePath', 0.0),
    allbinary_java:init_field(This, 'top_pGDRectanglePath', 0.0),
    allbinary_java:init_field(This, 'bottom_pGDRectanglePath', 0.0),
    allbinary_java:init_field(This, 'horizontal_pGDRectanglePath', 0.0),
    allbinary_java:init_field(This, 'vertical_pGDRectanglePath', 0.0),
    allbinary_java:init_field(This, 'progress_pGDRectanglePath', 0.0),
    erlang:put({This,'easing_pGDRectanglePath'}, ""),
    allbinary_java:init_field(This, 'previousX_pGDRectanglePath', 0),
    allbinary_java:init_field(This, 'previousY_pGDRectanglePath', 0),
    allbinary_java:init_field(This, 'clockwise_pGDRectanglePath', false),
    ok.

'$fields'() -> ['left_pGDRectanglePath', 'right_pGDRectanglePath', 'top_pGDRectanglePath', 'bottom_pGDRectanglePath', 'horizontal_pGDRectanglePath', 'vertical_pGDRectanglePath', 'progress_pGDRectanglePath', 'easing_pGDRectanglePath', 'previousX_pGDRectanglePath', 'previousY_pGDRectanglePath', 'clockwise_pGDRectanglePath'].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(Layer, Width, Height, Horizontal, Vertical, Clockwise, Corner, Easing) when is_number(Width), is_number(Height), is_number(Horizontal), is_number(Vertical), is_boolean(Clockwise), (is_list(Corner) orelse Corner =:= undefined), (is_list(Easing) orelse Easing =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Layer, Width, Height, Horizontal, Vertical, Clockwise, Corner, Easing),
    This.

'$init'(This, Layer, Width, Height, Horizontal, Vertical, Clockwise, Corner, Easing) when is_number(Width), is_number(Height), is_number(Horizontal), is_number(Vertical), is_boolean(Clockwise), (is_list(Corner) orelse Corner =:= undefined), (is_list(Easing) orelse Easing =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'previousX_pGDRectanglePath'}, (erlang:get({Layer, '$class'})):getXP(Layer)),
        erlang:put({This, 'previousY_pGDRectanglePath'}, (erlang:get({Layer, '$class'})):getYP(Layer)),
        erlang:put({This, 'left_pGDRectanglePath'}, (erlang:get({This, 'previousX_pGDRectanglePath'}) - (case (string:find(Corner, "right") =/= nomatch) of true -> Width; false -> 0 end))),
        erlang:put({This, 'top_pGDRectanglePath'}, (erlang:get({This, 'previousY_pGDRectanglePath'}) - (case lists:prefix("Bottom", Corner) of true -> Height; false -> 0 end))),
        erlang:put({This, 'right_pGDRectanglePath'}, (erlang:get({This, 'left_pGDRectanglePath'}) + Width)),
        erlang:put({This, 'bottom_pGDRectanglePath'}, (erlang:get({This, 'top_pGDRectanglePath'}) + Height)),
        erlang:put({This, 'horizontal_pGDRectanglePath'}, erlang:max(0.001, Horizontal)),
        erlang:put({This, 'vertical_pGDRectanglePath'}, erlang:max(0.001, Vertical)),
        erlang:put({This, 'clockwise_pGDRectanglePath'}, Clockwise),
        allbinary_java:rput({This, 'easing_pGDRectanglePath'}, Easing),
        (erlang:get({This, '$class'})):corner(This, Corner).

duration(This) ->
        (2.0 * ((erlang:get({This, 'horizontal_pGDRectanglePath'}) + erlang:get({This, 'vertical_pGDRectanglePath'})))).

nearestCorner(This, X, Y) when is_number(X), is_number(Y) ->
        RightSide = (erlang:abs((erlang:get({This, 'right_pGDRectanglePath'}) - X)) < erlang:abs((erlang:get({This, 'left_pGDRectanglePath'}) - X))),
        BottomSide = (erlang:abs((erlang:get({This, 'bottom_pGDRectanglePath'}) - Y)) < erlang:abs((erlang:get({This, 'top_pGDRectanglePath'}) - Y))),
        case BottomSide of
            true ->
            (erlang:get({This, '$class'})):corner(This, case RightSide of true -> "Bottom-right corner"; false -> "Bottom-left corner" end);
            false ->
            (erlang:get({This, '$class'})):corner(This, case RightSide of true -> "Top-right corner"; false -> "Top-left corner" end)
        end.

corner(This, Corner) when (is_list(Corner) orelse Corner =:= undefined) ->
        begin
            Switch_N67131 = Corner,
            case lists:member(Switch_N67131, ["Top-right corner"]) of true ->
                erlang:put({This, 'progress_pGDRectanglePath'}, (erlang:get({This, 'horizontal_pGDRectanglePath'}) / (erlang:get({This, '$class'})):duration(This))),
                ok; false ->
            case lists:member(Switch_N67131, ["Bottom-right corner"]) of true ->
                erlang:put({This, 'progress_pGDRectanglePath'}, 0.5),
                ok; false ->
            case lists:member(Switch_N67131, ["Bottom-left corner"]) of true ->
                erlang:put({This, 'progress_pGDRectanglePath'}, (0.5 + (erlang:get({This, 'horizontal_pGDRectanglePath'}) / (erlang:get({This, '$class'})):duration(This)))),
                ok; false ->
            begin
                erlang:put({This, 'progress_pGDRectanglePath'}, 0.0) end end end end
        end.

edge(This) ->
        try
        T = (erlang:get({This, 'progress_pGDRectanglePath'}) * (erlang:get({This, '$class'})):duration(This)),
        case (T < erlang:get({This, 'horizontal_pGDRectanglePath'})) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        case (T < (erlang:get({This, 'horizontal_pGDRectanglePath'}) + erlang:get({This, 'vertical_pGDRectanglePath'}))) of
            true ->
            throw({'$return', 1});
            false -> ok
        end,
        case (T < ((2.0 * erlang:get({This, 'horizontal_pGDRectanglePath'})) + erlang:get({This, 'vertical_pGDRectanglePath'}))) of
            true ->
            throw({'$return', 2});
            false -> ok
        end,
        3
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

matches(This, Condition) when (is_list(Condition) orelse Condition =:= undefined) ->
        try
        Edge = (erlang:get({This, '$class'})):edge(This),
        Moving = (((((Edge + (case erlang:get({This, 'clockwise_pGDRectanglePath'}) of true -> 0; false -> 2 end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem 4),
        begin
            Switch_N67800 = Condition,
            case lists:member(Switch_N67800, ["IsMovingClockwise"]) of true ->
                throw({'$return', erlang:get({This, 'clockwise_pGDRectanglePath'})}); false ->
            case lists:member(Switch_N67800, ["IsMovingRight"]) of true ->
                throw({'$return', (Moving =:= 0)}); false ->
            case lists:member(Switch_N67800, ["IsMovingDown"]) of true ->
                throw({'$return', (Moving =:= 1)}); false ->
            case lists:member(Switch_N67800, ["IsMovingLeft"]) of true ->
                throw({'$return', (Moving =:= 2)}); false ->
            case lists:member(Switch_N67800, ["IsMovingUp"]) of true ->
                throw({'$return', (Moving =:= 3)}); false ->
            case lists:member(Switch_N67800, ["IsOnTop"]) of true ->
                throw({'$return', (Edge =:= 0)}); false ->
            case lists:member(Switch_N67800, ["IsOnRight"]) of true ->
                throw({'$return', (Edge =:= 1)}); false ->
            case lists:member(Switch_N67800, ["IsOnBottom"]) of true ->
                throw({'$return', (Edge =:= 2)}); false ->
            case lists:member(Switch_N67800, ["IsOnLeft"]) of true ->
                throw({'$return', (Edge =:= 3)}); false ->
            begin
                erlang:error({'IllegalArgumentException', Condition}) end end end end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

value(This, Property) when (is_list(Property) orelse Property =:= undefined) ->
        try
        begin
            Switch_N68231 = Property,
            case lists:member(Switch_N68231, ["HorizontalEdgeDuration"]) of true ->
                throw({'$return', erlang:get({This, 'horizontal_pGDRectanglePath'})}); false ->
            case lists:member(Switch_N68231, ["VerticalEdgeDuration"]) of true ->
                throw({'$return', erlang:get({This, 'vertical_pGDRectanglePath'})}); false ->
            case lists:member(Switch_N68231, ["Left"]) of true ->
                throw({'$return', erlang:get({This, 'left_pGDRectanglePath'})}); false ->
            case lists:member(Switch_N68231, ["Right"]) of true ->
                throw({'$return', erlang:get({This, 'right_pGDRectanglePath'})}); false ->
            case lists:member(Switch_N68231, ["Top"]) of true ->
                throw({'$return', erlang:get({This, 'top_pGDRectanglePath'})}); false ->
            case lists:member(Switch_N68231, ["Bottom"]) of true ->
                throw({'$return', erlang:get({This, 'bottom_pGDRectanglePath'})}); false ->
            case lists:member(Switch_N68231, ["Width"]) of true ->
                throw({'$return', (erlang:get({This, 'right_pGDRectanglePath'}) - erlang:get({This, 'left_pGDRectanglePath'}))}); false ->
            case lists:member(Switch_N68231, ["Height"]) of true ->
                throw({'$return', (erlang:get({This, 'bottom_pGDRectanglePath'}) - erlang:get({This, 'top_pGDRectanglePath'}))}); false ->
            case lists:member(Switch_N68231, ["LoopDuration"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):duration(This)}); false ->
            case lists:member(Switch_N68231, ["CurrentTime"]) of true ->
                throw({'$return', (erlang:get({This, 'progress_pGDRectanglePath'}) * (erlang:get({This, '$class'})):duration(This))}); false ->
            begin
                erlang:error({'IllegalArgumentException', Property}) end end end end end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toggle(This) ->
        erlang:put({This, 'clockwise_pGDRectanglePath'}, (not erlang:get({This, 'clockwise_pGDRectanglePath'}))).

set(This, Property, Value) when (is_list(Property) orelse Property =:= undefined), is_number(Value) ->
        begin
            Switch_N68754 = Property,
            case lists:member(Switch_N68754, ["SetLeft"]) of true ->
                erlang:put({This, 'left_pGDRectanglePath'}, Value),
                ok; false ->
            case lists:member(Switch_N68754, ["SetRight"]) of true ->
                erlang:put({This, 'right_pGDRectanglePath'}, Value),
                ok; false ->
            case lists:member(Switch_N68754, ["SetTop"]) of true ->
                erlang:put({This, 'top_pGDRectanglePath'}, Value),
                ok; false ->
            case lists:member(Switch_N68754, ["SetBottom"]) of true ->
                erlang:put({This, 'bottom_pGDRectanglePath'}, Value),
                ok; false ->
            case lists:member(Switch_N68754, ["SetHorizontalEdgeDuration"]) of true ->
                erlang:put({This, 'horizontal_pGDRectanglePath'}, erlang:max(0.001, Value)),
                ok; false ->
            case lists:member(Switch_N68754, ["SetVerticalEdgeDuration"]) of true ->
                erlang:put({This, 'vertical_pGDRectanglePath'}, erlang:max(0.001, Value)),
                ok; false ->
            begin
                erlang:error({'IllegalArgumentException', Property}) end end end end end end end
        end.

ease(This, T) when is_number(T) ->
        try
        case ("easeInOutSine" =:= erlang:get({This, 'easing_pGDRectanglePath'})) of
            true ->
            throw({'$return', (((1 - math:cos((erlang:get(allbinary_java:static_key('Math', 'PI')) * T)))) * 0.5)});
            false -> ok
        end,
        case ("easeInOutBack" =:= erlang:get({This, 'easing_pGDRectanglePath'})) of
            true ->
            S = (1.70158 * 1.525),
            X = case (T < 0.5) of true -> (2.0 * T); false -> ((2.0 * T) - 2.0) end,
            throw({'$return', case (T < 0.5) of true -> (((X * X) * (((((S + 1.0)) * X) - S))) / 2.0); false -> (((((X * X) * (((((S + 1.0)) * X) + S))) + 2.0)) / 2.0) end});
            false -> ok
        end,
        case ("easeInOutQuad" =:= erlang:get({This, 'easing_pGDRectanglePath'})) of
            true ->
            throw({'$return', case (T < 0.5) of true -> ((2.0 * T) * T); false -> (1.0 - ((2.0 * ((1.0 - T))) * ((1.0 - T)))) end});
            false -> ok
        end,
        T
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
step(This, Layer, Millis) when is_integer(Millis) ->
        try
        case (This =:= erlang:get(allbinary_java:static_key('GDRectanglePath', 'EMPTY'))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Dx = ((erlang:get({Layer, '$class'})):getXP(Layer) - erlang:get({This, 'previousX_pGDRectanglePath'})),
        Dy = ((erlang:get({Layer, '$class'})):getYP(Layer) - erlang:get({This, 'previousY_pGDRectanglePath'})),
        erlang:put({This, 'left_pGDRectanglePath'}, (erlang:get({This, 'left_pGDRectanglePath'}) + float(Dx))),
        erlang:put({This, 'right_pGDRectanglePath'}, (erlang:get({This, 'right_pGDRectanglePath'}) + float(Dx))),
        erlang:put({This, 'top_pGDRectanglePath'}, (erlang:get({This, 'top_pGDRectanglePath'}) + float(Dy))),
        erlang:put({This, 'bottom_pGDRectanglePath'}, (erlang:get({This, 'bottom_pGDRectanglePath'}) + float(Dy))),
        Time = ((erlang:get({This, '$class'})):duration(This) * erlang:get({This, 'progress_pGDRectanglePath'})),
        Edge = (erlang:get({This, '$class'})):edge(This),
        erlang:put({local, ?MODULE, 'N69910', x}, erlang:get({This, 'left_pGDRectanglePath'})),
        erlang:put({local, ?MODULE, 'N69910', y}, erlang:get({This, 'top_pGDRectanglePath'})),
        Width = (erlang:get({This, 'right_pGDRectanglePath'}) - erlang:get({This, 'left_pGDRectanglePath'})),
        Height = (erlang:get({This, 'bottom_pGDRectanglePath'}) - erlang:get({This, 'top_pGDRectanglePath'})),
        begin
            Switch_N70472 = Edge,
            case lists:member(Switch_N70472, [0]) of true ->
                erlang:put({local, ?MODULE, 'N69910', x}, (erlang:get({local, ?MODULE, 'N69910', x}) + (Width * (erlang:get({This, '$class'})):ease(This, (Time / erlang:get({This, 'horizontal_pGDRectanglePath'})))))),
                ok; false ->
            case lists:member(Switch_N70472, [1]) of true ->
                erlang:put({local, ?MODULE, 'N69910', x}, erlang:get({This, 'right_pGDRectanglePath'})),
                erlang:put({local, ?MODULE, 'N69910', y}, (erlang:get({local, ?MODULE, 'N69910', y}) + (Height * (erlang:get({This, '$class'})):ease(This, (((Time - erlang:get({This, 'horizontal_pGDRectanglePath'}))) / erlang:get({This, 'vertical_pGDRectanglePath'})))))),
                ok; false ->
            case lists:member(Switch_N70472, [2]) of true ->
                erlang:put({local, ?MODULE, 'N69910', y}, erlang:get({This, 'bottom_pGDRectanglePath'})),
                erlang:put({local, ?MODULE, 'N69910', x}, (erlang:get({This, 'right_pGDRectanglePath'}) - (Width * (erlang:get({This, '$class'})):ease(This, ((((Time - erlang:get({This, 'horizontal_pGDRectanglePath'})) - erlang:get({This, 'vertical_pGDRectanglePath'}))) / erlang:get({This, 'horizontal_pGDRectanglePath'})))))),
                ok; false ->
            case lists:member(Switch_N70472, [3]) of true ->
                erlang:put({local, ?MODULE, 'N69910', y}, (erlang:get({This, 'bottom_pGDRectanglePath'}) - (Height * (erlang:get({This, '$class'})):ease(This, ((((Time - (2.0 * erlang:get({This, 'horizontal_pGDRectanglePath'}))) - erlang:get({This, 'vertical_pGDRectanglePath'}))) / erlang:get({This, 'vertical_pGDRectanglePath'})))))),
                ok; false ->
            begin
                erlang:error({'IllegalStateException'}) end end end end end
        end,
        erlang:put({This, 'previousX_pGDRectanglePath'}, trunc(erlang:round(erlang:get({local, ?MODULE, 'N69910', x})))),
        erlang:put({This, 'previousY_pGDRectanglePath'}, trunc(erlang:round(erlang:get({local, ?MODULE, 'N69910', y})))),
        (fun(Target_N71162) -> (erlang:get({Target_N71162, '$class'})):setX(Target_N71162, erlang:get({This, 'previousX_pGDRectanglePath'})) end)(erlang:get({Layer, gdObject})),
        (fun(Target_N71204) -> (erlang:get({Target_N71204, '$class'})):setY(Target_N71204, erlang:get({This, 'previousY_pGDRectanglePath'})) end)(erlang:get({Layer, gdObject})),
        (erlang:get({Layer, '$class'})):updatePosition(Layer),
        erlang:put({This, 'progress_pGDRectanglePath'}, (erlang:get({This, 'progress_pGDRectanglePath'}) + (float(((((case erlang:get({This, 'clockwise_pGDRectanglePath'}) of true -> 1; false -> (-1) end) * Millis) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) / ((1000.0 * (erlang:get({This, '$class'})):duration(This)))))),
        erlang:put({This, 'progress_pGDRectanglePath'}, (erlang:get({This, 'progress_pGDRectanglePath'}) - erlang:floor(erlang:get({This, 'progress_pGDRectanglePath'}))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

