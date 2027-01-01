% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDTopDownMotion
% import java.util.ArrayList
% import java.util.HashMap
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDTopDownMotion

-module('GDTopDownMotion_Motion').
-allbinary_package('org.allbinary.game.canvas.GDTopDownMotion').
-allbinary_java_name('Motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, vx, 0.0),
    allbinary_java:init_field(This, vy, 0.0),
    allbinary_java:init_field(This, remainderX, 0.0),
    allbinary_java:init_field(This, remainderY, 0.0),
    allbinary_java:init_field(This, remainderAngle, 0.0),
    allbinary_java:init_field(This, movementAngle, 0.0),
    allbinary_java:rput({This,speedSetting}, float((-1))),
    allbinary_java:rput({This,decelerationSetting}, float((-1))),
    allbinary_java:rput({This,defaultControls}, (-1)),
    allbinary_java:init_field(This, controls, 0),
    allbinary_java:init_field(This, cellSize, 0),
    allbinary_java:init_field(This, offsetX, 0),
    allbinary_java:init_field(This, offsetY, 0),
    allbinary_java:init_field(This, brakingX, false),
    allbinary_java:init_field(This, brakingY, false),
    allbinary_java:init_field(This, pixelIsometric, false),
    allbinary_java:init_field(This, navigationCollision, false),
    allbinary_java:init_field(This, targetX, 0),
    allbinary_java:init_field(This, targetY, 0),
    allbinary_java:rput({This,barriers}, 'ArrayList':new()),
    ok.

'$fields'() -> [vx, vy, remainderX, remainderY, remainderAngle, movementAngle, speedSetting, decelerationSetting, defaultControls, controls, cellSize, offsetX, offsetY, brakingX, brakingY, pixelIsometric, navigationCollision, targetX, targetY, barriers].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


