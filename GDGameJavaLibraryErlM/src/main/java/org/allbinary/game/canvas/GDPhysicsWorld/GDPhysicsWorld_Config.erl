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

-module('GDPhysicsWorld_Config').
-allbinary_package('org.allbinary.game.canvas.GDPhysicsWorld').
-allbinary_java_name('Config').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    erlang:put({This,activationName}, ""),
    allbinary_java:rput({This,body}, 'BodyDef':new()),
    allbinary_java:rput({This,fixture}, 'FixtureDef':new()),
    allbinary_java:rput({This,anchors}, 'HashMap':new()),
    allbinary_java:init_field(This, circle, false),
    allbinary_java:init_field(This, width, 0.0),
    allbinary_java:init_field(This, height, 0.0),
    allbinary_java:init_field(This, offsetX, 0.0),
    allbinary_java:init_field(This, offsetY, 0.0),
    allbinary_java:init_field(This, draggable, false),
    erlang:put({This,button}, "Left"),
    allbinary_java:init_field(This, force, 0.0),
    allbinary_java:init_field(This, frequency, 0.0),
    allbinary_java:init_field(This, damping, 0.0),
    ok.

'$fields'() -> [activationName, body, fixture, anchors, circle, width, height, offsetX, offsetY, draggable, button, force, frequency, damping].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


