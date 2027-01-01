% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDShadowClones
% import java.util.ArrayList
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.canvas.GDShadowClones

-module('Pose').
-allbinary_package('org.allbinary.game.canvas.GDShadowClones').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'x_pPose', 0),
    allbinary_java:init_field(This, 'y_pPose', 0),
    allbinary_java:init_field(This, 'angle_pPose', 0),
    allbinary_java:init_field(This, 'scaleX_pPose', 0.0),
    allbinary_java:init_field(This, 'scaleY_pPose', 0.0),
    allbinary_java:init_field(This, 'animation_pPose', 0),
    allbinary_java:init_field(This, 'frame_pPose', 0),
    ok.

'$fields'() -> ['x_pPose', 'y_pPose', 'angle_pPose', 'scaleX_pPose', 'scaleY_pPose', 'animation_pPose', 'frame_pPose'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


read(This, Owner) ->
        AnyType = allbinary_java:handout({Owner, gdObject}),
        erlang:put({This, 'x_pPose'}, (erlang:get({AnyType, '$class'})):'X'(AnyType)),
        erlang:put({This, 'y_pPose'}, (erlang:get({AnyType, '$class'})):'Y'(AnyType)),
        erlang:put({This, 'angle_pPose'}, trunc((erlang:get({AnyType, '$class'})):'Angle'(AnyType))),
        erlang:put({This, 'scaleX_pPose'}, erlang:get({AnyType, scaleX})),
        erlang:put({This, 'scaleY_pPose'}, erlang:get({AnyType, scaleY})),
        erlang:put({This, 'animation_pPose'}, erlang:get({AnyType, animation})),
        erlang:put({This, 'frame_pPose'}, (fun(Target_N66156) -> (erlang:get({Target_N66156, '$class'})):getFrame(Target_N66156) end)((erlang:get({Owner, '$class'})):getIndexedAnimationInterface(Owner))).

