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
% import org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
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
        (fun(Target_N65842) -> (erlang:get({Target_N65842, '$class'})):add(Target_N65842, 'TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory':createFactory()) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance()),
        (fun(Target_N65893) -> (erlang:get({Target_N65893, '$class'})):add(Target_N65893, 'GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory':new(erlang:get(allbinary_java:static_key('GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory', 'DEFAULT_EARLY_IMAGE_ANIMATIONS')))) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance()),
        (fun(Target_N65955) -> (erlang:get({Target_N65955, '$class'})):add(Target_N65955, 'TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory':new()) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance()),
        (fun(Target_N65998) -> (erlang:get({Target_N65998, '$class'})):add(Target_N65998, 'GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory':new()) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance()).

