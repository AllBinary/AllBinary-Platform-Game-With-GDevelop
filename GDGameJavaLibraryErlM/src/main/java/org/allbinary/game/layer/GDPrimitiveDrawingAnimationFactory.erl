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
% package org.allbinary.game.layer
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.media.ScaleProperties

-module('GDPrimitiveDrawingAnimationFactory').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements AnimationInterfaceFactoryInterface
% implements ProceduralAnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface', 'ProceduralAnimationInterfaceFactoryInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, 'clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory', false),
    allbinary_java:init_field(This, 'absolute_pGDPrimitiveDrawingAnimationFactory', false),
    allbinary_java:init_field(This, 'filled_pGDPrimitiveDrawingAnimationFactory', false),
    allbinary_java:init_field(This, 'outlineSize_pGDPrimitiveDrawingAnimationFactory', 0),
    allbinary_java:init_field(This, 'outlineColor_pGDPrimitiveDrawingAnimationFactory', 0),
    allbinary_java:init_field(This, 'fillColor_pGDPrimitiveDrawingAnimationFactory', 0),
    ok.

'$fields'() -> ['clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory', 'absolute_pGDPrimitiveDrawingAnimationFactory', 'filled_pGDPrimitiveDrawingAnimationFactory', 'outlineSize_pGDPrimitiveDrawingAnimationFactory', 'outlineColor_pGDPrimitiveDrawingAnimationFactory', 'fillColor_pGDPrimitiveDrawingAnimationFactory'].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        '$init'(This, false, true, 1, 0, 16#ffffff).

new(Absolute, Filled, OutlineSize, OutlineColor, FillColor) when is_boolean(Absolute), is_boolean(Filled), is_integer(OutlineSize), is_integer(OutlineColor), is_integer(FillColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Absolute, Filled, OutlineSize, OutlineColor, FillColor),
    This.

'$init'(This, Absolute, Filled, OutlineSize, OutlineColor, FillColor) when is_boolean(Absolute), is_boolean(Filled), is_integer(OutlineSize), is_integer(OutlineColor), is_integer(FillColor) ->
        '$init'(This, Absolute, Filled, OutlineSize, OutlineColor, FillColor, true).

new(Absolute, Filled, OutlineSize, OutlineColor, FillColor, ClearBetweenFrames) when is_boolean(Absolute), is_boolean(Filled), is_integer(OutlineSize), is_integer(OutlineColor), is_integer(FillColor), is_boolean(ClearBetweenFrames) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Absolute, Filled, OutlineSize, OutlineColor, FillColor, ClearBetweenFrames),
    This.

'$init'(This, Absolute, Filled, OutlineSize, OutlineColor, FillColor, ClearBetweenFrames) when is_boolean(Absolute), is_boolean(Filled), is_integer(OutlineSize), is_integer(OutlineColor), is_integer(FillColor), is_boolean(ClearBetweenFrames) ->
    init_fields(This),
        erlang:put({This, 'clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory'}, ClearBetweenFrames),
        erlang:put({This, 'absolute_pGDPrimitiveDrawingAnimationFactory'}, Absolute),
        erlang:put({This, 'filled_pGDPrimitiveDrawingAnimationFactory'}, Filled),
        erlang:put({This, 'outlineSize_pGDPrimitiveDrawingAnimationFactory'}, erlang:max(0, OutlineSize)),
        erlang:put({This, 'outlineColor_pGDPrimitiveDrawingAnimationFactory'}, OutlineColor),
        erlang:put({This, 'fillColor_pGDPrimitiveDrawingAnimationFactory'}, FillColor).

drawing(This) ->
        Drawing = 'GDPrimitiveDrawing':new(),
        allbinary_java:rput({Drawing, clearBetweenFrames}, erlang:get({This, 'clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory'})),
        allbinary_java:rput({Drawing, absolute}, erlang:get({This, 'absolute_pGDPrimitiveDrawingAnimationFactory'})),
        allbinary_java:rput({Drawing, filled}, erlang:get({This, 'filled_pGDPrimitiveDrawingAnimationFactory'})),
        allbinary_java:rput({Drawing, outlineSize}, erlang:get({This, 'outlineSize_pGDPrimitiveDrawingAnimationFactory'})),
        (erlang:get({Drawing, '$class'})):color(Drawing, false, erlang:get({This, 'outlineColor_pGDPrimitiveDrawingAnimationFactory'})),
        (erlang:get({Drawing, '$class'})):color(Drawing, true, erlang:get({This, 'fillColor_pGDPrimitiveDrawingAnimationFactory'})),
        Drawing.

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        (erlang:get({This, '$class'})):drawing(This).

% throws Exception
getInstanceAnimation(This, AnimationInterface) ->
        (erlang:get({This, '$class'})):drawing(This).

setInitialScale(This, ScaleProperties) ->
        ok.

