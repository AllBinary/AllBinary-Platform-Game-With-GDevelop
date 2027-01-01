% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.Arrays
% import javax.microedition.lcdui.Graphics

-module('GDFlashTransition').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'NONE'}, array:new(0, {default, undefined})),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'clock_pGDFlashTransition', undefined),
    allbinary_java:init_field(This, 'start_pGDFlashTransition', 0),
    allbinary_java:init_field(This, 'duration_pGDFlashTransition', 0),
    allbinary_java:init_field(This, 'color_pGDFlashTransition', 0),
    allbinary_java:init_field(This, 'opacity_pGDFlashTransition', 0),
    allbinary_java:init_field(This, 'type_pGDFlashTransition', undefined),
    allbinary_java:init_field(This, 'direction_pGDFlashTransition', undefined),
    erlang:put({This,'row_pGDFlashTransition'}, array:new(0, {default, 0})),
    ok.

'$fields'() -> ['clock_pGDFlashTransition', 'start_pGDFlashTransition', 'duration_pGDFlashTransition', 'color_pGDFlashTransition', 'opacity_pGDFlashTransition', 'type_pGDFlashTransition', 'direction_pGDFlashTransition', 'row_pGDFlashTransition'].


new(Clock, Color, Seconds, Type, Direction, Opacity) when is_integer(Color), is_number(Seconds), (is_list(Type) orelse Type =:= undefined), (is_list(Direction) orelse Direction =:= undefined), is_integer(Opacity) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Clock, Color, Seconds, Type, Direction, Opacity),
    This.

'$init'(This, Clock, Color, Seconds, Type, Direction, Opacity) when is_integer(Color), is_number(Seconds), (is_list(Type) orelse Type =:= undefined), (is_list(Direction) orelse Direction =:= undefined), is_integer(Opacity) ->
    init_fields(This),
        allbinary_java:rput({This, 'clock_pGDFlashTransition'}, Clock),
        erlang:put({This, 'start_pGDFlashTransition'}, (erlang:get({Clock, '$class'})):sceneTime(Clock)),
        erlang:put({This, 'duration_pGDFlashTransition'}, erlang:max(0, erlang:round((Seconds * 1000.0)))),
        erlang:put({This, 'color_pGDFlashTransition'}, (Color band 16#ffffff)),
        erlang:put({This, 'opacity_pGDFlashTransition'}, case (Opacity =< 0) of true -> 255; false -> erlang:min(255, Opacity) end),
        allbinary_java:rput({This, 'type_pGDFlashTransition'}, case (Type =:= "") of true -> "Flash"; false -> Type end),
        allbinary_java:rput({This, 'direction_pGDFlashTransition'}, Direction).

ended(This) ->
        (((fun(Target_N66471) -> (erlang:get({Target_N66471, '$class'})):sceneTime(Target_N66471) end)(erlang:get({This, 'clock_pGDFlashTransition'})) - erlang:get({This, 'start_pGDFlashTransition'})) >= erlang:get({This, 'duration_pGDFlashTransition'})).

progress(This) ->
        try
        Elapsed = erlang:max(0, ((fun(Target_N66577) -> (erlang:get({Target_N66577, '$class'})):sceneTime(Target_N66577) end)(erlang:get({This, 'clock_pGDFlashTransition'})) - erlang:get({This, 'start_pGDFlashTransition'}))),
        T = case (erlang:get({This, 'duration_pGDFlashTransition'}) =:= 0) of true -> 1; false -> erlang:min(1.0, (float(Elapsed) / float(erlang:get({This, 'duration_pGDFlashTransition'})))) end,
        case (erlang:get({This, 'direction_pGDFlashTransition'}) =:= "Backward") of
            true ->
            throw({'$return', (1.0 - T)});
            false -> ok
        end,
        case (erlang:get({This, 'direction_pGDFlashTransition'}) =:= "Both") of
            true ->
            throw({'$return', erlang:min((2.0 * T), (2.0 * ((1.0 - T))))});
            false -> ok
        end,
        T
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paint(This, Graphics) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66923'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66923'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66923', inset}]] end,
        try
        try
        Progress = (erlang:get({This, '$class'})):progress(This),
        case (Progress =< 0.0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Left = (erlang:get({Graphics, '$class'})):getClipX(Graphics),
        Top = (erlang:get({Graphics, '$class'})):getClipY(Graphics),
        Width = (erlang:get({Graphics, '$class'})):getClipWidth(Graphics),
        Height = (erlang:get({Graphics, '$class'})):getClipHeight(Graphics),
        case ((Width =< 0) orelse (Height =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Alpha = case (erlang:get({This, 'type_pGDFlashTransition'}) =:= "Flash") of true -> trunc(erlang:round((Progress * float(erlang:get({This, 'opacity_pGDFlashTransition'}))))); false -> erlang:get({This, 'opacity_pGDFlashTransition'}) end,
        case (Alpha =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        W = case (erlang:get({This, 'type_pGDFlashTransition'}) =:= "Horizontal") of true -> trunc(erlang:round((Progress * float(Width)))); false -> Width end,
        H = case (erlang:get({This, 'type_pGDFlashTransition'}) =:= "Vertical") of true -> trunc(erlang:round((Progress * float(Height)))); false -> Height end,
        case ((W =:= 0) orelse (H =:= 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Circle = ((erlang:get({This, 'type_pGDFlashTransition'}) =:= "Circular") andalso (Progress < 1.0)),
        Radius = trunc(erlang:ceil(((((allbinary_java:math_hypot(Width, Height) * 0.5) + 1)) * Progress))),
        case (Alpha =:= 255) of
            true ->
            Original = (erlang:get({Graphics, '$class'})):getColor(Graphics),
            try
                (erlang:get({Graphics, '$class'})):setColor(Graphics, (16#ff000000 bor erlang:get({This, 'color_pGDFlashTransition'}))),
                case Circle of
                    true ->
                    (erlang:get({Graphics, '$class'})):fillArc(Graphics, ((((Left + (Width div 2)) - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + (Height div 2)) - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Radius * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Radius * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, 360);
                    false ->
                    (erlang:get({Graphics, '$class'})):fillRect(Graphics, Left, Top, W, H)
                end
            after
                (erlang:get({Graphics, '$class'})):setColor(Graphics, Original)
            end,
            throw({'$return', ok});
            false -> ok
        end,
        case (array:size(erlang:get({This, 'row_pGDFlashTransition'})) < W) of
            true ->
            erlang:put({This, 'row_pGDFlashTransition'}, array:new(W, {default, 0}));
            false -> ok
        end,
        allbinary_java:array_changed({This, 'row_pGDFlashTransition'}, 'Arrays':fill(erlang:get({This, 'row_pGDFlashTransition'}), (((((Alpha bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor erlang:get({This, 'color_pGDFlashTransition'})))),
        lists:foreach(fun(Y) ->
            try
            erlang:put({local, ?MODULE, 'N66923', inset}, 0),
            case Circle of
                true ->
                Dy = (((Y - (Height div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                case (erlang:abs(Dy) >= Radius) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Half = trunc(math:sqrt(((float(Radius) * float(Radius)) - (float(Dy) * float(Dy))))),
                erlang:put({local, ?MODULE, 'N66923', inset}, erlang:max(0, ((((Width div 2) - Half) + 16#80000000) band 16#FFFFFFFF - 16#80000000)));
                false -> ok
            end,
            begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N68802 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'row_pGDFlashTransition'}), 0, W, (((Left + erlang:get({local, ?MODULE, 'N66923', inset})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + Y) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((W - (2 * erlang:get({local, ?MODULE, 'N66923', inset}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 1, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N68819 -> allbinary_java:out_array_back({This, 'row_pGDFlashTransition'}, OutArray_N68819) end, OutArrayCall_N68802 end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, H - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66923'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

