% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDPhysicsWorld
% import java.util.ArrayList
% import java.util.HashMap
% import java.util.IdentityHashMap
% import java.util.Iterator
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.util.BasicArrayList
% import org.jbox2d.collision.shapes.CircleShape
% import org.jbox2d.collision.shapes.PolygonShape
% import org.jbox2d.common.Vec2
% import org.jbox2d.dynamics.Body
% import org.jbox2d.dynamics.BodyDef
% import org.jbox2d.dynamics.BodyType
% import org.jbox2d.dynamics.FixtureDef
% import org.jbox2d.dynamics.World
% import org.jbox2d.dynamics.joints.FrictionJointDef
% import org.jbox2d.dynamics.joints.GearJointDef
% import org.jbox2d.dynamics.joints.Joint
% import org.jbox2d.dynamics.joints.PrismaticJoint
% import org.jbox2d.dynamics.joints.RevoluteJoint
% import org.jbox2d.dynamics.joints.WheelJoint
% import org.jbox2d.dynamics.joints.MouseJoint
% import org.jbox2d.dynamics.joints.MouseJointDef
% import org.jbox2d.dynamics.joints.RevoluteJointDef
% import org.allbinary.game.canvas.GDPhysicsWorld
% import org.allbinary.game.canvas.GDInstruction

-module('Drive').
-allbinary_package('org.allbinary.game.canvas.GDPhysicsWorld').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, offset, undefined),
    allbinary_java:init_field(This, angle, 0.0),
    allbinary_java:init_field(This, force, 0.0),
    allbinary_java:init_field(This, torque, 0.0),
    allbinary_java:init_field(This, correction, 0.0),
    ok.

'$fields'() -> [offset, angle, force, torque, correction].


new(Data, Scale) when is_number(Scale) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Data, Scale),
    This.

'$init'(This, Data, Scale) when is_number(Scale) ->
    init_fields(This),
        allbinary_java:rput({This, offset}, 'Vec2':'of'((float((erlang:get({Data, '$class'})):n(Data, 3)) / Scale), (float((erlang:get({Data, '$class'})):n(Data, 4)) / Scale))),
        erlang:put({This, angle}, float((((erlang:get({Data, '$class'})):n(Data, 5)) * math:pi() / 180))),
        erlang:put({This, force}, float(erlang:max(0, (erlang:get({Data, '$class'})):n(Data, 6)))),
        erlang:put({This, torque}, float(erlang:max(0, (erlang:get({Data, '$class'})):n(Data, 7)))),
        erlang:put({This, correction}, case ((fun(Target_N66776) -> (erlang:get({Target_N66776, '$class'})):length(Target_N66776) end)((erlang:get({Data, '$class'})):p(Data, 8)) =:= 0) of true -> 0.3; false -> float(erlang:max(0, erlang:min(1, (erlang:get({Data, '$class'})):n(Data, 8)))) end).

step(This, Joint, Dt) when is_number(Dt) ->
        A = (erlang:get({Joint, '$class'})):getBodyA(Joint),
        B = (erlang:get({Joint, '$class'})):getBodyB(Joint),
        Target = (erlang:get({A, '$class'})):getWorldPoint(A, erlang:get({This, offset})),
        Error = (erlang:get({Target, '$class'})):sub(Target, (erlang:get({B, '$class'})):getPosition(B)),
        Desired = (fun(Target_N67220) -> (erlang:get({Target_N67220, '$class'})):subLocal(Target_N67220, (erlang:get({B, '$class'})):getLinearVelocity(B)) end)((fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):addLocal(Target_N67227, (erlang:get({A, '$class'})):getLinearVelocityFromWorldPoint(A, Target)) end)((erlang:get({Error, '$class'})):mulLocal(Error, (erlang:get({This, correction}) / Dt)))),
        Speed = (erlang:get({Desired, '$class'})):normalize(Desired),
        Arm = 'Vec2':cross((erlang:get({Target, '$class'})):sub(Target, (erlang:get({A, '$class'})):getWorldCenter(A)), Desired),
        Inverse = ((erlang:get({A, m_invMass}) + erlang:get({B, m_invMass})) + ((Arm * Arm) * erlang:get({A, m_invI}))),
        case ((Inverse > 0.0) andalso (Speed > 0.0)) of
            true ->
            erlang:put({local, ?MODULE, 'N66961', impulse}, (erlang:get({Desired, '$class'})):mulLocal(Desired, erlang:min((erlang:get({This, force}) * Dt), (Speed / Inverse)))),
            (erlang:get({B, '$class'})):applyLinearImpulse(B, erlang:get({local, ?MODULE, 'N66961', impulse}), (erlang:get({B, '$class'})):getWorldCenter(B)),
            (erlang:get({A, '$class'})):applyLinearImpulse(A, (fun(Target_N67827) -> (erlang:get({Target_N67827, '$class'})):negate(Target_N67827) end)(erlang:get({local, ?MODULE, 'N66961', impulse})), Target);
            false -> ok
        end,
        AngularInverse = (erlang:get({A, m_invI}) + erlang:get({B, m_invI})),
        case (AngularInverse > 0.0) of
            true ->
            Delta = (((erlang:get({A, '$class'})):getAngle(A) + erlang:get({This, angle})) - (erlang:get({B, '$class'})):getAngle(B)),
            Required = ((((((Delta * erlang:get({This, correction})) / Dt) + (erlang:get({A, '$class'})):getAngularVelocity(A)) - (erlang:get({B, '$class'})):getAngularVelocity(B))) / AngularInverse),
            erlang:put({local, ?MODULE, 'N66961', impulse}, erlang:max(((-erlang:get({This, torque})) * Dt), erlang:min((erlang:get({This, torque}) * Dt), Required))),
            (erlang:get({B, '$class'})):applyAngularImpulse(B, erlang:get({local, ?MODULE, 'N66961', impulse})),
            (erlang:get({A, '$class'})):applyAngularImpulse(A, (-erlang:get({local, ?MODULE, 'N66961', impulse})));
            false -> ok
        end.

