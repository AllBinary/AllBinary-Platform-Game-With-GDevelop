% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.jbox2d.common.Vec2
% import org.jbox2d.dynamics.Body
% import org.jbox2d.dynamics.joints.DistanceJointDef
% import org.jbox2d.dynamics.joints.FrictionJointDef
% import org.jbox2d.dynamics.joints.JointDef
% import org.jbox2d.dynamics.joints.PrismaticJointDef
% import org.jbox2d.dynamics.joints.PulleyJointDef
% import org.jbox2d.dynamics.joints.RevoluteJointDef
% import org.jbox2d.dynamics.joints.RopeJointDef
% import org.jbox2d.dynamics.joints.WeldJointDef
% import org.jbox2d.dynamics.joints.WheelJointDef

-module('GDPhysicsJoints').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    ok.

'$fields'() -> [].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

enabled(Value) when (is_list(Value) orelse Value =:= undefined) ->
        ((string:equal("yes", Value, true) orelse ("1" =:= Value)) orelse (string:lowercase(Value) =:= "true")).

angle(Degrees) when is_number(Degrees) ->
        float(((Degrees) * math:pi() / 180)).

axis(Owner, Degrees) when is_number(Degrees) ->
        Angle = (((Degrees) * math:pi() / 180) - (erlang:get({Owner, '$class'})):getAngle(Owner)),
        'Vec2':'of'(float(math:cos(Angle)), float(math:sin(Angle))).

% throws Exception
position(Action, Index, Scale) when is_integer(Index), is_number(Scale) ->
        'Vec2':'of'((float((erlang:get({Action, '$class'})):n(Action, Index)) / Scale), (float((erlang:get({Action, '$class'})):n(Action, (((Index + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) / Scale)).

% throws Exception
create(Type, A, B, Data, Scale) when (is_list(Type) orelse Type =:= undefined), is_number(Scale) ->
        First = 'GDPhysicsJoints':position(Data, 2, Scale),
        Second = 'GDPhysicsJoints':position(Data, 5, Scale),
        LocalA = (erlang:get({A, '$class'})):getLocalPoint(A, First),
        LocalB = (erlang:get({B, '$class'})):getLocalPoint(B, Second),
        erlang:put({local, ?MODULE, 'N66645', result}, undefined),
        case ("Physics2::AddDistanceJoint" =:= Type) of
            true ->
            Distance = 'DistanceJointDef':new(),
            (erlang:get({Distance, '$class'})):initialize(Distance, A, B, First, Second),
            case ((erlang:get({Data, '$class'})):n(Data, 7) > 0) of
                true ->
                erlang:put({Distance, length}, allbinary_java:d2i((float((erlang:get({Data, '$class'})):n(Data, 7)) / Scale)));
                false -> ok
            end,
            allbinary_java:rput({Distance, frequencyHz}, float(erlang:max(0, (erlang:get({Data, '$class'})):n(Data, 8)))),
            allbinary_java:took({Distance, dampingRatio}, case ((fun(Target_N71054) -> (erlang:get({Target_N71054, '$class'})):length(Target_N71054) end)((erlang:get({Data, '$class'})):p(Data, 9)) =:= 0) of true -> 1; false -> float(erlang:max(0, (erlang:get({Data, '$class'})):n(Data, 9))) end),
            erlang:put({local, ?MODULE, 'N66645', result}, Distance);
            false ->
            case ("Physics2::AddRevoluteJointBetweenTwoBodies" =:= Type) of
            true ->
            Pivot = 'RevoluteJointDef':new(),
            (fun(Target_N70143) -> (erlang:get({Target_N70143, '$class'})):set(Target_N70143, LocalA) end)(erlang:get({Pivot, localAnchorA})),
            (fun(Target_N70182) -> (erlang:get({Target_N70182, '$class'})):set(Target_N70182, LocalB) end)(erlang:get({Pivot, localAnchorB})),
            allbinary_java:took({Pivot, enableLimit}, 'GDPhysicsJoints':enabled((erlang:get({Data, '$class'})):p(Data, 7))),
            allbinary_java:took({Pivot, referenceAngle}, 'GDPhysicsJoints':angle((erlang:get({Data, '$class'})):n(Data, 8))),
            allbinary_java:took({Pivot, lowerAngle}, 'GDPhysicsJoints':angle((erlang:get({Data, '$class'})):n(Data, 9))),
            allbinary_java:took({Pivot, upperAngle}, 'GDPhysicsJoints':angle((erlang:get({Data, '$class'})):n(Data, 10))),
            allbinary_java:took({Pivot, enableMotor}, 'GDPhysicsJoints':enabled((erlang:get({Data, '$class'})):p(Data, 11))),
            allbinary_java:took({Pivot, motorSpeed}, 'GDPhysicsJoints':angle((erlang:get({Data, '$class'})):n(Data, 12))),
            allbinary_java:rput({Pivot, maxMotorTorque}, float(erlang:max(0, (erlang:get({Data, '$class'})):n(Data, 13)))),
            erlang:put({local, ?MODULE, 'N66645', result}, Pivot);
            false ->
            case ("Physics2::AddPrismaticJoint" =:= Type) of
            true ->
            Slider = 'PrismaticJointDef':new(),
            (fun(Target_N69418) -> (erlang:get({Target_N69418, '$class'})):set(Target_N69418, LocalA) end)(erlang:get({Slider, localAnchorA})),
            (fun(Target_N69457) -> (erlang:get({Target_N69457, '$class'})):set(Target_N69457, LocalB) end)(erlang:get({Slider, localAnchorB})),
            (fun(Target_N69496) -> (erlang:get({Target_N69496, '$class'})):set(Target_N69496, 'GDPhysicsJoints':axis(A, (erlang:get({Data, '$class'})):n(Data, 7))) end)(erlang:get({Slider, localAxisA})),
            allbinary_java:took({Slider, referenceAngle}, 'GDPhysicsJoints':angle((erlang:get({Data, '$class'})):n(Data, 8))),
            allbinary_java:took({Slider, enableLimit}, 'GDPhysicsJoints':enabled((erlang:get({Data, '$class'})):p(Data, 9))),
            allbinary_java:rput({Slider, lowerTranslation}, (float((erlang:get({Data, '$class'})):n(Data, 10)) / Scale)),
            allbinary_java:rput({Slider, upperTranslation}, (float((erlang:get({Data, '$class'})):n(Data, 11)) / Scale)),
            allbinary_java:took({Slider, enableMotor}, 'GDPhysicsJoints':enabled((erlang:get({Data, '$class'})):p(Data, 12))),
            allbinary_java:rput({Slider, motorSpeed}, (float((erlang:get({Data, '$class'})):n(Data, 13)) / Scale)),
            allbinary_java:rput({Slider, maxMotorForce}, float(erlang:max(0, (erlang:get({Data, '$class'})):n(Data, 14)))),
            erlang:put({local, ?MODULE, 'N66645', result}, Slider);
            false ->
            case ("Physics2::AddPulleyJoint" =:= Type) of
            true ->
            Pulley = 'PulleyJointDef':new(),
            Ratio = float((erlang:get({Data, '$class'})):n(Data, 13)),
            (erlang:get({Pulley, '$class'})):initialize(Pulley, A, B, 'GDPhysicsJoints':position(Data, 7, Scale), 'GDPhysicsJoints':position(Data, 9, Scale), First, Second, case (Ratio > 0.0) of true -> Ratio; false -> 1 end),
            case ((erlang:get({Data, '$class'})):n(Data, 11) > 0) of
                true ->
                allbinary_java:rput({Pulley, lengthA}, (float((erlang:get({Data, '$class'})):n(Data, 11)) / Scale));
                false -> ok
            end,
            case ((erlang:get({Data, '$class'})):n(Data, 12) > 0) of
                true ->
                allbinary_java:rput({Pulley, lengthB}, (float((erlang:get({Data, '$class'})):n(Data, 12)) / Scale));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66645', result}, Pulley);
            false ->
            case ("Physics2::AddWheelJoint" =:= Type) of
            true ->
            Wheel = 'WheelJointDef':new(),
            (fun(Target_N68262) -> (erlang:get({Target_N68262, '$class'})):set(Target_N68262, LocalA) end)(erlang:get({Wheel, localAnchorA})),
            (fun(Target_N68301) -> (erlang:get({Target_N68301, '$class'})):set(Target_N68301, LocalB) end)(erlang:get({Wheel, localAnchorB})),
            (fun(Target_N68340) -> (erlang:get({Target_N68340, '$class'})):set(Target_N68340, 'GDPhysicsJoints':axis(A, (erlang:get({Data, '$class'})):n(Data, 7))) end)(erlang:get({Wheel, localAxisA})),
            allbinary_java:took({Wheel, frequencyHz}, case ((erlang:get({Data, '$class'})):n(Data, 8) > 0) of true -> float((erlang:get({Data, '$class'})):n(Data, 8)); false -> 1 end),
            allbinary_java:rput({Wheel, dampingRatio}, float(erlang:max(0, (erlang:get({Data, '$class'})):n(Data, 9)))),
            allbinary_java:took({Wheel, enableMotor}, 'GDPhysicsJoints':enabled((erlang:get({Data, '$class'})):p(Data, 10))),
            allbinary_java:took({Wheel, motorSpeed}, 'GDPhysicsJoints':angle((erlang:get({Data, '$class'})):n(Data, 11))),
            allbinary_java:rput({Wheel, maxMotorTorque}, float(erlang:max(0, (erlang:get({Data, '$class'})):n(Data, 12)))),
            erlang:put({local, ?MODULE, 'N66645', result}, Wheel);
            false ->
            case ("Physics2::AddWeldJoint" =:= Type) of
            true ->
            Weld = 'WeldJointDef':new(),
            (fun(Target_N67863) -> (erlang:get({Target_N67863, '$class'})):set(Target_N67863, LocalA) end)(erlang:get({Weld, localAnchorA})),
            (fun(Target_N67902) -> (erlang:get({Target_N67902, '$class'})):set(Target_N67902, LocalB) end)(erlang:get({Weld, localAnchorB})),
            allbinary_java:took({Weld, referenceAngle}, 'GDPhysicsJoints':angle((erlang:get({Data, '$class'})):n(Data, 7))),
            allbinary_java:took({Weld, frequencyHz}, case ((erlang:get({Data, '$class'})):n(Data, 8) > 0) of true -> float((erlang:get({Data, '$class'})):n(Data, 8)); false -> 1 end),
            allbinary_java:rput({Weld, dampingRatio}, float(erlang:max(0, (erlang:get({Data, '$class'})):n(Data, 9)))),
            erlang:put({local, ?MODULE, 'N66645', result}, Weld);
            false ->
            case ("Physics2::AddRopeJoint" =:= Type) of
            true ->
            Rope = 'RopeJointDef':new(),
            (fun(Target_N67566) -> (erlang:get({Target_N67566, '$class'})):set(Target_N67566, LocalA) end)(erlang:get({Rope, localAnchorA})),
            (fun(Target_N67605) -> (erlang:get({Target_N67605, '$class'})):set(Target_N67605, LocalB) end)(erlang:get({Rope, localAnchorB})),
            allbinary_java:took({Rope, maxLength}, case ((erlang:get({Data, '$class'})):n(Data, 7) > 0) of true -> (float((erlang:get({Data, '$class'})):n(Data, 7)) / Scale); false -> (fun(Target_N67699) -> (erlang:get({Target_N67699, '$class'})):length(Target_N67699) end)((erlang:get({Second, '$class'})):sub(Second, First)) end),
            erlang:put({local, ?MODULE, 'N66645', result}, Rope);
            false ->
            case ("Physics2::AddFrictionJoint" =:= Type) of
            true ->
            Friction = 'FrictionJointDef':new(),
            (fun(Target_N67251) -> (erlang:get({Target_N67251, '$class'})):set(Target_N67251, LocalA) end)(erlang:get({Friction, localAnchorA})),
            (fun(Target_N67290) -> (erlang:get({Target_N67290, '$class'})):set(Target_N67290, LocalB) end)(erlang:get({Friction, localAnchorB})),
            allbinary_java:rput({Friction, maxForce}, float(erlang:max(0, (erlang:get({Data, '$class'})):n(Data, 7)))),
            allbinary_java:rput({Friction, maxTorque}, float(erlang:max(0, (erlang:get({Data, '$class'})):n(Data, 8)))),
            erlang:put({local, ?MODULE, 'N66645', result}, Friction);
            false ->
            erlang:error({'IllegalArgumentException', Type})
        end
        end
        end
        end
        end
        end
        end
        end,
        allbinary_java:rput({erlang:get({local, ?MODULE, 'N66645', result}), bodyA}, A),
        allbinary_java:rput({erlang:get({local, ?MODULE, 'N66645', result}), bodyB}, B),
        allbinary_java:took({erlang:get({local, ?MODULE, 'N66645', result}), collideConnected}, 'GDPhysicsJoints':enabled((erlang:get({Data, '$class'})):p(Data, ((erlang:get({Data, '$class'})):parameterCount(Data) - 2)))),
        erlang:get({local, ?MODULE, 'N66645', result}).

