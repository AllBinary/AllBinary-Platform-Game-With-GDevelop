% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDPlatformMotion
% import java.util.ArrayList
% import java.util.IdentityHashMap
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDMutableGrid
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDMarchingField
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDPlatformMotion

-module('GDPlatformMotion_Body').
-allbinary_package('org.allbinary.game.canvas.GDPlatformMotion').
-allbinary_java_name('Body').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    erlang:put({This,'controls_pGDPlatformMotion_Body'}, array:new(0, {default, undefined})),
    allbinary_java:init_field(This, vx, 0.0),
    allbinary_java:init_field(This, vy, 0.0),
    allbinary_java:init_field(This, remainderX, 0.0),
    allbinary_java:init_field(This, remainderY, 0.0),
    allbinary_java:init_field(This, grounded, false),
    allbinary_java:init_field(This, footOrigin, false),
    allbinary_java:rput({This,graceMillis}, (-1)),
    allbinary_java:init_field(This, remainingMillis, 0),
    erlang:put({This,initialStep}, true),
    allbinary_java:init_field(This, paused, false),
    erlang:put({This,canJump}, true),
    allbinary_java:init_field(This, jump, false),
    allbinary_java:init_field(This, jumpHeld, false),
    allbinary_java:init_field(This, touchJumpHeld, false),
    allbinary_java:init_field(This, jumpSpeed, 0.0),
    allbinary_java:init_field(This, customJumpSpeed, false),
    allbinary_java:init_field(This, evaluator, false),
    allbinary_java:init_field(This, customSustain, false),
    erlang:put({This,gravity}, 1000.0),
    erlang:put({This,maxFall}, 700.0),
    allbinary_java:init_field(This, customGravity, false),
    allbinary_java:init_field(This, customMaxFall, false),
    allbinary_java:init_field(This, flightTime, 0.0),
    allbinary_java:init_field(This, flightSpeed, 0.0),
    allbinary_java:init_field(This, flightSustain, 0.0),
    allbinary_java:init_field(This, sustainLeft, 0.0),
    allbinary_java:init_field(This, sustainDuration, 0.0),
    allbinary_java:init_field(This, diving, false),
    allbinary_java:init_field(This, requestDive, false),
    allbinary_java:init_field(This, dashHeld, false),
    allbinary_java:init_field(This, dashing, false),
    erlang:put({This,dashReady}, true),
    erlang:put({This,facing}, 1),
    allbinary_java:init_field(This, dashTime, 0.0),
    allbinary_java:init_field(This, dashInitial, 0.0),
    allbinary_java:init_field(This, dashAcceleration, 0.0),
    allbinary_java:init_field(This, dashMax, 0.0),
    allbinary_java:init_field(This, dashGravity, 0.0),
    allbinary_java:init_field(This, minDuration, 0.0),
    allbinary_java:init_field(This, maxDuration, 0.0),
    allbinary_java:init_field(This, diveSpeed, 0.0),
    allbinary_java:init_field(This, diveGravity, 0.0),
    allbinary_java:init_field(This, diveLimit, 0.0),
    allbinary_java:init_field(This, move, 0),
    allbinary_java:rput({This,speedLimit}, float((-1))),
    allbinary_java:init_field(This, maxSpeed, 0.0),
    allbinary_java:init_field(This, ignoreControls, false),
    allbinary_java:init_field(This, jumpThrough, false),
    allbinary_java:init_field(This, climbing, false),
    allbinary_java:init_field(This, grabLadder, false),
    allbinary_java:init_field(This, climb, 0),
    ok.

'$fields'() -> ['controls_pGDPlatformMotion_Body', vx, vy, remainderX, remainderY, grounded, footOrigin, graceMillis, remainingMillis, initialStep, paused, canJump, jump, jumpHeld, touchJumpHeld, jumpSpeed, customJumpSpeed, evaluator, customSustain, gravity, maxFall, customGravity, customMaxFall, flightTime, flightSpeed, flightSustain, sustainLeft, sustainDuration, diving, requestDive, dashHeld, dashing, dashReady, facing, dashTime, dashInitial, dashAcceleration, dashMax, dashGravity, minDuration, maxDuration, diveSpeed, diveGravity, diveLimit, move, speedLimit, maxSpeed, ignoreControls, jumpThrough, climbing, grabLadder, climb].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


