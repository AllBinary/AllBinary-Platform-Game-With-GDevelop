% Generated Code Do Not Modify
% package org.allbinary.game.layout
% import org.allbinary.game.layer.GDGameLayer

-module('GDTurret').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, 'minimum_pGDTurret', 0.0),
    allbinary_java:init_field(This, 'maximum_pGDTurret', 0.0),
    allbinary_java:init_field(This, 'speedMax_pGDTurret', 0.0),
    allbinary_java:init_field(This, 'acceleration_pGDTurret', 0.0),
    allbinary_java:init_field(This, 'deceleration_pGDTurret', 0.0),
    allbinary_java:init_field(This, 'rotate_pGDTurret', false),
    allbinary_java:init_field(This, 'origin_pGDTurret', 0.0),
    allbinary_java:init_field(This, 'angle_pGDTurret', 0.0),
    allbinary_java:init_field(This, 'speed_pGDTurret', 0.0),
    allbinary_java:init_field(This, 'clockwise_pGDTurret', false),
    allbinary_java:init_field(This, 'counterClockwise_pGDTurret', false),
    allbinary_java:init_field(This, 'moved_pGDTurret', false),
    ok.

'$fields'() -> [name, 'minimum_pGDTurret', 'maximum_pGDTurret', 'speedMax_pGDTurret', 'acceleration_pGDTurret', 'deceleration_pGDTurret', 'rotate_pGDTurret', 'origin_pGDTurret', 'angle_pGDTurret', 'speed_pGDTurret', 'clockwise_pGDTurret', 'counterClockwise_pGDTurret', 'moved_pGDTurret'].


new(Name, Minimum, Maximum, SpeedMax, Acceleration, Deceleration, Rotate) when (is_list(Name) orelse Name =:= undefined), is_number(Minimum), is_number(Maximum), is_number(SpeedMax), is_number(Acceleration), is_number(Deceleration), is_boolean(Rotate) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Minimum, Maximum, SpeedMax, Acceleration, Deceleration, Rotate),
    This.

'$init'(This, Name, Minimum, Maximum, SpeedMax, Acceleration, Deceleration, Rotate) when (is_list(Name) orelse Name =:= undefined), is_number(Minimum), is_number(Maximum), is_number(SpeedMax), is_number(Acceleration), is_number(Deceleration), is_boolean(Rotate) ->
    init_fields(This),
        allbinary_java:rput({This, name}, Name),
        erlang:put({This, 'minimum_pGDTurret'}, Minimum),
        erlang:put({This, 'maximum_pGDTurret'}, Maximum),
        erlang:put({This, 'speedMax_pGDTurret'}, SpeedMax),
        erlang:put({This, 'acceleration_pGDTurret'}, Acceleration),
        erlang:put({This, 'deceleration_pGDTurret'}, Deceleration),
        erlang:put({This, 'rotate_pGDTurret'}, Rotate),
        erlang:put({This, 'angle_pGDTurret'}, (erlang:get({This, '$class'})):limit(This, (((Minimum + Maximum)) / 2.0))),
        erlang:put({This, 'origin_pGDTurret'}, ((((Minimum + Maximum)) / 2.0) - 180.0)).

degrees(Value) when is_number(Value) ->
        (Value - (360 * erlang:floor((Value / 360.0)))).

limit(This, Value) when is_number(Value) ->
        try
        case (erlang:get({This, 'minimum_pGDTurret'}) == erlang:get({This, 'maximum_pGDTurret'})) of
            true ->
            throw({'$return', 'GDTurret':degrees(Value)});
            false -> ok
        end,
        case (erlang:get({This, 'minimum_pGDTurret'}) < erlang:get({This, 'maximum_pGDTurret'})) of
            true ->
            throw({'$return', erlang:max(erlang:get({This, 'minimum_pGDTurret'}), erlang:min(erlang:get({This, 'maximum_pGDTurret'}), Value))});
            false -> ok
        end,
        Value
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

target(This, AnyType, X, Y) when is_number(X), is_number(Y) ->
        Direction = ((math:atan2((Y - (erlang:get({AnyType, '$class'})):'Y'(AnyType)), (X - (erlang:get({AnyType, '$class'})):'X'(AnyType)))) * 180 / math:pi()),
        (erlang:get({This, 'origin_pGDTurret'}) + 'GDTurret':degrees((Direction - erlang:get({This, 'origin_pGDTurret'})))).

angle(This) ->
        erlang:get({This, 'angle_pGDTurret'}).

moving(This) ->
        erlang:get({This, 'moved_pGDTurret'}).

moveClockwise(This) ->
        erlang:put({This, 'clockwise_pGDTurret'}, true).

moveCounterClockwise(This) ->
        erlang:put({This, 'counterClockwise_pGDTurret'}, true).

moveToward(This, AnyType, X, Y, Margin) when is_number(X), is_number(Y), is_number(Margin) ->
        Target = (erlang:get({This, '$class'})):target(This, AnyType, X, Y),
        case (erlang:get({This, 'minimum_pGDTurret'}) < erlang:get({This, 'maximum_pGDTurret'})) of
            true ->
            case (erlang:get({This, 'angle_pGDTurret'}) > (Target + Margin)) of
                true ->
                (erlang:get({This, '$class'})):moveCounterClockwise(This);
                false -> ok
            end,
            case (erlang:get({This, 'angle_pGDTurret'}) < (Target - Margin)) of
                true ->
                (erlang:get({This, '$class'})):moveClockwise(This);
                false -> ok
            end;
            false ->
            case (erlang:get({This, 'minimum_pGDTurret'}) == erlang:get({This, 'maximum_pGDTurret'})) of
            true ->
            case ('GDTurret':degrees(((180.0 + Target) - erlang:get({This, 'angle_pGDTurret'}))) < (180.0 - Margin)) of
                true ->
                (erlang:get({This, '$class'})):moveCounterClockwise(This);
                false -> ok
            end,
            case ('GDTurret':degrees(((180.0 + erlang:get({This, 'angle_pGDTurret'})) - Target)) < (180.0 - Margin)) of
                true ->
                (erlang:get({This, '$class'})):moveClockwise(This);
                false -> ok
            end;
            false -> ok
        end
        end.

aimToward(This, Layer, X, Y) when is_number(X), is_number(Y) ->
        (erlang:get({This, '$class'})):aim(This, Layer, (erlang:get({This, '$class'})):target(This, allbinary_java:handout({Layer, gdObject}), X, Y)).

aim(This, Layer, Value) when is_number(Value) ->
        erlang:put({This, 'angle_pGDTurret'}, (erlang:get({This, '$class'})):limit(This, Value)),
        case erlang:get({This, 'rotate_pGDTurret'}) of
            true ->
            (fun(Target_N68107) -> (erlang:get({Target_N68107, '$class'})):setAngle(Target_N68107, ((allbinary_java:d2i(erlang:get({This, 'angle_pGDTurret'})) + 16#8000) band 16#FFFF - 16#8000), Layer) end)(erlang:get({Layer, gdObject}));
            false -> ok
        end.

step(This, Layer, ElapsedMillis) when is_integer(ElapsedMillis) ->
        Seconds = (float(ElapsedMillis) / 1000.0),
        case (erlang:get({This, 'clockwise_pGDTurret'}) =:= erlang:get({This, 'counterClockwise_pGDTurret'})) of
            true ->
            case (erlang:get({This, 'speed_pGDTurret'}) > 0.0) of
                true ->
                erlang:put({This, 'speed_pGDTurret'}, erlang:max(0, (erlang:get({This, 'speed_pGDTurret'}) - (erlang:get({This, 'deceleration_pGDTurret'}) * Seconds))));
                false ->
                case (erlang:get({This, 'speed_pGDTurret'}) < 0.0) of
                true ->
                erlang:put({This, 'speed_pGDTurret'}, erlang:min(0, (erlang:get({This, 'speed_pGDTurret'}) + (erlang:get({This, 'deceleration_pGDTurret'}) * Seconds))));
                false -> ok
            end
            end;
            false ->
            erlang:put({This, 'speed_pGDTurret'}, (erlang:get({This, 'speed_pGDTurret'}) + ((case erlang:get({This, 'clockwise_pGDTurret'}) of true -> erlang:get({This, 'acceleration_pGDTurret'}); false -> (-erlang:get({This, 'acceleration_pGDTurret'})) end) * Seconds))),
            erlang:put({This, 'speed_pGDTurret'}, erlang:max((-erlang:get({This, 'speedMax_pGDTurret'})), erlang:min(erlang:get({This, 'speedMax_pGDTurret'}), erlang:get({This, 'speed_pGDTurret'}))))
        end,
        (erlang:get({This, '$class'})):aim(This, Layer, (erlang:get({This, 'angle_pGDTurret'}) + (erlang:get({This, 'speed_pGDTurret'}) * Seconds))),
        erlang:put({This, 'moved_pGDTurret'}, (erlang:get({This, 'speed_pGDTurret'}) /= 0.0)),
        erlang:put({This, 'clockwise_pGDTurret'}, false),
        erlang:put({This, 'counterClockwise_pGDTurret'}, false).

