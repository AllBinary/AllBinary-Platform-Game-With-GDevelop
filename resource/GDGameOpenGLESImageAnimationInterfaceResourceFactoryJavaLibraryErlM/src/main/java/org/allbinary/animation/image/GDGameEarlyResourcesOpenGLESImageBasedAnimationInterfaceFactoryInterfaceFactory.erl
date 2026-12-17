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
% package org.allbinary.animation.image
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.image.opengles.OpenGLImageCacheFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory

-module('GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory':'$init'(This, "Early OpenGL Image Animations"),
        init_fields(This).

% throws Exception
init(This, Level) when is_integer(Level) ->
        'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory':initImageCache(This, 'OpenGLImageCacheFactory':getInstance(), Level);
init(This, Argument1) ->
    'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory':init(This, Argument1).

isFeature(This) ->
        try
        Features = 'Features':getInstance(),
        case (((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'GraphicsFeatureFactory':getInstance(), 'IMAGE_GRAPHICS'})) andalso (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'GraphicsFeatureFactory':getInstance(), 'IMAGE_TO_ARRAY_GRAPHICS'}))) andalso (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'}))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

