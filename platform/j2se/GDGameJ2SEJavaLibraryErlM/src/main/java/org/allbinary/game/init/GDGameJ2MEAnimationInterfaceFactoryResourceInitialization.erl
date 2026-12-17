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
% package org.allbinary.game.init
% import org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.resource.ResourceInitialization
% import org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.input.motion.button.TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory

-module('GDGameJ2MEAnimationInterfaceFactoryResourceInitialization').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ResourceInitialization']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ResourceInitialization', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ResourceInitialization':'$init'(This),
    init_fields(This),
        ok.

% throws Exception
init(This) ->
        FeaturedAnimationInterfaceFactoryInterfaceFactory = 'FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance(),
        (erlang:get({FeaturedAnimationInterfaceFactoryInterfaceFactory, '$class'})):add(FeaturedAnimationInterfaceFactoryInterfaceFactory, 'GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory':new(erlang:get(allbinary_java:static_key('GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory', 'DEFAULT_IMAGE_ANIMATIONS')))),
        (erlang:get({FeaturedAnimationInterfaceFactoryInterfaceFactory, '$class'})):add(FeaturedAnimationInterfaceFactoryInterfaceFactory, 'GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory':new()).

