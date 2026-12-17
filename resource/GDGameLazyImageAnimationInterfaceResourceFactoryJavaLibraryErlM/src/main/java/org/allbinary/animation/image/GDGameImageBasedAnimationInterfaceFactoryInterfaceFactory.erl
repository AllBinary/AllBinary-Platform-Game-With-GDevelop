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
% import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.logic.StdUtil

-module('GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseResourceAnimationInterfaceFactoryInterfaceFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseResourceAnimationInterfaceFactoryInterfaceFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'DEFAULT_IMAGE_ANIMATIONS'}, "Image Animations"),
    ok.

init_fields(This) ->
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':'$init'(This, Name, (fun(Target_N65943) -> (erlang:get({Target_N65943, '$class'})):createHashtable(Target_N65943) end)('StdUtil':getInstance()), (fun(Target_N65967) -> (erlang:get({Target_N65967, '$class'})):createHashtable(Target_N65967) end)('StdUtil':getInstance()), (fun(Target_N65991) -> (erlang:get({Target_N65991, '$class'})):createHashtable(Target_N65991) end)('StdUtil':getInstance())),
        init_fields(This).

% throws Exception
init(This, Level) when is_integer(Level) ->
        (erlang:get({This, '$class'})):initImageCache(This, 'ImageCacheFactory':getInstance(), Level);
init(This, Argument1) ->
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Argument1).

% throws Exception
initImageCache(This, ImageCache, Level) when is_integer(Level) ->
        try
        case (erlang:get({This, '$class'})):isInitialized(This) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Portion = 120,
        LoadingString = allbinary_java:string_concat([(erlang:get({This, '$class'})):toString(This), " Loading: "]),
        erlang:put({local, ?MODULE, 'N66160', index}, 0),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, Portion, allbinary_java:string_concat([LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66160', index}), erlang:put({local, ?MODULE, 'N66160', index}, erlang:get({local, ?MODULE, 'N66160', index}) + 1))])),
        (erlang:get({This, '$class'})):addRectangles(This),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, Portion, allbinary_java:string_concat([LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66160', index}), erlang:put({local, ?MODULE, 'N66160', index}, erlang:get({local, ?MODULE, 'N66160', index}) + 1))])),
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Level)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
initImageCache(This, Argument1, Argument2) ->
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':initImageCache(This, Argument1, Argument2).

isLoadingLevel(This, Level) when is_integer(Level) ->
        try
        case ((Level > 0) andalso (Level < ('Integer':'MAX_VALUE'() - 100))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', 'BaseResourceAnimationInterfaceFactoryInterfaceFactory':isLoadingLevel(This, Level)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isLoadingLevel(This, Argument1) ->
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':isLoadingLevel(This, Argument1).

isFeature(This) ->
        try
        Features = 'Features':getInstance(),
        case (((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'GraphicsFeatureFactory':getInstance(), 'IMAGE_GRAPHICS'})) andalso (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'GraphicsFeatureFactory':getInstance(), 'IMAGE_TO_ARRAY_GRAPHICS'}))) andalso (not (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
addRectangles(This) ->
        ok.

