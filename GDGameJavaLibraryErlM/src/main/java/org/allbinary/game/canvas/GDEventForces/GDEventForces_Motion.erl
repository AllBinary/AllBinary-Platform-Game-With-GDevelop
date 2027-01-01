% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDEventForces
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDEventForces

-module('GDEventForces_Motion').
-allbinary_package('org.allbinary.game.canvas.GDEventForces').
-allbinary_java_name('Motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, vx, 0.0),
    allbinary_java:init_field(This, vy, 0.0),
    allbinary_java:init_field(This, xFraction, 0.0),
    allbinary_java:init_field(This, yFraction, 0.0),
    allbinary_java:init_field(This, angleFraction, 0.0),
    allbinary_java:rput({This,impulseFrame}, (-1)),
    allbinary_java:init_field(This, frameX, 0.0),
    allbinary_java:init_field(This, frameY, 0.0),
    ok.

'$fields'() -> [vx, vy, xFraction, yFraction, angleFraction, impulseFrame, frameX, frameY].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


