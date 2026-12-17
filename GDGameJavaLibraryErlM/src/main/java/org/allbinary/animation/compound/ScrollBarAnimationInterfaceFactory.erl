%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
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
% package org.allbinary.animation.compound
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.media.ScaleProperties

-module('ScrollBarAnimationInterfaceFactory').
-allbinary_package('org.allbinary.animation.compound').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CompoundAnimationInterfaceFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CompoundAnimationInterfaceFactory', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'width_pScrollBarAnimationInterfaceFactory', 0),
    allbinary_java:init_field(This, 'height_pScrollBarAnimationInterfaceFactory', 0),
    erlang:put({This, scaleProperties}, erlang:get(allbinary_java:static_key('ScaleProperties', instance))),
    ok.


new(BasicAnimationInterfaceFactoryInterfaceArray, Width, Height, AnimationBehaviorFactory) when (is_tuple(BasicAnimationInterfaceFactoryInterfaceArray) orelse BasicAnimationInterfaceFactoryInterfaceArray =:= undefined), is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicAnimationInterfaceFactoryInterfaceArray, Width, Height, AnimationBehaviorFactory),
    This.

'$init'(This, BasicAnimationInterfaceFactoryInterfaceArray, Width, Height, AnimationBehaviorFactory) when (is_tuple(BasicAnimationInterfaceFactoryInterfaceArray) orelse BasicAnimationInterfaceFactoryInterfaceArray =:= undefined), is_integer(Width), is_integer(Height) ->
        'CompoundAnimationInterfaceFactory':'$init'(This, BasicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory),
        init_fields(This),
        erlang:put({This, 'width_pScrollBarAnimationInterfaceFactory'}, Width),
        erlang:put({This, 'height_pScrollBarAnimationInterfaceFactory'}, Height).

createArray(This, Size) when is_integer(Size) ->
        array:new(Size, {default, undefined});
createArray(This, Argument1) ->
    'CompoundAnimationInterfaceFactory':createArray(This, Argument1).

createAnimation(This, AnimationInterfaceArray) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        'ScrollBarAnimation':new(AnimationInterfaceArray, erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight}), (fun(Target_N66206) -> (erlang:get({Target_N66206, '$class'})):getOrCreateInstance(Target_N66206) end)(erlang:get({This, animationBehaviorFactory})));
createAnimation(This, Argument1) ->
    'CompoundAnimationInterfaceFactory':createAnimation(This, Argument1).

setInitialScale(This, ScaleProperties) ->
        erlang:put({This, scaleProperties}, ScaleProperties).

