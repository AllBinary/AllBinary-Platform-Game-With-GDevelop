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
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.resource.ResourceInitialization
% import org.allbinary.game.init.GDGameStaticInitializer

-module('J2MEGDGameStaticInitializer').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDGameStaticInitializer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDGameStaticInitializer', Function, Arguments).

init_fields(This) ->
    ok.


new(ResourceInitializationArray, Portion) when (is_tuple(ResourceInitializationArray) orelse ResourceInitializationArray =:= undefined), is_integer(Portion) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ResourceInitializationArray, Portion),
    This.

'$init'(This, ResourceInitializationArray, Portion) when (is_tuple(ResourceInitializationArray) orelse ResourceInitializationArray =:= undefined), is_integer(Portion) ->
        'GDGameStaticInitializer':'$init'(This, ResourceInitializationArray, Portion),
        init_fields(This).

% throws Exception
initFeatureResources(This) ->
        (fun(Target_N65804) -> (erlang:get({Target_N65804, '$class'})):add(Target_N65804, 'GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory':new(erlang:get(allbinary_java:static_key('GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory', 'DEFAULT_IMAGE_ANIMATIONS')))) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance()).

