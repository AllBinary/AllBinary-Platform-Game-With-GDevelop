% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.game.layer
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.math.FrameUtil

-module('ResetRotationAnimationBehavior').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ResetAnimationBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ResetAnimationBehavior', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'ResetRotationAnimationBehavior':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'frameUtil_pResetRotationAnimationBehavior'}, 'FrameUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ResetAnimationBehavior':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ResetRotationAnimationBehavior', instance)).

resetAnimation(This, IndexedAnimationInterfaceArray, AnimationIndex) when (is_tuple(IndexedAnimationInterfaceArray) orelse IndexedAnimationInterfaceArray =:= undefined), is_integer(AnimationIndex) ->
        (fun(Target_N65817) -> (erlang:get({Target_N65817, '$class'})):setFrame(Target_N65817, (fun(Target_N65846) -> (erlang:get({Target_N65846, '$class'})):getFrameForAngle(Target_N65846, 0, 1) end)(erlang:get({This, 'frameUtil_pResetRotationAnimationBehavior'}))) end)(array:get(AnimationIndex, IndexedAnimationInterfaceArray));
resetAnimation(This, Argument1, Argument2) ->
    'ResetAnimationBehavior':resetAnimation(This, Argument1, Argument2).

