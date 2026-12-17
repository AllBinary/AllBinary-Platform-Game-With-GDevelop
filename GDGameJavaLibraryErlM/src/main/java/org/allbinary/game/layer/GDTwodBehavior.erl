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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker

-module('GDTwodBehavior').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, 'animationBehavior_pGDTwodBehavior', undefined),
    allbinary_java:init_field(This, 'rotationRemainder_pGDTwodBehavior', 0.0),
    ok.


new(AnimationBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationBehavior),
    This.

'$init'(This, AnimationBehavior) ->
    init_fields(This),
        erlang:put({This, 'animationBehavior_pGDTwodBehavior'}, AnimationBehavior).

process(This, GdObject, RotationAnimation) ->
        ok.

% throws Exception
reset(This, GameLayer, GdObject) ->
        erlang:put({This, 'rotationRemainder_pGDTwodBehavior'}, 0.0),
        (fun(Target_N65955) -> (erlang:get({Target_N65955, '$class'})):set(Target_N65955, GameLayer, GdObject) end)(erlang:get({This, 'animationBehavior_pGDTwodBehavior'})).

updateRotation(This, GameLayer, TimeDelta) when is_integer(TimeDelta) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66073'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66073'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66073', adjustedAngle2}]] end,
        try
        GdObject = erlang:get({GameLayer, gdObject}),
        NewPortion = (((erlang:get({GdObject, rotationP}) * TimeDelta) / 1000.0)),
        erlang:put({This, 'rotationRemainder_pGDTwodBehavior'}, (erlang:get({This, 'rotationRemainder_pGDTwodBehavior'}) + NewPortion)),
        AngleAdjustment = trunc(erlang:get({This, 'rotationRemainder_pGDTwodBehavior'})),
        case (AngleAdjustment =/= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66073', adjustedAngle2}, (erlang:get({GdObject, angleP}) + AngleAdjustment)),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66073', adjustedAngle2}) > 359) of true ->
                erlang:put({local, ?MODULE, 'N66073', adjustedAngle2}, (erlang:get({local, ?MODULE, 'N66073', adjustedAngle2}) - 360)),
                Loop();
            false -> ok end end)(),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66073', adjustedAngle2}) < 0) of true ->
                erlang:put({local, ?MODULE, 'N66073', adjustedAngle2}, (erlang:get({local, ?MODULE, 'N66073', adjustedAngle2}) + 360)),
                Loop();
            false -> ok end end)(),
            (erlang:get({GdObject, '$class'})):setAngle(GdObject, erlang:get({local, ?MODULE, 'N66073', adjustedAngle2})),
            erlang:put({GdObject, angleP}, erlang:get({local, ?MODULE, 'N66073', adjustedAngle2})),
            (fun(Target_N66577) -> (erlang:get({Target_N66577, '$class'})):setRotation(Target_N66577, GameLayer, AngleAdjustment) end)((erlang:get({This, '$class'})):getAnimationBehavior(This)),
            erlang:put({This, 'rotationRemainder_pGDTwodBehavior'}, (erlang:get({This, 'rotationRemainder_pGDTwodBehavior'}) - float(AngleAdjustment)));
            false ->
            ok
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66073'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

getAnimationBehavior(This) ->
        erlang:get({This, 'animationBehavior_pGDTwodBehavior'}).

