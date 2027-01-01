% Generated Code Do Not Modify
% package org.allbinary.game.canvas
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
% import org.allbinary.game.canvas.GDPhysicsPool
% import org.allbinary.game.canvas.GDPhysicsWorld.Entry
% import org.allbinary.game.canvas.GDPhysicsWorld.GDPhysicsWorld_Config
% import org.allbinary.game.canvas.GDPhysicsWorld.Drive
% import org.allbinary.game.canvas.GDInstruction
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDPhysicsJoints
% import org.allbinary.game.canvas.GDPhysicsJointSettings

-module('GDPhysicsWorld').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'pool_pGDPhysicsWorld'}, 'GDPhysicsPool':new()),
    allbinary_java:rput({This,'world_pGDPhysicsWorld'}, 'World':withPool('Vec2':'of'(0, 9.8), erlang:get({This, 'pool_pGDPhysicsWorld'}))),
    allbinary_java:rput({This,'fixed_pGDPhysicsWorld'}, (fun(Target_N66576) -> (erlang:get({Target_N66576, '$class'})):createBody(Target_N66576, 'BodyDef':new()) end)(erlang:get({This, 'world_pGDPhysicsWorld'}))),
    allbinary_java:rput({This,'bodies_pGDPhysicsWorld'}, 'IdentityHashMap':new()),
    allbinary_java:rput({This,'contactQueries_pGDPhysicsWorld'}, 'ArrayList':new()),
    allbinary_java:rput({This,'joints_pGDPhysicsWorld'}, 'HashMap':new()),
    allbinary_java:rput({This,'cameraTargets_pGDPhysicsWorld'}, 'HashMap':new()),
    allbinary_java:rput({This,'templates_pGDPhysicsWorld'}, 'HashMap':new()),
    allbinary_java:init_field(This, 'sequence_pGDPhysicsWorld', 0),
    erlang:put({This,'scale_pGDPhysicsWorld'}, 100.0),
    erlang:put({This,'rate_pGDPhysicsWorld'}, 1.0),
    allbinary_java:init_field(This, 'frame_pGDPhysicsWorld', 0),
    allbinary_java:rput({This,'drives_pGDPhysicsWorld'}, 'IdentityHashMap':new()),
    erlang:put({This,'inverseStep_pGDPhysicsWorld'}, 60.0),
    ok.

'$fields'() -> ['pool_pGDPhysicsWorld', 'world_pGDPhysicsWorld', 'fixed_pGDPhysicsWorld', 'bodies_pGDPhysicsWorld', 'contactQueries_pGDPhysicsWorld', 'joints_pGDPhysicsWorld', 'cameraTargets_pGDPhysicsWorld', 'templates_pGDPhysicsWorld', 'sequence_pGDPhysicsWorld', 'scale_pGDPhysicsWorld', 'rate_pGDPhysicsWorld', 'frame_pGDPhysicsWorld', 'drives_pGDPhysicsWorld', 'inverseStep_pGDPhysicsWorld'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


followCamera(This, Name, Layer) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N66956) -> (erlang:get({Target_N66956, '$class'})):put(Target_N66956, Name, Layer) end)(erlang:get({This, 'cameraTargets_pGDPhysicsWorld'})).

timeScale(This) ->
        erlang:get({This, 'rate_pGDPhysicsWorld'}).

timeScale(This, Rate) when is_number(Rate) ->
        case (Rate >= 0.0) of
            true ->
            erlang:put({This, 'rate_pGDPhysicsWorld'}, Rate);
            false -> ok
        end.

gravity(This, X, Y) when is_number(X), is_number(Y) ->
        (fun(Target_N67370) -> (erlang:get({Target_N67370, '$class'})):setGravity(Target_N67370, 'Vec2':'of'(X, Y)) end)(erlang:get({This, 'world_pGDPhysicsWorld'})),
        lists:foreach(fun(Entry) ->
            (fun(Target_N67455) -> (erlang:get({Target_N67455, '$class'})):setAwake(Target_N67455, true) end)(erlang:get({Entry, body}))
        end, allbinary_java:for_each_list((fun(Target_N67489) -> (erlang:get({Target_N67489, '$class'})):values(Target_N67489) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})))).

ready(This) ->
        (erlang:get({This, 'frame_pGDPhysicsWorld'}) > 0).

restorePlacement(This, Layer) ->
        try
        case (not (fun(Target_N67676) -> (erlang:get({Target_N67676, '$class'})):containsKey(Target_N67676, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Entry = (fun(Target_N67736) -> (erlang:get({Target_N67736, '$class'})):get(Target_N67736, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})),
        AnyType = allbinary_java:handout({Layer, gdObject}),
        allbinary_java:rput({Entry, x}, (erlang:get({AnyType, '$class'})):'X'(AnyType)),
        allbinary_java:rput({Entry, y}, (erlang:get({AnyType, '$class'})):'Y'(AnyType)),
        allbinary_java:rput({Entry, angle}, (erlang:get({AnyType, '$class'})):'Angle'(AnyType)),
        (fun(Target_N67958) -> (erlang:get({Target_N67958, '$class'})):setTransform(Target_N67958, (erlang:get({This, '$class'})):center(This, AnyType), float(((erlang:get({Entry, angle})) * math:pi() / 180))) end)(erlang:get({Entry, body})),
        (fun(Target_N68054) -> (erlang:get({Target_N68054, '$class'})):setLinearVelocity(Target_N68054, 'Vec2':new()) end)(erlang:get({Entry, body})),
        (fun(Target_N68097) -> (erlang:get({Target_N68097, '$class'})):setAngularVelocity(Target_N68097, 0) end)(erlang:get({Entry, body})),
        (fun(Target_N68132) -> (erlang:get({Target_N68132, '$class'})):setAwake(Target_N68132, true) end)(erlang:get({Entry, body}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

'begin'(This, Scale, GravityX, GravityY) when is_number(Scale), is_number(GravityX), is_number(GravityY) ->
        (fun(Target_N68216) -> (erlang:get({Target_N68216, '$class'})):clear(Target_N68216) end)(erlang:get({This, 'cameraTargets_pGDPhysicsWorld'})),
        case (erlang:get({This, 'frame_pGDPhysicsWorld'}) =:= 0) of
            true ->
            erlang:put({This, 'scale_pGDPhysicsWorld'}, case (Scale > 0.0) of true -> Scale; false -> 100 end),
            (fun(Target_N68328) -> (erlang:get({Target_N68328, '$class'})):setGravity(Target_N68328, 'Vec2':'of'(GravityX, GravityY)) end)(erlang:get({This, 'world_pGDPhysicsWorld'})),
            (fun(Target_N68405) -> (erlang:get({Target_N68405, '$class'})):setAutoClearForces(Target_N68405, false) end)(erlang:get({This, 'world_pGDPhysicsWorld'}));
            false -> ok
        end,
        erlang:put({This, 'frame_pGDPhysicsWorld'}, ((erlang:get({This, 'frame_pGDPhysicsWorld'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)).

% throws Exception
bind(This, Layers, Name, BodyType, Shape, Width, Height, OffsetX, OffsetY, Density, Friction, Restitution, GravityScale, LinearDamping, AngularDamping, FixedRotation, Bullet, CanSleep, Category, Mask, Draggable, Button, Force, Frequency, Damping) when (is_list(Name) orelse Name =:= undefined), (is_list(BodyType) orelse BodyType =:= undefined), (is_list(Shape) orelse Shape =:= undefined), is_number(Width), is_number(Height), is_number(OffsetX), is_number(OffsetY), is_number(Density), is_number(Friction), is_number(Restitution), is_number(GravityScale), is_number(LinearDamping), is_number(AngularDamping), is_boolean(FixedRotation), is_boolean(Bullet), is_boolean(CanSleep), is_integer(Category), is_integer(Mask), is_boolean(Draggable), (is_list(Button) orelse Button =:= undefined), is_number(Force), is_number(Frequency), is_number(Damping) ->
        case (not (fun(Target_N68550) -> (erlang:get({Target_N68550, '$class'})):containsKey(Target_N68550, Name) end)(erlang:get({This, 'templates_pGDPhysicsWorld'}))) of
            true ->
            Config = 'GDPhysicsWorld_Config':new(),
            allbinary_java:rput({erlang:get({Config, body}), type}, case ("Static" =:= BodyType) of true -> allbinary_java:handout(allbinary_java:static_key('BodyType', 'STATIC')); false -> case ("Kinematic" =:= BodyType) of true -> allbinary_java:handout(allbinary_java:static_key('BodyType', 'KINEMATIC')); false -> allbinary_java:handout(allbinary_java:static_key('BodyType', 'DYNAMIC')) end end),
            allbinary_java:rput({erlang:get({Config, body}), bullet}, Bullet),
            allbinary_java:rput({erlang:get({Config, body}), fixedRotation}, FixedRotation),
            allbinary_java:rput({erlang:get({Config, body}), allowSleep}, CanSleep),
            allbinary_java:rput({erlang:get({Config, body}), gravityScale}, GravityScale),
            allbinary_java:rput({erlang:get({Config, body}), linearDamping}, LinearDamping),
            allbinary_java:rput({erlang:get({Config, body}), angularDamping}, AngularDamping),
            allbinary_java:rput({erlang:get({erlang:get({Config, fixture}), filter}), categoryBits}, Category),
            allbinary_java:rput({erlang:get({erlang:get({Config, fixture}), filter}), maskBits}, Mask),
            allbinary_java:rput({erlang:get({Config, fixture}), density}, float(erlang:max(0, Density))),
            allbinary_java:rput({erlang:get({Config, fixture}), friction}, float(erlang:max(0, Friction))),
            allbinary_java:rput({erlang:get({Config, fixture}), restitution}, float(erlang:max(0, Restitution))),
            allbinary_java:rput({Config, circle}, ("Circle" =:= Shape)),
            allbinary_java:rput({Config, width}, Width),
            allbinary_java:rput({Config, height}, Height),
            allbinary_java:rput({Config, offsetX}, OffsetX),
            allbinary_java:rput({Config, offsetY}, OffsetY),
            allbinary_java:rput({Config, draggable}, Draggable),
            allbinary_java:rput({Config, button}, Button),
            allbinary_java:rput({Config, force}, Force),
            allbinary_java:rput({Config, frequency}, Frequency),
            allbinary_java:rput({Config, damping}, Damping),
            (fun(Target_N69701) -> (erlang:get({Target_N69701, '$class'})):put(Target_N69701, Name, Config) end)(erlang:get({This, 'templates_pGDPhysicsWorld'}));
            false -> ok
        end,
        lists:foreach(fun(I) ->
            try
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case (erlang:get({Layer, '$class'})):isDestroyed(Layer) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Entry = (erlang:get({This, '$class'})):attach(This, Layer, Name),
            AnyType = allbinary_java:handout({Layer, gdObject}),
            allbinary_java:rput({Entry, seen}, erlang:get({This, 'frame_pGDPhysicsWorld'})),
            case (((erlang:get({Entry, x}) =/= (erlang:get({AnyType, '$class'})):'X'(AnyType)) orelse (erlang:get({Entry, y}) =/= (erlang:get({AnyType, '$class'})):'Y'(AnyType))) orelse (erlang:get({Entry, angle}) =/= (erlang:get({AnyType, '$class'})):'Angle'(AnyType))) of
                true ->
                (fun(Target_N70136) -> (erlang:get({Target_N70136, '$class'})):setTransform(Target_N70136, (erlang:get({This, '$class'})):center(This, AnyType), float((((erlang:get({AnyType, '$class'})):'Angle'(AnyType)) * math:pi() / 180))) end)(erlang:get({Entry, body})),
                (fun(Target_N70232) -> (erlang:get({Target_N70232, '$class'})):setAwake(Target_N70232, true) end)(erlang:get({Entry, body}));
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1)).

configureActivation(This, AnyType, Behavior) when (is_list(AnyType) orelse AnyType =:= undefined), (is_list(Behavior) orelse Behavior =:= undefined) ->
        allbinary_java:rput({(fun(Target_N70894) -> (erlang:get({Target_N70894, '$class'})):get(Target_N70894, AnyType) end)(erlang:get({This, 'templates_pGDPhysicsWorld'})), activationName}, Behavior).

anchor(This, AnyType, Point, X, Y) when (is_list(AnyType) orelse AnyType =:= undefined), (is_list(Point) orelse Point =:= undefined), is_number(X), is_number(Y) ->
        case (erlang:get({This, 'frame_pGDPhysicsWorld'}) =:= 1) of
            true ->
            (fun(Target_N71042) -> (erlang:get({Target_N71042, '$class'})):put(Target_N71042, Point, 'Vec2':'of'(X, Y)) end)(erlang:get({(fun(Target_N71056) -> (erlang:get({Target_N71056, '$class'})):get(Target_N71056, AnyType) end)(erlang:get({This, 'templates_pGDPhysicsWorld'})), anchors}));
            false -> ok
        end.

hasAnchor(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        ((fun(Target_N71277) -> (erlang:get({Target_N71277, '$class'})):containsKey(Target_N71277, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})) andalso ((((fun(Target_N71318) -> (erlang:get({Target_N71318, '$class'})):containsKey(Target_N71318, Name) end)(erlang:get({erlang:get({(fun(Target_N71339) -> (erlang:get({Target_N71339, '$class'})):get(Target_N71339, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})), config}), anchors})) orelse string:equal("Centre", Name, true)) orelse string:equal("Center", Name, true)))).

anchorValue(This, Layer, Name, Horizontal) when (is_list(Name) orelse Name =:= undefined), is_boolean(Horizontal) ->
        try
        Entry = (fun(Target_N71522) -> (erlang:get({Target_N71522, '$class'})):get(Target_N71522, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})),
        AnyType = allbinary_java:handout({Layer, gdObject}),
        case (not (fun(Target_N71625) -> (erlang:get({Target_N71625, '$class'})):containsKey(Target_N71625, Name) end)(erlang:get({erlang:get({Entry, config}), anchors}))) of
            true ->
            throw({'$return', case Horizontal of true -> (erlang:get({AnyType, '$class'})):'CenterX'(AnyType); false -> (erlang:get({AnyType, '$class'})):'CenterY'(AnyType) end});
            false -> ok
        end,
        Point = (fun(Target_N71743) -> (erlang:get({Target_N71743, '$class'})):get(Target_N71743, Name) end)(erlang:get({erlang:get({Entry, config}), anchors})),
        Local = (erlang:get({This, '$class'})):point(This, ((erlang:get({Point, x}) * erlang:abs(allbinary_java:handout({AnyType, scaleX}))) - (erlang:get({AnyType, width}) * 0.5)), ((erlang:get({Point, y}) * erlang:abs(allbinary_java:handout({AnyType, scaleY}))) - (erlang:get({AnyType, height}) * 0.5))),
        WorldPoint = (fun(Target_N72040) -> (erlang:get({Target_N72040, '$class'})):getWorldPoint(Target_N72040, Local) end)(erlang:get({Entry, body})),
        (erlang:get({This, 'scale_pGDPhysicsWorld'}) * (case Horizontal of true -> erlang:get({WorldPoint, x}); false -> erlang:get({WorldPoint, y}) end))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

point(This, X, Y) when is_number(X), is_number(Y) ->
        'Vec2':'of'(((X / erlang:get({This, 'scale_pGDPhysicsWorld'}))), ((Y / erlang:get({This, 'scale_pGDPhysicsWorld'})))).

center(This, AnyType) ->
        (erlang:get({This, '$class'})):point(This, ((erlang:get({AnyType, '$class'})):'X'(AnyType) + (erlang:get({AnyType, width}) * 0.5)), ((erlang:get({AnyType, '$class'})):'Y'(AnyType) + (erlang:get({AnyType, height}) * 0.5))).

attach(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        case (fun(Target_N72587) -> (erlang:get({Target_N72587, '$class'})):containsKey(Target_N72587, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})) of
            true ->
            throw({'$return', (fun(Target_N72625) -> (erlang:get({Target_N72625, '$class'})):get(Target_N72625, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'}))});
            false -> ok
        end,
        Config = (fun(Target_N72677) -> (erlang:get({Target_N72677, '$class'})):get(Target_N72677, Name) end)(erlang:get({This, 'templates_pGDPhysicsWorld'})),
        case (Config =:= undefined) of
            true ->
            erlang:error({'IllegalStateException', allbinary_java:string_concat(["Missing Physics2 definition ", Name])});
            false -> ok
        end,
        AnyType = allbinary_java:handout({Layer, gdObject}),
        (fun(Target_N72840) -> (erlang:get({Target_N72840, '$class'})):set(Target_N72840, (erlang:get({This, '$class'})):center(This, AnyType)) end)(erlang:get({erlang:get({Config, body}), position})),
        allbinary_java:rput({erlang:get({Config, body}), angle}, float((((erlang:get({AnyType, '$class'})):'Angle'(AnyType)) * math:pi() / 180))),
        Body = (fun(Target_N72992) -> (erlang:get({Target_N72992, '$class'})):createBody(Target_N72992, erlang:get({Config, body})) end)(erlang:get({This, 'world_pGDPhysicsWorld'})),
        case erlang:get({Config, circle}) of
            true ->
            Circle = 'CircleShape':new(),
            (fun(Target_N73604) -> (erlang:get({Target_N73604, '$class'})):set(Target_N73604, (erlang:get({This, '$class'})):point(This, erlang:get({Config, offsetX}), erlang:get({Config, offsetY}))) end)(erlang:get({Circle, m_p})),
            Radius = case (erlang:get({Config, width}) > 0) of true -> erlang:get({Config, width}); false -> (((erlang:get({AnyType, width}) + erlang:get({AnyType, height}))) * 0.25) end,
            allbinary_java:rput({Circle, m_radius}, float(((erlang:max(0.1, Radius) / erlang:get({This, 'scale_pGDPhysicsWorld'}))))),
            allbinary_java:rput({erlang:get({Config, fixture}), shape}, Circle);
            false ->
            Rectangle = 'PolygonShape':new(),
            W = case (erlang:get({Config, width}) > 0) of true -> erlang:get({Config, width}); false -> erlang:get({AnyType, width}) end,
            H = case (erlang:get({Config, height}) > 0) of true -> erlang:get({Config, height}); false -> erlang:get({AnyType, height}) end,
            (erlang:get({Rectangle, '$class'})):setAsOrientedBox(Rectangle, float((((erlang:max(0.1, W) * 0.5) / erlang:get({This, 'scale_pGDPhysicsWorld'})))), float((((erlang:max(0.1, H) * 0.5) / erlang:get({This, 'scale_pGDPhysicsWorld'})))), (erlang:get({This, '$class'})):point(This, erlang:get({Config, offsetX}), erlang:get({Config, offsetY})), 0),
            allbinary_java:rput({erlang:get({Config, fixture}), shape}, Rectangle)
        end,
        (erlang:get({Body, '$class'})):createFixture(Body, allbinary_java:handout({Config, fixture})),
        Entry = 'Entry':new(Body, Config, AnyType),
        allbinary_java:rput({Entry, seen}, erlang:get({This, 'frame_pGDPhysicsWorld'})),
        (fun(Target_N74082) -> (erlang:get({Target_N74082, '$class'})):put(Target_N74082, Layer, Entry) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})),
        Entry
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
connect(This, Type, First, Second, Data) when (is_list(Type) orelse Type =:= undefined) ->
        try
        case (First =:= Second) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        A = (erlang:get({This, '$class'})):body(This, First),
        B = (erlang:get({This, '$class'})):body(This, Second),
        case (Type =:= "Physics2::AddMotorJoint") of
            true ->
            Link = 'FrictionJointDef':new(),
            allbinary_java:rput({Link, bodyA}, A),
            allbinary_java:rput({Link, bodyB}, B),
            allbinary_java:took({Link, collideConnected}, 'GDPhysicsJoints':enabled((erlang:get({Data, '$class'})):p(Data, 9))),
            Drive = 'Drive':new(Data, erlang:get({This, 'scale_pGDPhysicsWorld'})),
            Handle = (fun(Target_N74746) -> (erlang:get({Target_N74746, '$class'})):createJoint(Target_N74746, Link) end)(erlang:get({This, 'world_pGDPhysicsWorld'})),
            (fun(Target_N74795) -> (erlang:get({Target_N74795, '$class'})):put(Target_N74795, Handle, Drive) end)(erlang:get({This, 'drives_pGDPhysicsWorld'})),
            throw({'$return', (erlang:get({This, '$class'})):add(This, Handle)});
            false -> ok
        end,
        (erlang:get({This, '$class'})):add(This, (fun(Target_N74878) -> (erlang:get({Target_N74878, '$class'})):createJoint(Target_N74878, 'GDPhysicsJoints':create(Type, A, B, Data, erlang:get({This, 'scale_pGDPhysicsWorld'}))) end)(erlang:get({This, 'world_pGDPhysicsWorld'})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
gear(This, Data) ->
        try
        First = (fun(Target_N75112) -> (erlang:get({Target_N75112, '$class'})):get(Target_N75112, trunc((erlang:get({Data, '$class'})):n(Data, 2))) end)(erlang:get({This, 'joints_pGDPhysicsWorld'})),
        Second = (fun(Target_N75199) -> (erlang:get({Target_N75199, '$class'})):get(Target_N75199, trunc((erlang:get({Data, '$class'})):n(Data, 3))) end)(erlang:get({This, 'joints_pGDPhysicsWorld'})),
        case (((First =:= Second) orelse (not (allbinary_java:instance_of(First, 'RevoluteJoint') orelse allbinary_java:instance_of(First, 'PrismaticJoint')))) orelse (not (allbinary_java:instance_of(Second, 'RevoluteJoint') orelse allbinary_java:instance_of(Second, 'PrismaticJoint')))) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        Gear = 'GearJointDef':new(),
        allbinary_java:rput({Gear, joint1}, First),
        allbinary_java:rput({Gear, joint2}, Second),
        allbinary_java:took({Gear, bodyA}, (erlang:get({First, '$class'})):getBodyB(First)),
        allbinary_java:took({Gear, bodyB}, (erlang:get({Second, '$class'})):getBodyB(Second)),
        allbinary_java:took({Gear, ratio}, case ((fun(Target_N75650) -> (erlang:get({Target_N75650, '$class'})):length(Target_N75650) end)((erlang:get({Data, '$class'})):p(Data, 4)) =:= 0) of true -> 1; false -> float((erlang:get({Data, '$class'})):n(Data, 4)) end),
        allbinary_java:took({Gear, collideConnected}, 'GDPhysicsJoints':enabled((erlang:get({Data, '$class'})):p(Data, 5))),
        (erlang:get({This, '$class'})):add(This, (fun(Target_N75806) -> (erlang:get({Target_N75806, '$class'})):createJoint(Target_N75806, Gear) end)(erlang:get({This, 'world_pGDPhysicsWorld'})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

sleeping(This, Layer) ->
        ((fun(Target_N75933) -> (erlang:get({Target_N75933, '$class'})):containsKey(Target_N75933, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})) andalso (not (fun(Target_N75967) -> (erlang:get({Target_N75967, '$class'})):isAwake(Target_N75967) end)((erlang:get({This, '$class'})):body(This, Layer)))).

firstJointBody(This, Layer, Id) when is_integer(Id) ->
        (((fun(Target_N76057) -> (erlang:get({Target_N76057, '$class'})):containsKey(Target_N76057, Id) end)(erlang:get({This, 'joints_pGDPhysicsWorld'})) andalso (fun(Target_N76087) -> (erlang:get({Target_N76087, '$class'})):containsKey(Target_N76087, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'}))) andalso ((fun(Target_N76122) -> (erlang:get({Target_N76122, '$class'})):getBodyA(Target_N76122) end)((fun(Target_N76129) -> (erlang:get({Target_N76129, '$class'})):get(Target_N76129, Id) end)(erlang:get({This, 'joints_pGDPhysicsWorld'}))) =:= (erlang:get({This, '$class'})):body(This, Layer))).

% throws Exception
changeGravityY(This, Data) ->
        (erlang:get({This, '$class'})):gravity(This, erlang:get({(fun(Target_N76273) -> (erlang:get({Target_N76273, '$class'})):getGravity(Target_N76273) end)(erlang:get({This, 'world_pGDPhysicsWorld'})), x}), (erlang:get({Data, '$class'})):speedValue(Data, erlang:get({(fun(Target_N76317) -> (erlang:get({Target_N76317, '$class'})):getGravity(Target_N76317) end)(erlang:get({This, 'world_pGDPhysicsWorld'})), y}), 2)).

jointValue(This, Property, Id) when (is_list(Property) orelse Property =:= undefined), is_integer(Id) ->
        try
        Joint = (fun(Target_N76420) -> (erlang:get({Target_N76420, '$class'})):get(Target_N76420, Id) end)(erlang:get({This, 'joints_pGDPhysicsWorld'})),
        case (fun(Target_N76469) -> (erlang:get({Target_N76469, '$class'})):containsKey(Target_N76469, Joint) end)(erlang:get({This, 'drives_pGDPhysicsWorld'})) of
            true ->
            Drive = (fun(Target_N76522) -> (erlang:get({Target_N76522, '$class'})):get(Target_N76522, Joint) end)(erlang:get({This, 'drives_pGDPhysicsWorld'})),
            case ("MotorJointOffsetX" =:= Property) of
                true ->
                throw({'$return', (erlang:get({erlang:get({Drive, offset}), x}) * erlang:get({This, 'scale_pGDPhysicsWorld'}))});
                false -> ok
            end,
            case ("MotorJointOffsetY" =:= Property) of
                true ->
                throw({'$return', (erlang:get({erlang:get({Drive, offset}), y}) * erlang:get({This, 'scale_pGDPhysicsWorld'}))});
                false -> ok
            end,
            case ("MotorJointAngularOffset" =:= Property) of
                true ->
                throw({'$return', ((erlang:get({Drive, angle})) * 180 / math:pi())});
                false -> ok
            end,
            case ("MotorJointMaxForce" =:= Property) of
                true ->
                throw({'$return', erlang:get({Drive, force})});
                false -> ok
            end,
            case ("MotorJointMaxTorque" =:= Property) of
                true ->
                throw({'$return', erlang:get({Drive, torque})});
                false -> ok
            end,
            case ("MotorJointCorrectionFactor" =:= Property) of
                true ->
                throw({'$return', allbinary_java:handout({Drive, correction})});
                false -> ok
            end,
            throw({'$return', 0.0});
            false -> ok
        end,
        'GDPhysicsJointSettings':read(erlang:get({This, 'joints_pGDPhysicsWorld'}), Joint, Property, erlang:get({This, 'scale_pGDPhysicsWorld'}), erlang:get({This, 'inverseStep_pGDPhysicsWorld'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
adjustJoint(This, Type, Data) when (is_list(Type) orelse Type =:= undefined) ->
        try
        Id = trunc((erlang:get({Data, '$class'})):n(Data, 2)),
        case (not (fun(Target_N77176) -> (erlang:get({Target_N77176, '$class'})):containsKey(Target_N77176, Id) end)(erlang:get({This, 'joints_pGDPhysicsWorld'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Joint = (fun(Target_N77236) -> (erlang:get({Target_N77236, '$class'})):get(Target_N77236, Id) end)(erlang:get({This, 'joints_pGDPhysicsWorld'})),
        Property = string:slice(Type, string:length("Physics2::")),
        (fun(Target_N77350) -> (erlang:get({Target_N77350, '$class'})):setAwake(Target_N77350, true) end)((erlang:get({Joint, '$class'})):getBodyA(Joint)),
        (fun(Target_N77385) -> (erlang:get({Target_N77385, '$class'})):setAwake(Target_N77385, true) end)((erlang:get({Joint, '$class'})):getBodyB(Joint)),
        case lists:prefix("Enable", Property) of
            true ->
            Enabled = 'GDPhysicsJoints':enabled((erlang:get({Data, '$class'})):p(Data, 3)),
            case allbinary_java:instance_of(Joint, 'RevoluteJoint') of
                true ->
                case (Property =:= "EnableRevoluteJointLimits") of
                    true ->
                    (erlang:get({(Joint), '$class'})):enableLimit((Joint), Enabled);
                    false ->
                    case (Property =:= "EnableRevoluteJointMotor") of
                    true ->
                    (erlang:get({(Joint), '$class'})):enableMotor((Joint), Enabled);
                    false -> ok
                end
                end;
                false ->
                case allbinary_java:instance_of(Joint, 'PrismaticJoint') of
                true ->
                case (Property =:= "EnablePrismaticJointLimits") of
                    true ->
                    (erlang:get({(Joint), '$class'})):enableLimit((Joint), Enabled);
                    false ->
                    case (Property =:= "EnablePrismaticJointMotor") of
                    true ->
                    (erlang:get({(Joint), '$class'})):enableMotor((Joint), Enabled);
                    false -> ok
                end
                end;
                false ->
                case (allbinary_java:instance_of(Joint, 'WheelJoint') andalso (Property =:= "EnableWheelJointMotor")) of
                true ->
                (erlang:get({(Joint), '$class'})):enableMotor((Joint), Enabled);
                false -> ok
            end
            end
            end;
            false ->
            case ((Property =:= "RevoluteJointLimits") andalso allbinary_java:instance_of(Joint, 'RevoluteJoint')) of
            true ->
            erlang:put({local, ?MODULE, 'N77100', lower}, float((((erlang:get({Data, '$class'})):n(Data, 3)) * math:pi() / 180))),
            erlang:put({local, ?MODULE, 'N77100', upper}, float((((erlang:get({Data, '$class'})):n(Data, 4)) * math:pi() / 180))),
            case (erlang:get({local, ?MODULE, 'N77100', lower}) =< erlang:get({local, ?MODULE, 'N77100', upper})) of
                true ->
                (erlang:get({(Joint), '$class'})):setLimits((Joint), erlang:get({local, ?MODULE, 'N77100', lower}), erlang:get({local, ?MODULE, 'N77100', upper}));
                false -> ok
            end;
            false ->
            case ((Property =:= "PrismaticJointLimits") andalso allbinary_java:instance_of(Joint, 'PrismaticJoint')) of
            true ->
            erlang:put({local, ?MODULE, 'N77100', lower}, (float((erlang:get({Data, '$class'})):n(Data, 3)) / erlang:get({This, 'scale_pGDPhysicsWorld'}))),
            erlang:put({local, ?MODULE, 'N77100', upper}, (float((erlang:get({Data, '$class'})):n(Data, 4)) / erlang:get({This, 'scale_pGDPhysicsWorld'}))),
            case (erlang:get({local, ?MODULE, 'N77100', lower}) =< erlang:get({local, ?MODULE, 'N77100', upper})) of
                true ->
                (erlang:get({(Joint), '$class'})):setLimits((Joint), erlang:get({local, ?MODULE, 'N77100', lower}), erlang:get({local, ?MODULE, 'N77100', upper}));
                false -> ok
            end;
            false ->
            case (fun(Target_N77548) -> (erlang:get({Target_N77548, '$class'})):containsKey(Target_N77548, Joint) end)(erlang:get({This, 'drives_pGDPhysicsWorld'})) of
            true ->
            Drive = (fun(Target_N77711) -> (erlang:get({Target_N77711, '$class'})):get(Target_N77711, Joint) end)(erlang:get({This, 'drives_pGDPhysicsWorld'})),
            case (Property =:= "MotorJointOffset") of
                true ->
                (fun(Target_N78272) -> (erlang:get({Target_N78272, '$class'})):setXY(Target_N78272, (float((erlang:get({Data, '$class'})):n(Data, 3)) / erlang:get({This, 'scale_pGDPhysicsWorld'})), (float((erlang:get({Data, '$class'})):n(Data, 4)) / erlang:get({This, 'scale_pGDPhysicsWorld'}))) end)(erlang:get({Drive, offset}));
                false ->
                Value = float((erlang:get({Data, '$class'})):speedValue(Data, (erlang:get({This, '$class'})):jointValue(This, Property, Id), 3)),
                case ((Property =:= "MotorJointMaxForce") andalso (Value >= 0.0)) of
                    true ->
                    allbinary_java:rput({Drive, force}, Value);
                    false ->
                    case ((Property =:= "MotorJointMaxTorque") andalso (Value >= 0.0)) of
                    true ->
                    allbinary_java:rput({Drive, torque}, Value);
                    false ->
                    case (((Property =:= "MotorJointCorrectionFactor") andalso (Value >= 0.0)) andalso (Value =< 1.0)) of
                    true ->
                    allbinary_java:rput({Drive, correction}, Value);
                    false ->
                    case (Property =:= "MotorJointAngularOffset") of
                    true ->
                    allbinary_java:rput({Drive, angle}, float(((Value) * math:pi() / 180)));
                    false -> ok
                end
                end
                end
                end
            end;
            false ->
            'GDPhysicsJointSettings':update(Joint, Property, (erlang:get({Data, '$class'})):speedValue(Data, (erlang:get({This, '$class'})):jointValue(This, Property, Id), 3), erlang:get({This, 'scale_pGDPhysicsWorld'}))
        end
        end
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

add(This, Joint) ->
        Id = begin erlang:put({This, 'sequence_pGDPhysicsWorld'}, ((erlang:get({This, 'sequence_pGDPhysicsWorld'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:get({This, 'sequence_pGDPhysicsWorld'}) end,
        (fun(Target_N79605) -> (erlang:get({Target_N79605, '$class'})):put(Target_N79605, Id, Joint) end)(erlang:get({This, 'joints_pGDPhysicsWorld'})),
        (fun(Target_N79647) -> (erlang:get({Target_N79647, '$class'})):setAwake(Target_N79647, true) end)((erlang:get({Joint, '$class'})):getBodyB(Joint)),
        Id.

mouse(This, Layer, X, Y, Force, Frequency, Damping) when is_number(X), is_number(Y), is_number(Force), is_number(Frequency), is_number(Damping) ->
        Joint = 'MouseJointDef':new(),
        allbinary_java:rput({Joint, bodyA}, erlang:get({This, 'fixed_pGDPhysicsWorld'})),
        allbinary_java:rput({Joint, bodyB}, erlang:get({(erlang:get({This, '$class'})):attach(This, Layer, erlang:get({erlang:get({Layer, gdObject}), name})), body})),
        (fun(Target_N79908) -> (erlang:get({Target_N79908, '$class'})):set(Target_N79908, (erlang:get({This, '$class'})):point(This, X, Y)) end)(erlang:get({Joint, target})),
        allbinary_java:rput({Joint, maxForce}, float(erlang:max(0, Force))),
        allbinary_java:took({Joint, frequencyHz}, case (Frequency > 0.0) of true -> Frequency; false -> 1 end),
        allbinary_java:rput({Joint, dampingRatio}, float(erlang:max(0, Damping))),
        (erlang:get({This, '$class'})):add(This, (fun(Target_N80175) -> (erlang:get({Target_N80175, '$class'})):createJoint(Target_N80175, Joint) end)(erlang:get({This, 'world_pGDPhysicsWorld'}))).

target(This, Id, X, Y) when is_integer(Id), is_number(X), is_number(Y) ->
        case allbinary_java:instance_of((fun(Target_N80360) -> (erlang:get({Target_N80360, '$class'})):get(Target_N80360, Id) end)(erlang:get({This, 'joints_pGDPhysicsWorld'})), 'MouseJoint') of
            true ->
            (fun(Target_N80407) -> (erlang:get({Target_N80407, '$class'})):setTarget(Target_N80407, (erlang:get({This, '$class'})):point(This, X, Y)) end)(((fun(Target_N80420) -> (erlang:get({Target_N80420, '$class'})):get(Target_N80420, Id) end)(erlang:get({This, 'joints_pGDPhysicsWorld'}))));
            false -> ok
        end.

remove(This, Id) when is_integer(Id) ->
        case (fun(Target_N80582) -> (erlang:get({Target_N80582, '$class'})):containsKey(Target_N80582, Id) end)(erlang:get({This, 'joints_pGDPhysicsWorld'})) of
            true ->
            Joint = (fun(Target_N80635) -> (erlang:get({Target_N80635, '$class'})):remove(Target_N80635, Id) end)(erlang:get({This, 'joints_pGDPhysicsWorld'})),
            (fun(Target_N80684) -> (erlang:get({Target_N80684, '$class'})):remove(Target_N80684, Joint) end)(erlang:get({This, 'drives_pGDPhysicsWorld'})),
            (fun(Target_N80718) -> (erlang:get({Target_N80718, '$class'})):destroyJoint(Target_N80718, Joint) end)(erlang:get({This, 'world_pGDPhysicsWorld'}));
            false -> ok
        end.

pivot(This, Layer, X, Y, Limit, Reference, Lower, Upper, Motor, Speed, Torque) when is_number(X), is_number(Y), is_boolean(Limit), is_number(Reference), is_number(Lower), is_number(Upper), is_boolean(Motor), is_number(Speed), is_number(Torque) ->
        Joint = 'RevoluteJointDef':new(),
        (erlang:get({Joint, '$class'})):initialize(Joint, erlang:get({This, 'fixed_pGDPhysicsWorld'}), erlang:get({(erlang:get({This, '$class'})):attach(This, Layer, erlang:get({erlang:get({Layer, gdObject}), name})), body}), (erlang:get({This, '$class'})):point(This, X, Y)),
        allbinary_java:rput({Joint, referenceAngle}, float(((Reference) * math:pi() / 180))),
        allbinary_java:rput({Joint, enableLimit}, Limit),
        allbinary_java:rput({Joint, lowerAngle}, float(((Lower) * math:pi() / 180))),
        allbinary_java:rput({Joint, upperAngle}, float(((Upper) * math:pi() / 180))),
        allbinary_java:rput({Joint, enableMotor}, Motor),
        allbinary_java:rput({Joint, motorSpeed}, float(((Speed) * math:pi() / 180))),
        allbinary_java:rput({Joint, maxMotorTorque}, Torque),
        (erlang:get({This, '$class'})):add(This, (fun(Target_N81319) -> (erlang:get({Target_N81319, '$class'})):createJoint(Target_N81319, Joint) end)(erlang:get({This, 'world_pGDPhysicsWorld'}))).

reactionForce(This, Id) when is_integer(Id) ->
        try
        case (not (fun(Target_N81585) -> (erlang:get({Target_N81585, '$class'})):containsKey(Target_N81585, Id) end)(erlang:get({This, 'joints_pGDPhysicsWorld'}))) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        Force = 'Vec2':new(),
        (fun(Target_N81681) -> (erlang:get({Target_N81681, '$class'})):getReactionForce(Target_N81681, 60, Force) end)((fun(Target_N81688) -> (erlang:get({Target_N81688, '$class'})):get(Target_N81688, Id) end)(erlang:get({This, 'joints_pGDPhysicsWorld'}))),
        float((erlang:get({Force, '$class'})):length(Force))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

body(This, Layer) ->
        erlang:get({(erlang:get({This, '$class'})):attach(This, Layer, erlang:get({erlang:get({Layer, gdObject}), name})), body}).

stationary(This, Layer) ->
        ((fun(Target_N81919) -> (erlang:get({Target_N81919, '$class'})):getType(Target_N81919) end)((erlang:get({This, '$class'})):body(This, Layer)) =:= erlang:get(allbinary_java:static_key('BodyType', 'STATIC'))).

stationaryMode(This, Layer) ->
        (fun(Target_N82016) -> (erlang:get({Target_N82016, '$class'})):setType(Target_N82016, allbinary_java:handout(allbinary_java:static_key('BodyType', 'STATIC'))) end)((erlang:get({This, '$class'})):body(This, Layer)).

fixedRotation(This, Layer, Fixed) when is_boolean(Fixed) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        case ((erlang:get({Body, '$class'})):isFixedRotation(Body) =/= Fixed) of
            true ->
            case Fixed of
                true ->
                (erlang:get({Body, '$class'})):setAngularVelocity(Body, 0);
                false -> ok
            end,
            (erlang:get({Body, '$class'})):setFixedRotation(Body, Fixed),
            (erlang:get({Body, '$class'})):setAwake(Body, true);
            false -> ok
        end.

resizeCircle(This, Layer, Diameter) when is_integer(Diameter) ->
        try
        Entry = (fun(Target_N82394) -> (erlang:get({Target_N82394, '$class'})):get(Target_N82394, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})),
        case ((Entry =:= undefined) orelse (not erlang:get({erlang:get({Entry, config}), circle}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Circle = 'CircleShape':new(),
        (fun(Target_N82553) -> (erlang:get({Target_N82553, '$class'})):set(Target_N82553, (erlang:get({This, '$class'})):point(This, erlang:get({erlang:get({Entry, config}), offsetX}), erlang:get({erlang:get({Entry, config}), offsetY}))) end)(erlang:get({Circle, m_p})),
        allbinary_java:rput({Circle, m_radius}, float(((erlang:max(0.1, (float(Diameter) * 0.5)) / erlang:get({This, 'scale_pGDPhysicsWorld'}))))),
        allbinary_java:rput({erlang:get({erlang:get({Entry, config}), fixture}), shape}, Circle),
        (fun(Target_N82788) -> (erlang:get({Target_N82788, '$class'})):destroyFixture(Target_N82788, (fun(Target_N82813) -> (erlang:get({Target_N82813, '$class'})):getFixtureList(Target_N82813) end)(erlang:get({Entry, body}))) end)(erlang:get({Entry, body})),
        (fun(Target_N82843) -> (erlang:get({Target_N82843, '$class'})):createFixture(Target_N82843, allbinary_java:handout({erlang:get({Entry, config}), fixture})) end)(erlang:get({Entry, body})),
        (fun(Target_N82898) -> (erlang:get({Target_N82898, '$class'})):setTransform(Target_N82898, (erlang:get({This, '$class'})):center(This, allbinary_java:handout({Layer, gdObject})), (fun(Target_N82953) -> (erlang:get({Target_N82953, '$class'})):getAngle(Target_N82953) end)(erlang:get({Entry, body}))) end)(erlang:get({Entry, body}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

velocity(This, Layer, VelocityX) when is_boolean(VelocityX) ->
        V = (fun(Target_N83063) -> (erlang:get({Target_N83063, '$class'})):getLinearVelocity(Target_N83063) end)((erlang:get({This, '$class'})):body(This, Layer)),
        ((case VelocityX of true -> erlang:get({V, x}); false -> erlang:get({V, y}) end) * erlang:get({This, 'scale_pGDPhysicsWorld'})).

velocity(This, Layer, X, Y) when is_number(X), is_number(Y) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        (erlang:get({Body, '$class'})):setLinearVelocity(Body, (erlang:get({This, '$class'})):point(This, X, Y)),
        (erlang:get({Body, '$class'})):setAwake(Body, true).

damping(This, Layer) ->
        (fun(Target_N83467) -> (erlang:get({Target_N83467, '$class'})):getLinearDamping(Target_N83467) end)((erlang:get({This, '$class'})):body(This, Layer)).

damping(This, Layer, Value) when is_number(Value) ->
        (fun(Target_N83547) -> (erlang:get({Target_N83547, '$class'})):setLinearDamping(Target_N83547, float(erlang:max(0, Value))) end)((erlang:get({This, '$class'})):body(This, Layer)).

torque(This, Layer, Value) when is_number(Value) ->
        (fun(Target_N83688) -> (erlang:get({Target_N83688, '$class'})):applyTorque(Target_N83688, Value) end)((erlang:get({This, '$class'})):body(This, Layer)).

dragging(This, Layer) ->
        ((fun(Target_N83810) -> (erlang:get({Target_N83810, '$class'})):containsKey(Target_N83810, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})) andalso (erlang:get({(fun(Target_N83851) -> (erlang:get({Target_N83851, '$class'})):get(Target_N83851, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})), dragId}) > 0)).

release(This, Layer) ->
        case (erlang:get({This, '$class'})):dragging(This, Layer) of
            true ->
            Entry = (fun(Target_N83983) -> (erlang:get({Target_N83983, '$class'})):get(Target_N83983, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})),
            (erlang:get({This, '$class'})):remove(This, allbinary_java:handout({Entry, dragId})),
            erlang:put({Entry, dragId}, 0);
            false -> ok
        end.

dragButton(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        case (fun(Target_N84143) -> (erlang:get({Target_N84143, '$class'})):containsKey(Target_N84143, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})) of
            true ->
            allbinary_java:rput({erlang:get({(fun(Target_N84199) -> (erlang:get({Target_N84199, '$class'})):get(Target_N84199, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})), config}), button}, Name);
            false -> ok
        end.

dragSetting(This, Layer, Property, Value) when (is_list(Property) orelse Property =:= undefined), is_number(Value) ->
        try
        case (not (fun(Target_N84320) -> (erlang:get({Target_N84320, '$class'})):containsKey(Target_N84320, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Config = erlang:get({(fun(Target_N84387) -> (erlang:get({Target_N84387, '$class'})):get(Target_N84387, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})), config}),
        case ("SetMaxForce" =:= Property) of
            true ->
            allbinary_java:rput({Config, force}, Value);
            false -> ok
        end,
        case ("SetFrequency" =:= Property) of
            true ->
            allbinary_java:rput({Config, frequency}, Value);
            false -> ok
        end,
        case ("SetDamping" =:= Property) of
            true ->
            allbinary_java:rput({Config, damping}, Value);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

mass(This, Layer) ->
        try
        case ((not (fun(Target_N84736) -> (erlang:get({Target_N84736, '$class'})):containsKey(Target_N84736, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'}))) andalso (not (fun(Target_N84771) -> (erlang:get({Target_N84771, '$class'})):containsKey(Target_N84771, erlang:get({erlang:get({Layer, gdObject}), name})) end)(erlang:get({This, 'templates_pGDPhysicsWorld'})))) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        (erlang:get({Body, '$class'})):setAwake(Body, true),
        (erlang:get({Body, '$class'})):getMass(Body)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

massCenter(This, Layer, Horizontal) when is_boolean(Horizontal) ->
        try
        case ((not (fun(Target_N84995) -> (erlang:get({Target_N84995, '$class'})):containsKey(Target_N84995, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'}))) andalso (not (fun(Target_N85030) -> (erlang:get({Target_N85030, '$class'})):containsKey(Target_N85030, erlang:get({erlang:get({Layer, gdObject}), name})) end)(erlang:get({This, 'templates_pGDPhysicsWorld'})))) of
            true ->
            throw({'$return', case Horizontal of true -> (fun(Target_N85121) -> (erlang:get({Target_N85121, '$class'})):'CenterX'(Target_N85121) end)(erlang:get({Layer, gdObject})); false -> (fun(Target_N85097) -> (erlang:get({Target_N85097, '$class'})):'CenterY'(Target_N85097) end)(erlang:get({Layer, gdObject})) end});
            false -> ok
        end,
        Center = (fun(Target_N85168) -> (erlang:get({Target_N85168, '$class'})):getWorldCenter(Target_N85168) end)((erlang:get({This, '$class'})):body(This, Layer)),
        ((case Horizontal of true -> erlang:get({Center, x}); false -> erlang:get({Center, y}) end) * erlang:get({This, 'scale_pGDPhysicsWorld'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

impulseToward(This, Layer, Magnitude, X, Y, Px, Py) when is_number(Magnitude), is_number(X), is_number(Y), is_number(Px), is_number(Py) ->
        Position = (fun(Target_N85366) -> (erlang:get({Target_N85366, '$class'})):getPosition(Target_N85366) end)((erlang:get({This, '$class'})):body(This, Layer)),
        Angle = math:atan2(((Y / erlang:get({This, 'scale_pGDPhysicsWorld'})) - erlang:get({Position, y})), ((X / erlang:get({This, 'scale_pGDPhysicsWorld'})) - erlang:get({Position, x}))),
        (erlang:get({This, '$class'})):impulseAt(This, Layer, (Magnitude * math:cos(Angle)), (Magnitude * math:sin(Angle)), Px, Py).

impulseAt(This, Layer, X, Y, Px, Py) when is_number(X), is_number(Y), is_number(Px), is_number(Py) ->
        (fun(Target_N85821) -> (erlang:get({Target_N85821, '$class'})):applyLinearImpulse(Target_N85821, 'Vec2':'of'(X, Y), (erlang:get({This, '$class'})):point(This, Px, Py)) end)((erlang:get({This, '$class'})):body(This, Layer)).

forceAt(This, Layer, X, Y, Px, Py) when is_number(X), is_number(Y), is_number(Px), is_number(Py) ->
        (fun(Target_N86064) -> (erlang:get({Target_N86064, '$class'})):applyForce(Target_N86064, 'Vec2':'of'(X, Y), (erlang:get({This, '$class'})):point(This, Px, Py)) end)((erlang:get({This, '$class'})):body(This, Layer)).

dynamic(This, Layer) ->
        (fun(Target_N86307) -> (erlang:get({Target_N86307, '$class'})):setType(Target_N86307, allbinary_java:handout(allbinary_java:static_key('BodyType', 'DYNAMIC'))) end)(erlang:get({(erlang:get({This, '$class'})):attach(This, Layer, erlang:get({erlang:get({Layer, gdObject}), name})), body})).

force(This, Layer, Strength, X, Y, Px, Py) when is_number(Strength), is_number(X), is_number(Y), is_number(Px), is_number(Py) ->
        Body = erlang:get({(erlang:get({This, '$class'})):attach(This, Layer, erlang:get({erlang:get({Layer, gdObject}), name})), body}),
        Direction = (fun(Target_N86540) -> (erlang:get({Target_N86540, '$class'})):sub(Target_N86540, (erlang:get({Body, '$class'})):getPosition(Body)) end)((erlang:get({This, '$class'})):point(This, X, Y)),
        case ((erlang:get({Direction, '$class'})):normalize(Direction) > 0) of
            true ->
            (erlang:get({Body, '$class'})):applyForce(Body, (erlang:get({Direction, '$class'})):mulLocal(Direction, Strength), (erlang:get({This, '$class'})):point(This, Px, Py));
            false -> ok
        end.

touching(This, Layer, Others, Started) when is_boolean(Started) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Others, 'GDGameLayer')), touching__LGDGameLayer_2LGDGameLayer_2Z}, {false, undefined}]) of
        {true, AllBinaryOverload_N86874} -> apply(?MODULE, AllBinaryOverload_N86874, [This, Layer, Others, Started]);
        false -> touching__LGDGameLayer_2LArrayList_2Z(This, Layer, Others, Started)
    end
% unreachable Java overload touching(GDGameLayer layer, GDGameLayer other, BOOLEAN started) has the same guards as an earlier clause
.

touching__LGDGameLayer_2LArrayList_2Z(This, Layer, Others, Started) when is_boolean(Started) ->
        try
        lists:foreach(fun(Other) ->
            case (erlang:get({This, '$class'})):touching(This, Layer, Other, Started) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list(Others)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

touching__LGDGameLayer_2LGDGameLayer_2Z(This, Layer, Other, Started) when is_boolean(Started) ->
        try
        case (not (fun(Target_N87104) -> (erlang:get({Target_N87104, '$class'})):containsKey(Target_N87104, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Entry = (fun(Target_N87169) -> (erlang:get({Target_N87169, '$class'})):get(Target_N87169, Layer) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})),
        case (not erlang:get({Entry, trackingContacts})) of
            true ->
            erlang:put({Entry, trackingContacts}, true),
            (fun(Target_N87276) -> (erlang:get({Target_N87276, '$class'})):sample(Target_N87276, erlang:get({Entry, body})) end)(erlang:get({Entry, contacts}));
            false -> ok
        end,
        ((fun(Target_N87330) -> (erlang:get({Target_N87330, '$class'})):containsKey(Target_N87330, Other) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})) andalso (fun(Target_N87360) -> (erlang:get({Target_N87360, '$class'})):touching(Target_N87360, erlang:get({(fun(Target_N87392) -> (erlang:get({Target_N87392, '$class'})):get(Target_N87392, Other) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})), body}), Started) end)(erlang:get({Entry, contacts})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


% throws Exception
step(This, State, Elapsed) when is_integer(Elapsed) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N87517'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N87517'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N87517', layer}, {local, ?MODULE, 'N87517', entry}, {local, ?MODULE, 'N87517', anyType}, {local, ?MODULE, 'N87517', position}, {local, ?MODULE, 'N87517', joint}, {local, ?MODULE, 'N87517', entry}, {local, ?MODULE, 'N87517', joint}, {local, ?MODULE, 'N87517', entry}, {local, ?MODULE, 'N87517', entry}, {local, ?MODULE, 'N87517', anyType}, {local, ?MODULE, 'N87517', position}, {local, ?MODULE, 'N87517', layer}]] end,
        try
        try
        (fun(Target_N87528) -> (erlang:get({Target_N87528, '$class'})):clear(Target_N87528) end)(erlang:get({This, 'contactQueries_pGDPhysicsWorld'})),
        It = (fun(Target_N87566) -> (erlang:get({Target_N87566, '$class'})):iterator(Target_N87566) end)((fun(Target_N87573) -> (erlang:get({Target_N87573, '$class'})):keySet(Target_N87573) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'}))),
        (fun Loop() -> case (erlang:get({It, '$class'})):hasNext(It) of true ->
            try
            erlang:put({local, ?MODULE, 'N87517', layer}, (erlang:get({It, '$class'})):next(It)),
            erlang:put({local, ?MODULE, 'N87517', entry}, (fun(Target_N87696) -> (erlang:get({Target_N87696, '$class'})):get(Target_N87696, erlang:get({local, ?MODULE, 'N87517', layer})) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'}))),
            case ((erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), seen}) =:= erlang:get({This, 'frame_pGDPhysicsWorld'})) andalso (not (fun(Target_N87785) -> (erlang:get({Target_N87785, '$class'})):isDestroyed(Target_N87785) end)(erlang:get({local, ?MODULE, 'N87517', layer})))) of
                true ->
                erlang:put({local, ?MODULE, 'N87517', anyType}, allbinary_java:handout({erlang:get({local, ?MODULE, 'N87517', layer}), gdObject})),
                Moved = ((((erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), x}) =/= (fun(Target_N87907) -> (erlang:get({Target_N87907, '$class'})):'X'(Target_N87907) end)(erlang:get({local, ?MODULE, 'N87517', anyType}))) orelse (erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), y}) =/= (fun(Target_N87944) -> (erlang:get({Target_N87944, '$class'})):'Y'(Target_N87944) end)(erlang:get({local, ?MODULE, 'N87517', anyType}))))) andalso ((fun(Target_N87967) -> (erlang:get({Target_N87967, '$class'})):speed(Target_N87967, erlang:get({local, ?MODULE, 'N87517', layer})) end)(erlang:get({State, eventForces})) > 0)),
                case (Moved orelse (erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), angle}) =/= (fun(Target_N88055) -> (erlang:get({Target_N88055, '$class'})):'Angle'(Target_N88055) end)(erlang:get({local, ?MODULE, 'N87517', anyType})))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N87517', position}, case Moved of true -> (erlang:get({This, '$class'})):center(This, erlang:get({local, ?MODULE, 'N87517', anyType})); false -> (fun(Target_N88107) -> (erlang:get({Target_N88107, '$class'})):getPosition(Target_N88107) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body})) end),
                    (fun(Target_N88173) -> (erlang:get({Target_N88173, '$class'})):setTransform(Target_N88173, erlang:get({local, ?MODULE, 'N87517', position}), float((((fun(Target_N88226) -> (erlang:get({Target_N88226, '$class'})):'Angle'(Target_N88226) end)(erlang:get({local, ?MODULE, 'N87517', anyType}))) * math:pi() / 180))) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body})),
                    (fun(Target_N88255) -> (erlang:get({Target_N88255, '$class'})):setAwake(Target_N88255, true) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body}));
                    false -> ok
                end;
                false -> ok
            end,
            case ((erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), seen}) =/= erlang:get({This, 'frame_pGDPhysicsWorld'})) orelse (fun(Target_N88336) -> (erlang:get({Target_N88336, '$class'})):isDestroyed(Target_N88336) end)(erlang:get({local, ?MODULE, 'N87517', layer}))) of
                true ->
                Joints = (fun(Target_N88376) -> (erlang:get({Target_N88376, '$class'})):iterator(Target_N88376) end)((fun(Target_N88383) -> (erlang:get({Target_N88383, '$class'})):values(Target_N88383) end)(erlang:get({This, 'joints_pGDPhysicsWorld'}))),
                (fun Loop() -> case (erlang:get({Joints, '$class'})):hasNext(Joints) of true ->
                    erlang:put({local, ?MODULE, 'N87517', joint}, (erlang:get({Joints, '$class'})):next(Joints)),
                    case (((fun(Target_N88499) -> (erlang:get({Target_N88499, '$class'})):getBodyB(Target_N88499) end)(erlang:get({local, ?MODULE, 'N87517', joint})) =:= erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body})) orelse ((fun(Target_N88536) -> (erlang:get({Target_N88536, '$class'})):getBodyA(Target_N88536) end)(erlang:get({local, ?MODULE, 'N87517', joint})) =:= erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body}))) of
                        true ->
                        (fun(Target_N88578) -> (erlang:get({Target_N88578, '$class'})):remove(Target_N88578, erlang:get({local, ?MODULE, 'N87517', joint})) end)(erlang:get({This, 'drives_pGDPhysicsWorld'})),
                        (erlang:get({Joints, '$class'})):remove(Joints);
                        false -> ok
                    end,
                    Loop();
                false -> ok end end)(),
                (fun(Target_N88654) -> (erlang:get({Target_N88654, '$class'})):destroyBody(Target_N88654, erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body})) end)(erlang:get({This, 'world_pGDPhysicsWorld'})),
                (erlang:get({It, '$class'})):remove(It),
                throw('$continue');
                false -> ok
            end,
            Config = erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), config}),
            case ((fun(Target_N88777) -> (erlang:get({Target_N88777, '$class'})):length(Target_N88777) end)(erlang:get({Config, activationName})) > 0) of
                true ->
                Active = (erlang:get({State, '$class'})):enabled(State, erlang:get({local, ?MODULE, 'N87517', layer}), allbinary_java:handout({Config, activationName})),
                case ((fun(Target_N88891) -> (erlang:get({Target_N88891, '$class'})):isActive(Target_N88891) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body})) =/= Active) of
                    true ->
                    case Active of
                        true ->
                        (fun(Target_N88948) -> (erlang:get({Target_N88948, '$class'})):setTransform(Target_N88948, (erlang:get({This, '$class'})):center(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N87517', layer}), gdObject})), float((((fun(Target_N89023) -> (erlang:get({Target_N89023, '$class'})):'Angle'(Target_N89023) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', layer}), gdObject}))) * math:pi() / 180))) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body})),
                        (fun(Target_N89060) -> (erlang:get({Target_N89060, '$class'})):setAwake(Target_N89060, true) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body}));
                        false -> ok
                    end,
                    (fun(Target_N89098) -> (erlang:get({Target_N89098, '$class'})):setActive(Target_N89098, Active) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body}));
                    false -> ok
                end,
                case (not Active) of
                    true ->
                    case (erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), dragId}) > 0) of
                        true ->
                        (erlang:get({This, '$class'})):remove(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N87517', entry}), dragId})),
                        erlang:put({erlang:get({local, ?MODULE, 'N87517', entry}), dragId}, 0);
                        false -> ok
                    end,
                    (fun(Target_N89260) -> (erlang:get({Target_N89260, '$class'})):'begin'(Target_N89260, erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body})) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), contacts})),
                    throw('$continue');
                    false -> ok
                end;
                false -> ok
            end,
            case erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), trackingContacts}) of
                true ->
                (fun(Target_N89340) -> (erlang:get({Target_N89340, '$class'})):add(Target_N89340, erlang:get({local, ?MODULE, 'N87517', entry})) end)(erlang:get({This, 'contactQueries_pGDPhysicsWorld'}));
                false -> ok
            end,
            case (not erlang:get({Config, draggable})) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (((erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), dragId}) =:= 0) andalso erlang:get({State, touchStarted})) andalso (erlang:get({State, '$class'})):pointerDown(State, erlang:get({Config, button}))) of
                true ->
                allbinary_java:took({erlang:get({local, ?MODULE, 'N87517', entry}), dragPointer}, (erlang:get({State, '$class'})):physicsPress(State, erlang:get({local, ?MODULE, 'N87517', layer}))),
                case (erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), dragPointer}) =/= erlang:get(allbinary_java:static_key('GDInstructionState', 'NO_PHYSICS_POINTER'))) of
                    true ->
                    allbinary_java:rput({erlang:get({local, ?MODULE, 'N87517', entry}), dragId}, (erlang:get({This, '$class'})):mouse(This, erlang:get({local, ?MODULE, 'N87517', layer}), (erlang:get({State, '$class'})):physicsPointer(State, erlang:get({local, ?MODULE, 'N87517', layer}), allbinary_java:handout({erlang:get({local, ?MODULE, 'N87517', entry}), dragPointer}), true, true), (erlang:get({State, '$class'})):physicsPointer(State, erlang:get({local, ?MODULE, 'N87517', layer}), allbinary_java:handout({erlang:get({local, ?MODULE, 'N87517', entry}), dragPointer}), true, false), erlang:get({Config, force}), erlang:get({Config, frequency}), erlang:get({Config, damping})));
                    false -> ok
                end;
                false -> ok
            end,
            case (erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), dragId}) > 0) of
                true ->
                case ((erlang:get({State, '$class'})):pointerDown(State, erlang:get({Config, button})) andalso (erlang:get({State, '$class'})):physicsHeld(State, allbinary_java:handout({erlang:get({local, ?MODULE, 'N87517', entry}), dragPointer}))) of
                    true ->
                    (erlang:get({This, '$class'})):target(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N87517', entry}), dragId}), (erlang:get({State, '$class'})):physicsPointer(State, erlang:get({local, ?MODULE, 'N87517', layer}), allbinary_java:handout({erlang:get({local, ?MODULE, 'N87517', entry}), dragPointer}), false, true), (erlang:get({State, '$class'})):physicsPointer(State, erlang:get({local, ?MODULE, 'N87517', layer}), allbinary_java:handout({erlang:get({local, ?MODULE, 'N87517', entry}), dragPointer}), false, false));
                    false ->
                    (erlang:get({This, '$class'})):remove(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N87517', entry}), dragId})),
                    erlang:put({erlang:get({local, ?MODULE, 'N87517', entry}), dragId}, 0)
                end;
                false -> ok
            end
            catch throw:'$continue' -> ok end,
            Loop();
        false -> ok end end)(),
        case (Elapsed =< 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, 'rate_pGDPhysicsWorld'}) == 0.0) of
            true ->
            (fun(Target_N90212) -> (erlang:get({Target_N90212, '$class'})):clearForces(Target_N90212) end)(erlang:get({This, 'world_pGDPhysicsWorld'})),
            throw({'$return', ok});
            false -> ok
        end,
        Seconds = float((allbinary_java:divide((erlang:min(100, Elapsed) * erlang:get({This, 'rate_pGDPhysicsWorld'})), 1000))),
        lists:foreach(fun(Item_N90336) -> erlang:put({local, ?MODULE, 'N87517', entry}, Item_N90336),
            (fun(Target_N90347) -> (erlang:get({Target_N90347, '$class'})):'begin'(Target_N90347, erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body})) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), contacts}))
        end, allbinary_java:for_each_list(erlang:get({This, 'contactQueries_pGDPhysicsWorld'}))),
        Steps = erlang:min(60, erlang:max(1, trunc(erlang:ceil((Seconds * 60.0))))),
        lists:foreach(fun(FrameIndex) ->
            case (not (fun(Target_N90570) -> (erlang:get({Target_N90570, '$class'})):isEmpty(Target_N90570) end)(erlang:get({This, 'drives_pGDPhysicsWorld'}))) of
                true ->
                lists:foreach(fun(Item_N90595) -> erlang:put({local, ?MODULE, 'N87517', joint}, Item_N90595),
                    (fun(Target_N90606) -> (erlang:get({Target_N90606, '$class'})):step(Target_N90606, erlang:get({local, ?MODULE, 'N87517', joint}), (Seconds / float(Steps))) end)((fun(Target_N90613) -> (erlang:get({Target_N90613, '$class'})):get(Target_N90613, erlang:get({local, ?MODULE, 'N87517', joint})) end)(erlang:get({This, 'drives_pGDPhysicsWorld'})))
                end, allbinary_java:for_each_list((fun(Target_N90679) -> (erlang:get({Target_N90679, '$class'})):keySet(Target_N90679) end)(erlang:get({This, 'drives_pGDPhysicsWorld'}))));
                false -> ok
            end,
            case (Seconds > 0.0) of
                true ->
                erlang:put({This, 'inverseStep_pGDPhysicsWorld'}, (float(Steps) / Seconds));
                false -> ok
            end,
            (fun(Target_N90804) -> (erlang:get({Target_N90804, '$class'})):step(Target_N90804, erlang:get({This, 'world_pGDPhysicsWorld'}), (Seconds / float(Steps)), 8, 4) end)(erlang:get({This, 'pool_pGDPhysicsWorld'})),
            lists:foreach(fun(Item_N90867) -> erlang:put({local, ?MODULE, 'N87517', entry}, Item_N90867),
                (fun(Target_N90878) -> (erlang:get({Target_N90878, '$class'})):sample(Target_N90878, erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body})) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), contacts}))
            end, allbinary_java:for_each_list(erlang:get({This, 'contactQueries_pGDPhysicsWorld'})))
        end, allbinary_java:seq(0, Steps - 1)),
        (fun(Target_N91035) -> (erlang:get({Target_N91035, '$class'})):clearForces(Target_N91035) end)(erlang:get({This, 'world_pGDPhysicsWorld'})),
        lists:foreach(fun(Item_N91055) -> erlang:put({local, ?MODULE, 'N87517', layer}, Item_N91055),
            try
            erlang:put({local, ?MODULE, 'N87517', entry}, (fun(Target_N91081) -> (erlang:get({Target_N91081, '$class'})):get(Target_N91081, erlang:get({local, ?MODULE, 'N87517', layer})) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'}))),
            case ((not (fun(Target_N91138) -> (erlang:get({Target_N91138, '$class'})):isActive(Target_N91138) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body}))) orelse ((fun(Target_N91167) -> (erlang:get({Target_N91167, '$class'})):getType(Target_N91167) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body})) =:= erlang:get(allbinary_java:static_key('BodyType', 'STATIC')))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N87517', anyType}, allbinary_java:handout({erlang:get({local, ?MODULE, 'N87517', layer}), gdObject})),
            erlang:put({local, ?MODULE, 'N87517', position}, (fun(Target_N91288) -> (erlang:get({Target_N91288, '$class'})):getPosition(Target_N91288) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body}))),
            allbinary_java:rput({erlang:get({local, ?MODULE, 'N87517', entry}), x}, erlang:round(((erlang:get({erlang:get({local, ?MODULE, 'N87517', position}), x}) * erlang:get({This, 'scale_pGDPhysicsWorld'})) - (erlang:get({erlang:get({local, ?MODULE, 'N87517', anyType}), width}) * 0.5)))),
            allbinary_java:rput({erlang:get({local, ?MODULE, 'N87517', entry}), y}, erlang:round(((erlang:get({erlang:get({local, ?MODULE, 'N87517', position}), y}) * erlang:get({This, 'scale_pGDPhysicsWorld'})) - (erlang:get({erlang:get({local, ?MODULE, 'N87517', anyType}), height}) * 0.5)))),
            allbinary_java:rput({erlang:get({local, ?MODULE, 'N87517', entry}), angle}, trunc(erlang:round(((((fun(Target_N91604) -> (erlang:get({Target_N91604, '$class'})):getAngle(Target_N91604) end)(erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), body}))) * 180 / math:pi()) rem 360)))),
            (fun(Target_N91647) -> (erlang:get({Target_N91647, '$class'})):setPosition(Target_N91647, erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), x}), erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), y}), (fun(Target_N91696) -> (erlang:get({Target_N91696, '$class'})):getZP(Target_N91696) end)(erlang:get({local, ?MODULE, 'N87517', layer}))) end)(erlang:get({local, ?MODULE, 'N87517', layer})),
            case (erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), angle}) =/= (fun(Target_N91738) -> (erlang:get({Target_N91738, '$class'})):'Angle'(Target_N91738) end)(erlang:get({local, ?MODULE, 'N87517', anyType}))) of
                true ->
                (fun(Target_N91763) -> (erlang:get({Target_N91763, '$class'})):setAngle(Target_N91763, erlang:get({erlang:get({local, ?MODULE, 'N87517', entry}), angle}), erlang:get({local, ?MODULE, 'N87517', layer})) end)(erlang:get({local, ?MODULE, 'N87517', anyType}));
                false -> ok
            end,
            (fun(Target_N91813) -> (erlang:get({Target_N91813, '$class'})):updateGDObject(Target_N91813, Elapsed) end)(erlang:get({local, ?MODULE, 'N87517', layer})),
            allbinary_java:rput({erlang:get({local, ?MODULE, 'N87517', entry}), angle}, (fun(Target_N91864) -> (erlang:get({Target_N91864, '$class'})):'Angle'(Target_N91864) end)(erlang:get({local, ?MODULE, 'N87517', anyType})))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list((fun(Target_N91884) -> (erlang:get({Target_N91884, '$class'})):keySet(Target_N91884) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})))),
        lists:foreach(fun(Camera) ->
            Target = (fun(Target_N91960) -> (erlang:get({Target_N91960, '$class'})):get(Target_N91960, Camera) end)(erlang:get({This, 'cameraTargets_pGDPhysicsWorld'})),
            case ((fun(Target_N92013) -> (erlang:get({Target_N92013, '$class'})):containsKey(Target_N92013, Target) end)(erlang:get({This, 'bodies_pGDPhysicsWorld'})) andalso (not (erlang:get({Target, '$class'})):isDestroyed(Target))) of
                true ->
                Focus = allbinary_java:handout({Target, gdObject}),
                Util = 'GDUtil':getInstance(),
                (erlang:get({State, '$class'})):centerWorldView(State, Camera, (((erlang:get({Focus, '$class'})):'X'(Focus) + allbinary_java:divide(erlang:get({Focus, width}), 2)) - allbinary_java:divide((erlang:get({Util, '$class'})):'SceneWindowWidth'(Util), 2)), (((erlang:get({Focus, '$class'})):'Y'(Focus) + allbinary_java:divide(erlang:get({Focus, height}), 2)) - allbinary_java:divide((erlang:get({Util, '$class'})):'SceneWindowHeight'(Util), 2)));
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N92358) -> (erlang:get({Target_N92358, '$class'})):keySet(Target_N92358) end)(erlang:get({This, 'cameraTargets_pGDPhysicsWorld'})))),
        (fun(Target_N92415) -> (erlang:get({Target_N92415, '$class'})):clear(Target_N92415) end)(erlang:get({This, 'cameraTargets_pGDPhysicsWorld'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N87517'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

