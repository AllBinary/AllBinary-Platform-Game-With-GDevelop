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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.math.FrameUtil
% import org.allbinary.string.CommonStrings

-module('ResetAnimationBehavior').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ResetAnimationBehavior':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ResetAnimationBehavior', instance)).

resetAnimation(This, IndexedAnimationInterfaceArray, AnimationIndex) when (is_tuple(IndexedAnimationInterfaceArray) orelse IndexedAnimationInterfaceArray =:= undefined), is_integer(AnimationIndex) ->
        (fun(Target_N65846) -> (erlang:get({Target_N65846, '$class'})):setFrame(Target_N65846, 0) end)(array:get(AnimationIndex, IndexedAnimationInterfaceArray)).

