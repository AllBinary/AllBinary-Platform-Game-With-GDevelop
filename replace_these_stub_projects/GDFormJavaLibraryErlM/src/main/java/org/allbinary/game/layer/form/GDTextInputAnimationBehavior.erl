% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot 
%   
% Generated Code Do Not Modify
% package org.allbinary.game.layer.form
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent

-module('GDTextInputAnimationBehavior').
-allbinary_package('org.allbinary.game.layer.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GDGameLayerItemStateListener
-allbinary_super(['GDItemAnimationBehavior']).
-allbinary_implements(['GDGameLayerItemStateListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDItemAnimationBehavior', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDItemAnimationBehavior':'$init'(This),
    init_fields(This),
        ok.

init(This, GdObject, AnimationInterfaceFactoryInterfaceArray) when (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined) ->
        erlang:error({'RuntimeException'});
init(This, Argument1, Argument2) ->
    'GDItemAnimationBehavior':init(This, Argument1, Argument2).

setAnimationArray(This, AnimationArray) when (is_tuple(AnimationArray) orelse AnimationArray =:= undefined) ->
        ok;
setAnimationArray(This, Argument1) ->
    'GDItemAnimationBehavior':setAnimationArray(This, Argument1).

add(This, GameLayer) ->
        ok.

itemStateChanged(This, GameLayerAsItem) ->
        ok.

onMotionGestureEvent(This, MotionGestureEvent) ->
        ok.

keyPressed(This, KeyCode) when is_integer(KeyCode) ->
        ok;
keyPressed(This, Argument1) ->
    'GDItemAnimationBehavior':keyPressed(This, Argument1).

setFocus(This, HasFocus) when is_boolean(HasFocus) ->
        ok;
setFocus(This, Argument1) ->
    'GDItemAnimationBehavior':setFocus(This, Argument1).

