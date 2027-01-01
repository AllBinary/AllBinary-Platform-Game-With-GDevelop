% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.HashSet
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject

-module('GDRtsSelection').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'selected_pGDRtsSelection'}, 'HashSet':new()),
    allbinary_java:rput({This,'preview_pGDRtsSelection'}, 'HashSet':new()),
    allbinary_java:init_field(This, 'startX_pGDRtsSelection', 0),
    allbinary_java:init_field(This, 'startY_pGDRtsSelection', 0),
    allbinary_java:init_field(This, 'dragging_pGDRtsSelection', false),
    allbinary_java:init_field(This, 'additive_pGDRtsSelection', false),
    allbinary_java:init_field(This, 'subtractive_pGDRtsSelection', false),
    ok.

'$fields'() -> ['selected_pGDRtsSelection', 'preview_pGDRtsSelection', 'startX_pGDRtsSelection', 'startY_pGDRtsSelection', 'dragging_pGDRtsSelection', 'additive_pGDRtsSelection', 'subtractive_pGDRtsSelection'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


reset(This) ->
        (fun(Target_N65942) -> (erlang:get({Target_N65942, '$class'})):clear(Target_N65942) end)(erlang:get({This, 'selected_pGDRtsSelection'})),
        (fun(Target_N65965) -> (erlang:get({Target_N65965, '$class'})):clear(Target_N65965) end)(erlang:get({This, 'preview_pGDRtsSelection'})),
        erlang:put({This, 'dragging_pGDRtsSelection'}, false).

contains(This, Unit, Pending) when is_boolean(Pending) ->
        (fun(Target_N66030) -> (erlang:get({Target_N66030, '$class'})):contains(Target_N66030, Unit) end)((case Pending of true -> erlang:get({This, 'preview_pGDRtsSelection'}); false -> erlang:get({This, 'selected_pGDRtsSelection'}) end)).

% throws Exception
update(This, State, Units, Painter, X, Y, Button, Add, Subtract, Color) when is_integer(X), is_integer(Y), (is_list(Button) orelse Button =:= undefined), (is_list(Add) orelse Add =:= undefined), (is_list(Subtract) orelse Subtract =:= undefined), is_integer(Color) ->
        try
        (fun(Target_N66157) -> (erlang:get({Target_N66157, '$class'})):beginFrame(Target_N66157) end)((erlang:get({Painter, '$class'})):control(Painter)),
        Pressed = (erlang:get({State, '$class'})):pointerDown(State, Button),
        case (Pressed andalso (not erlang:get({This, 'dragging_pGDRtsSelection'}))) of
            true ->
            erlang:put({This, 'dragging_pGDRtsSelection'}, true),
            erlang:put({This, 'startX_pGDRtsSelection'}, X),
            erlang:put({This, 'startY_pGDRtsSelection'}, Y),
            erlang:put({This, 'additive_pGDRtsSelection'}, (erlang:get({State, '$class'})):held(State, Add)),
            erlang:put({This, 'subtractive_pGDRtsSelection'}, (erlang:get({State, '$class'})):held(State, Subtract)),
            case ((not erlang:get({This, 'additive_pGDRtsSelection'})) andalso (not erlang:get({This, 'subtractive_pGDRtsSelection'}))) of
                true ->
                (fun(Target_N66498) -> (erlang:get({Target_N66498, '$class'})):clear(Target_N66498) end)(erlang:get({This, 'selected_pGDRtsSelection'}));
                false -> ok
            end;
            false -> ok
        end,
        case (not erlang:get({This, 'dragging_pGDRtsSelection'})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Left = erlang:min(erlang:get({This, 'startX_pGDRtsSelection'}), X),
        Right = erlang:max(erlang:get({This, 'startX_pGDRtsSelection'}), X),
        Top = erlang:min(erlang:get({This, 'startY_pGDRtsSelection'}), Y),
        Bottom = erlang:max(erlang:get({This, 'startY_pGDRtsSelection'}), Y),
        Box = ((Left =/= Right) andalso (Top =/= Bottom)),
        case (Pressed andalso Box) of
            true ->
            (fun(Target_N66935) -> (erlang:get({Target_N66935, '$class'})):rectangle(Target_N66935, Left, Top, Right, Bottom, Color) end)((erlang:get({Painter, '$class'})):control(Painter));
            false -> ok
        end,
        (fun(Target_N67009) -> (erlang:get({Target_N67009, '$class'})):clear(Target_N67009) end)(erlang:get({This, 'preview_pGDRtsSelection'})),
        lists:foreach(fun(Unit) ->
            try
            case (erlang:get({Unit, '$class'})):isDestroyed(Unit) of
                true ->
                (fun(Target_N67064) -> (erlang:get({Target_N67064, '$class'})):remove(Target_N67064, Unit) end)(erlang:get({This, 'selected_pGDRtsSelection'})),
                throw('$continue');
                false -> ok
            end,
            AnyType = allbinary_java:handout({Unit, gdObject}),
            CenterX = ((erlang:get({AnyType, '$class'})):'CenterX'(AnyType) - (erlang:get({Unit, '$class'})):spriteOriginX(Unit)),
            CenterY = ((erlang:get({AnyType, '$class'})):'CenterY'(AnyType) - (erlang:get({Unit, '$class'})):spriteOriginY(Unit)),
            Contains = case Box of true -> ((((CenterX >= Left) andalso (CenterX =< Right)) andalso (CenterY >= Top)) andalso (CenterY =< Bottom)); false -> (erlang:get({Unit, '$class'})):pathContains(Unit, X, Y) end,
            case Contains of
                true ->
                (fun(Target_N67480) -> (erlang:get({Target_N67480, '$class'})):add(Target_N67480, Unit) end)(erlang:get({This, 'preview_pGDRtsSelection'}));
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Units)),
        case (not Pressed) of
            true ->
            case erlang:get({This, 'subtractive_pGDRtsSelection'}) of
                true ->
                (fun(Target_N67642) -> (erlang:get({Target_N67642, '$class'})):removeAll(Target_N67642, erlang:get({This, 'preview_pGDRtsSelection'})) end)(erlang:get({This, 'selected_pGDRtsSelection'}));
                false ->
                (fun(Target_N67598) -> (erlang:get({Target_N67598, '$class'})):addAll(Target_N67598, erlang:get({This, 'preview_pGDRtsSelection'})) end)(erlang:get({This, 'selected_pGDRtsSelection'}))
            end,
            (fun(Target_N67682) -> (erlang:get({Target_N67682, '$class'})):clear(Target_N67682) end)(erlang:get({This, 'preview_pGDRtsSelection'})),
            erlang:put({This, 'dragging_pGDRtsSelection'}, false);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

