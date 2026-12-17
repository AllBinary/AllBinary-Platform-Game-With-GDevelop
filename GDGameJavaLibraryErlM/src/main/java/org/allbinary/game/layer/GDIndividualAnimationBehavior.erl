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
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.IndexedAnimationBehavior
% import org.allbinary.game.layout.GDObject
% import org.allbinary.string.CommonStrings

-module('GDIndividualAnimationBehavior').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDAnimationBehaviorBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDAnimationBehaviorBase', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDIndividualAnimationBehavior':new()),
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
    'GDAnimationBehaviorBase':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDIndividualAnimationBehavior', instance)).

animate(This, GdObject, InitIndexedAnimationInterfaceArray, TimeDelta) when (is_tuple(InitIndexedAnimationInterfaceArray) orelse InitIndexedAnimationInterfaceArray =:= undefined), is_integer(TimeDelta) ->
        try
            IndexedAnimation = array:get(erlang:get({GdObject, animation}), InitIndexedAnimationInterfaceArray),
            IndexedAnimationBehavior = (erlang:get({IndexedAnimation, '$class'})):getAnimationBehavior(IndexedAnimation),
            case ((erlang:get({IndexedAnimationBehavior, loopTotal}) < 0) orelse (not (erlang:get({IndexedAnimation, '$class'})):isLastFrame(IndexedAnimation))) of
                true ->
                erlang:put({IndexedAnimationBehavior, elapsedTime}, (erlang:get({IndexedAnimationBehavior, elapsedTime}) + TimeDelta)),
                case (erlang:get({IndexedAnimationBehavior, elapsedTime}) > (allbinary_java:divide(erlang:get({IndexedAnimationBehavior, frameDelayTime}), erlang:abs(erlang:get({GdObject, timeScale}))))) of
                    true ->
                    erlang:put({IndexedAnimationBehavior, elapsedTime}, 0),
                    case (erlang:get({GdObject, timeScale}) > 0) of
                        true ->
                        (erlang:get({IndexedAnimation, '$class'})):nextFrame(IndexedAnimation);
                        false ->
                        (erlang:get({IndexedAnimation, '$class'})):previousFrame(IndexedAnimation)
                    end;
                    false -> ok
                end;
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66331) -> (erlang:get({Target_N66331, '$class'})):put(Target_N66331, erlang:get({CommonStrings, 'EXCEPTION'}), This, "animate", E) end)(erlang:get({This, logUtil}))
        end;
animate(This, Argument1, Argument2, Argument3) ->
    'GDAnimationBehaviorBase':animate(This, Argument1, Argument2, Argument3).

