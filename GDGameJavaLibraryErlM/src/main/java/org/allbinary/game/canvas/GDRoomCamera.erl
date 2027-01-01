% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject

-module('GDRoomCamera').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'active_pGDRoomCamera'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'centerX_pGDRoomCamera', 0.0),
    allbinary_java:init_field(This, 'centerY_pGDRoomCamera', 0.0),
    allbinary_java:init_field(This, changed, false),
    allbinary_java:init_field(This, moving, false),
    allbinary_java:init_field(This, zooming, false),
    ok.

'$fields'() -> ['active_pGDRoomCamera', 'centerX_pGDRoomCamera', 'centerY_pGDRoomCamera', changed, moving, zooming].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


reset(This) ->
        (fun(Target_N65842) -> (erlang:get({Target_N65842, '$class'})):clear(Target_N65842) end)(erlang:get({This, 'active_pGDRoomCamera'})),
        erlang:put({This, changed}, false),
        erlang:put({This, moving}, false),
        erlang:put({This, zooming}, false).

target(Position, Start, Size, View, Margin) when is_number(Position), is_integer(Start), is_integer(Size), is_integer(View), is_number(Margin) ->
        try
        case ((float(Size) + (2.0 * Margin)) =< float(View)) of
            true ->
            throw({'$return', (float(Start) + (float(Size) * 0.5))});
            false -> ok
        end,
        erlang:max(((float(Start) - Margin) + (float(View) * 0.5)), erlang:min(Position, ((float((((Start + Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + Margin) - (float(View) * 0.5))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
follow(This, State, Rooms, Trigger, Camera, Speed, MaxZoom, MinZoom, Margin, Width, Height) when (is_list(Camera) orelse Camera =:= undefined), is_number(Speed), is_number(MaxZoom), is_number(MinZoom), is_number(Margin), is_integer(Width), is_integer(Height) ->
        try
        erlang:put({This, changed}, false),
        erlang:put({This, moving}, false),
        erlang:put({This, zooming}, false),
        X = (erlang:get({Trigger, '$class'})):'CenterX'(Trigger),
        Y = (erlang:get({Trigger, '$class'})):'CenterY'(Trigger),
        lists:foreach(fun(Layer) ->
            try
            Room = allbinary_java:handout({Layer, gdObject}),
            case (((((erlang:get({Layer, '$class'})):isDestroyed(Layer) orelse (X < (erlang:get({Room, '$class'})):'X'(Room))) orelse (X >= ((erlang:get({Room, '$class'})):'X'(Room) + erlang:get({Room, width})))) orelse (Y < (erlang:get({Room, '$class'})):'Y'(Room))) orelse (Y >= ((erlang:get({Room, '$class'})):'Y'(Room) + erlang:get({Room, height})))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (fun(Target_N66755) -> (erlang:get({Target_N66755, '$class'})):isEmpty(Target_N66755) end)(erlang:get({This, 'active_pGDRoomCamera'})) of
                true ->
                erlang:put({This, 'centerX_pGDRoomCamera'}, ((erlang:get({State, '$class'})):cameraLeft(State, Camera) + (float(Width) * 0.5))),
                erlang:put({This, 'centerY_pGDRoomCamera'}, ((erlang:get({State, '$class'})):cameraTop(State, Camera) + (float(Height) * 0.5)));
                false ->
                case ((fun(Target_N66781) -> (erlang:get({Target_N66781, '$class'})):get(Target_N66781, 0) end)(erlang:get({This, 'active_pGDRoomCamera'})) =/= Layer) of
                true ->
                erlang:put({This, changed}, true);
                false -> ok
            end
            end,
            (fun(Target_N66997) -> (erlang:get({Target_N66997, '$class'})):clear(Target_N66997) end)(erlang:get({This, 'active_pGDRoomCamera'})),
            (fun(Target_N67020) -> (erlang:get({Target_N67020, '$class'})):add(Target_N67020, Layer) end)(erlang:get({This, 'active_pGDRoomCamera'})),
            GoalX = 'GDRoomCamera':target(X, (erlang:get({Room, '$class'})):'X'(Room), erlang:get({Room, width}), Width, Margin),
            GoalY = 'GDRoomCamera':target(Y, (erlang:get({Room, '$class'})):'Y'(Room), erlang:get({Room, height}), Height, Margin),
            Fit = erlang:min(allbinary_java:divide(Width, ((erlang:get({Room, width}) + (2.0 * Margin)))), allbinary_java:divide(Height, ((erlang:get({Room, height}) + (2.0 * Margin))))),
            GoalZoom = erlang:max(MinZoom, erlang:min(case (MaxZoom > 0.0) of true -> MaxZoom; false -> 1 end, Fit)),
            Ratio = case (Speed > 0.0) of true -> Speed; false -> 0.1 end,
            Zoom = (erlang:get({State, '$class'})):cameraZoom(State, Camera),
            NextZoom = allbinary_java:divide(erlang:ceil((((Zoom + (((GoalZoom - Zoom)) * Ratio))) * 1000.0)), 1000),
            NextX = allbinary_java:divide(erlang:ceil((((erlang:get({This, 'centerX_pGDRoomCamera'}) + (((GoalX - erlang:get({This, 'centerX_pGDRoomCamera'}))) * Ratio))) * 100.0)), 100),
            NextY = allbinary_java:divide(erlang:ceil((((erlang:get({This, 'centerY_pGDRoomCamera'}) + (((GoalY - erlang:get({This, 'centerY_pGDRoomCamera'}))) * Ratio))) * 100.0)), 100),
            erlang:put({This, moving}, ((NextX /= erlang:get({This, 'centerX_pGDRoomCamera'})) orelse (NextY /= erlang:get({This, 'centerY_pGDRoomCamera'})))),
            erlang:put({This, zooming}, (NextZoom /= Zoom)),
            erlang:put({This, 'centerX_pGDRoomCamera'}, NextX),
            erlang:put({This, 'centerY_pGDRoomCamera'}, NextY),
            (erlang:get({State, '$class'})):easeView(State, Camera, (NextX - (float(Width) * 0.5)), (NextY - (float(Height) * 0.5)), NextZoom, 1),
            throw({'$return', ok})
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Rooms))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

