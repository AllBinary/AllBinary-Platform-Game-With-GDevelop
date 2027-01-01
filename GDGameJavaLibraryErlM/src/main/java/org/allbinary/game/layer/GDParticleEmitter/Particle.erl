% Generated Code Do Not Modify
% package org.allbinary.game.layer.GDParticleEmitter
% import java.util.Arrays
% import java.util.Random
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDParticleEmitter

-module('Particle').
-allbinary_package('org.allbinary.game.layer.GDParticleEmitter').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, x, 0.0),
    allbinary_java:init_field(This, y, 0.0),
    allbinary_java:init_field(This, vx, 0.0),
    allbinary_java:init_field(This, vy, 0.0),
    allbinary_java:init_field(This, age, 0.0),
    allbinary_java:init_field(This, life, 0.0),
    allbinary_java:init_field(This, spin, 0.0),
    allbinary_java:init_field(This, bearing, 0.0),
    ok.

'$fields'() -> [x, y, vx, vy, age, life, spin, bearing].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


