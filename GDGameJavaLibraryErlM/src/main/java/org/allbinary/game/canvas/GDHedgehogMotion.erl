% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.IdentityHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.canvas.GDHedgehogMotion.GDHedgehogMotion_Body
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDHedgehogMotion.GDHedgehogMotion_Profile

-module('GDHedgehogMotion').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'bodies_pGDHedgehogMotion'}, 'IdentityHashMap':new()),
    ok.

'$fields'() -> ['bodies_pGDHedgehogMotion'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


body(This, Layer) ->
        case (not (fun(Target_N65831) -> (erlang:get({Target_N65831, '$class'})):containsKey(Target_N65831, Layer) end)(erlang:get({This, 'bodies_pGDHedgehogMotion'}))) of
            true ->
            (fun(Target_N65870) -> (erlang:get({Target_N65870, '$class'})):put(Target_N65870, Layer, 'GDHedgehogMotion_Body':new(Layer)) end)(erlang:get({This, 'bodies_pGDHedgehogMotion'}));
            false -> ok
        end,
        (fun(Target_N65931) -> (erlang:get({Target_N65931, '$class'})):get(Target_N65931, Layer) end)(erlang:get({This, 'bodies_pGDHedgehogMotion'})).

reset(This) ->
        (fun(Target_N66023) -> (erlang:get({Target_N66023, '$class'})):clear(Target_N66023) end)(erlang:get({This, 'bodies_pGDHedgehogMotion'})).

control(This, Layer, Control) when (is_list(Control) orelse Control =:= undefined) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        case ("Left" =:= Control) of
            true ->
            erlang:put({Body, left}, true);
            false ->
            case ("Right" =:= Control) of
            true ->
            erlang:put({Body, right}, true);
            false ->
            case ("Jump" =:= Control) of
            true ->
            erlang:put({Body, jump}, true);
            false -> ok
        end
        end
        end.

approach(Value, Target, Change) when is_number(Value), is_number(Target), is_number(Change) ->
        case (Value < Target) of true -> erlang:min(Target, (Value + Change)); false -> erlang:max(Target, (Value - Change)) end.

% throws Exception
step(This, Layer, State, Profile, Milliseconds, Name, Controls, Gravity, Jump, MaxSpeed, FallLimit, Acceleration, AirAcceleration, Friction, Braking, JumpReducer, OriginToFoot, Sensor) when is_integer(Milliseconds), (is_list(Name) orelse Name =:= undefined), is_boolean(Controls), is_number(Gravity), is_number(Jump), is_number(MaxSpeed), is_number(FallLimit), is_number(Acceleration), is_number(AirAcceleration), is_number(Friction), is_number(Braking), is_number(JumpReducer), is_number(OriginToFoot), is_number(Sensor) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        AnyType = allbinary_java:handout({Layer, gdObject}),
        Foot = allbinary_java:handout({AnyType, height}),
        case Controls of
            true ->
            allbinary_java:rput({Body, left}, (erlang:get({Body, left}) bor (erlang:get({State, '$class'})):held(State, "Left"))),
            allbinary_java:rput({Body, right}, (erlang:get({Body, right}) bor (erlang:get({State, '$class'})):held(State, "Right"))),
            allbinary_java:rput({Body, jump}, (erlang:get({Body, jump}) bor (erlang:get({State, '$class'})):held(State, "Space")));
            false -> ok
        end,
        case ((erlang:round(allbinary_java:handout({Body, x})) =/= (erlang:get({Layer, '$class'})):getXP(Layer)) orelse (erlang:round(allbinary_java:handout({Body, y})) =/= (erlang:get({Layer, '$class'})):getYP(Layer))) of
            true ->
            allbinary_java:took({Body, x}, (erlang:get({Layer, '$class'})):getXP(Layer)),
            allbinary_java:took({Body, y}, (erlang:get({Layer, '$class'})):getYP(Layer)),
            erlang:put({Body, grounded}, false);
            false -> ok
        end,
        case (not erlang:get({Body, placed})) of
            true ->
            allbinary_java:rput({Body, y}, (erlang:get({Body, y}) - (Foot - OriginToFoot))),
            erlang:put({Body, placed}, true);
            false -> ok
        end,
        Direction = ((((case erlang:get({Body, right}) of true -> 1; false -> 0 end) - (case erlang:get({Body, left}) of true -> 1; false -> 0 end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case (((not erlang:get({Body, jump})) andalso erlang:get({Body, previousJump})) andalso (erlang:get({Body, vy}) < ((-Jump) * JumpReducer))) of
            true ->
            erlang:put({Body, vy}, ((-Jump) * JumpReducer));
            false -> ok
        end,
        Steps = erlang:max(1, trunc(erlang:ceil((erlang:min(100, Milliseconds) / 8.0)))),
        Dt = allbinary_java:divide((erlang:min(100, Milliseconds) * 0.001), Steps),
        lists:foreach(fun(I) ->
            Bottom = (erlang:get({Body, y}) + Foot),
            Rate = case erlang:get({Body, grounded}) of true -> (case (Direction =:= 0) of true -> Friction; false -> (case ((erlang:get({Body, vx}) * Direction) < 0) of true -> Braking; false -> Acceleration end) end); false -> AirAcceleration end,
            case ((Direction =/= 0) orelse erlang:get({Body, grounded})) of
                true ->
                allbinary_java:took({Body, vx}, 'GDHedgehogMotion':approach(allbinary_java:handout({Body, vx}), (float(Direction) * MaxSpeed), (Rate * Dt)));
                false -> ok
            end,
            case ((erlang:get({Body, grounded}) andalso erlang:get({Body, jump})) andalso (not erlang:get({Body, previousJump}))) of
                true ->
                allbinary_java:rput({Body, vy}, (-Jump)),
                erlang:put({Body, grounded}, false);
                false -> ok
            end,
            Dx = (erlang:get({Body, vx}) * Dt),
            allbinary_java:rput({Body, x}, (erlang:get({Body, x}) + Dx)),
            allbinary_java:took({Body, vy}, erlang:min(FallLimit, (erlang:get({Body, vy}) + (Gravity * Dt)))),
            Dy = (erlang:get({Body, vy}) * Dt),
            Snap = case erlang:get({Body, grounded}) of true -> erlang:max(3, (erlang:abs(Dx) + 1)); false -> 1 end,
            Surface = (erlang:get({Profile, '$class'})):support(Profile, (erlang:get({Body, x}) + Sensor), Bottom, Snap, erlang:max(Snap, Dy)),
            case ((erlang:get({Body, vy}) >= 0) andalso 'Double':isFinite(Surface)) of
                true ->
                allbinary_java:rput({Body, y}, (Surface - Foot)),
                erlang:put({Body, vy}, 0),
                erlang:put({Body, grounded}, true);
                false ->
                erlang:put({Body, grounded}, false),
                allbinary_java:rput({Body, y}, (erlang:get({Body, y}) + Dy))
            end
        end, allbinary_java:seq(0, Steps - 1)),
        (erlang:get({AnyType, '$class'})):setX(AnyType, trunc(erlang:round(allbinary_java:handout({Body, x})))),
        (erlang:get({AnyType, '$class'})):setY(AnyType, trunc(erlang:round(allbinary_java:handout({Body, y})))),
        (erlang:get({Layer, '$class'})):updatePosition(Layer),
        Prefix = allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", Name]), "."]),
        (fun(Target_N69239) -> (erlang:get({Target_N69239, '$class'})):set(Target_N69239, AnyType, allbinary_java:string_concat([Prefix, "GroundSpeed"]), allbinary_java:handout({Body, vx})) end)(erlang:get({State, variables})),
        (fun(Target_N69311) -> (erlang:get({Target_N69311, '$class'})):set(Target_N69311, AnyType, allbinary_java:string_concat([Prefix, "SpeedX"]), allbinary_java:handout({Body, vx})) end)(erlang:get({State, variables})),
        (fun(Target_N69383) -> (erlang:get({Target_N69383, '$class'})):set(Target_N69383, AnyType, allbinary_java:string_concat([Prefix, "SpeedY"]), allbinary_java:handout({Body, vy})) end)(erlang:get({State, variables})),
        (fun(Target_N69455) -> (erlang:get({Target_N69455, '$class'})):set(Target_N69455, AnyType, allbinary_java:string_concat([Prefix, "IsOnFloor"]), allbinary_java:handout({Body, grounded})) end)(erlang:get({State, variables})),
        (fun(Target_N69527) -> (erlang:get({Target_N69527, '$class'})):set(Target_N69527, AnyType, allbinary_java:string_concat([Prefix, "IsJumping"]), ((not erlang:get({Body, grounded})) andalso (erlang:get({Body, vy}) < 0))) end)(erlang:get({State, variables})),
        (fun(Target_N69634) -> (erlang:get({Target_N69634, '$class'})):set(Target_N69634, AnyType, allbinary_java:string_concat([Prefix, "IsLeftKeyPressed"]), allbinary_java:handout({Body, left})) end)(erlang:get({State, variables})),
        (fun(Target_N69706) -> (erlang:get({Target_N69706, '$class'})):set(Target_N69706, AnyType, allbinary_java:string_concat([Prefix, "IsRightKeyPressed"]), allbinary_java:handout({Body, right})) end)(erlang:get({State, variables})),
        allbinary_java:rput({Body, previousJump}, erlang:get({Body, jump})),
        erlang:put({Body, left}, false),
        erlang:put({Body, right}, false),
        erlang:put({Body, jump}, false).

