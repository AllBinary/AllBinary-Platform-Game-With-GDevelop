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
% import org.allbinary.game.canvas.GDPhysicsWorld.GDPhysicsWorld_Config
% import org.allbinary.game.canvas.GDPhysicsContacts
% import org.allbinary.game.canvas.GDInstructionState

-module('Entry').
-allbinary_package('org.allbinary.game.canvas.GDPhysicsWorld').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, body, undefined),
    allbinary_java:init_field(This, config, undefined),
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    allbinary_java:init_field(This, angle, 0),
    allbinary_java:init_field(This, seen, 0),
    allbinary_java:init_field(This, dragId, 0),
    allbinary_java:rput({This,dragPointer}, allbinary_java:handout(allbinary_java:static_key('GDInstructionState', 'NO_PHYSICS_POINTER'))),
    allbinary_java:init_field(This, trackingContacts, false),
    allbinary_java:rput({This,contacts}, 'GDPhysicsContacts':new()),
    ok.

'$fields'() -> [body, config, x, y, angle, seen, dragId, dragPointer, trackingContacts, contacts].


new(Body, Config, AnyType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Body, Config, AnyType),
    This.

'$init'(This, Body, Config, AnyType) ->
    init_fields(This),
        allbinary_java:rput({This, body}, Body),
        allbinary_java:rput({This, config}, Config),
        erlang:put({This, x}, (erlang:get({AnyType, '$class'})):'X'(AnyType)),
        erlang:put({This, y}, (erlang:get({AnyType, '$class'})):'Y'(AnyType)),
        erlang:put({This, angle}, (erlang:get({AnyType, '$class'})):'Angle'(AnyType)).

