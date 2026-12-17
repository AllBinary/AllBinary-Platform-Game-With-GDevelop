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
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.game.layout.GDObject
% import org.allbinary.logic.string.StringMaker

-module('GDThreedBehavior').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDTwodBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDTwodBehavior', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'rotationAnimationInterfaceArray_pGDThreedBehavior', undefined),
    allbinary_java:init_field(This, 'rotationRemainderZ_pGDThreedBehavior', 0.0),
    ok.


new(AnimationBehavior, RotationAnimationInterfaceArray) when (is_tuple(RotationAnimationInterfaceArray) orelse RotationAnimationInterfaceArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationBehavior, RotationAnimationInterfaceArray),
    This.

'$init'(This, AnimationBehavior, RotationAnimationInterfaceArray) when (is_tuple(RotationAnimationInterfaceArray) orelse RotationAnimationInterfaceArray =:= undefined) ->
        'GDTwodBehavior':'$init'(This, AnimationBehavior),
        init_fields(This),
        erlang:put({This, 'rotationAnimationInterfaceArray_pGDThreedBehavior'}, RotationAnimationInterfaceArray).

% throws Exception
reset(This, GameLayer, GdObject) ->
        'GDTwodBehavior':reset(This, GameLayer, GdObject),
        erlang:put({This, 'rotationRemainderZ_pGDThreedBehavior'}, 0.0).

updateRotation(This, GameLayer, TimeDelta) when is_integer(TimeDelta) ->
        'GDTwodBehavior':updateRotation(This, GameLayer, TimeDelta),
        GdObject = erlang:get({GameLayer, gdObject}),
        NewPortion = (((erlang:get({GdObject, rotationZP}) * TimeDelta) / 1000.0)),
        erlang:put({This, 'rotationRemainderZ_pGDThreedBehavior'}, (erlang:get({This, 'rotationRemainderZ_pGDThreedBehavior'}) + NewPortion)),
        AngleAdjustment = trunc(erlang:get({This, 'rotationRemainderZ_pGDThreedBehavior'})),
        case (AngleAdjustment =/= 0) of
            true ->
            erlang:put({GdObject, angleP}, trunc(((erlang:get({GdObject, angleP}) + AngleAdjustment)))),
            (erlang:get({This, '$class'})):setRotationZ(This, GdObject, AngleAdjustment),
            erlang:put({This, 'rotationRemainderZ_pGDThreedBehavior'}, (erlang:get({This, 'rotationRemainderZ_pGDThreedBehavior'}) - float(AngleAdjustment)));
            false ->
            ok
        end;
updateRotation(This, Argument1, Argument2) ->
    'GDTwodBehavior':updateRotation(This, Argument1, Argument2).

setRotationZ(This, GdObject, AngleAdjustment) when is_integer(AngleAdjustment) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66526'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66526'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66526', value}, {local, ?MODULE, 'N66526', value}]] end,
        try
        RotationAnimation = array:get(erlang:get({GdObject, animation}), erlang:get({This, 'rotationAnimationInterfaceArray_pGDThreedBehavior'})),
        case (AngleAdjustment > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66526', value}, AngleAdjustment),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66526', value}) > 0) of true ->
                (erlang:get({RotationAnimation, '$class'})):nextRotationZ(RotationAnimation),
                erlang:put({local, ?MODULE, 'N66526', value}, erlang:get({local, ?MODULE, 'N66526', value}) - 1),
                Loop();
            false -> ok end end)();
            false ->
            erlang:put({local, ?MODULE, 'N66526', value}, AngleAdjustment),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66526', value}) < 0) of true ->
                (erlang:get({RotationAnimation, '$class'})):previousRotationZ(RotationAnimation),
                erlang:put({local, ?MODULE, 'N66526', value}, erlang:get({local, ?MODULE, 'N66526', value}) + 1),
                Loop();
            false -> ok end end)()
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66526'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
setRotationZ(This, Argument1, Argument2) ->
    'GDTwodBehavior':setRotationZ(This, Argument1, Argument2).

