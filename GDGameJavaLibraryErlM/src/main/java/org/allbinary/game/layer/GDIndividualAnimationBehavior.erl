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
-allbinary_rc(1).
-allbinary_super(['GDAnimationBehaviorBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDAnimationBehaviorBase', Function, Arguments).

static_init() ->
    allbinary_java:rput({?MODULE, instance}, 'GDIndividualAnimationBehavior':new()),
    ok.

init_fields(This) ->
    ok.

'$fields'() -> [].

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

hasAnimationEnded(Current) ->
        try
        case ((not (erlang:get({Current, '$class'})):isLastFrame(Current)) orelse (not allbinary_java:instance_of((erlang:get({Current, '$class'})):getAnimationBehavior(Current), 'IndexedAnimationBehavior'))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Behavior = (erlang:get({Current, '$class'})):getAnimationBehavior(Current),
        ((erlang:get({Behavior, loopTotal}) >= 0) andalso (erlang:get({Behavior, elapsedTime}) >= erlang:get({Behavior, frameDelayTime})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

animate(This, GdObject, InitIndexedAnimationInterfaceArray, TimeDelta) when (is_tuple(InitIndexedAnimationInterfaceArray) orelse InitIndexedAnimationInterfaceArray =:= undefined), is_integer(TimeDelta) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66079'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66079'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66079', steps}]] end,
        try
        try
        try
            case ((TimeDelta =< 0) orelse (erlang:get({GdObject, timeScale}) =:= 0)) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            IndexedAnimation = array:get(erlang:get({GdObject, animation}), InitIndexedAnimationInterfaceArray),
            Expected = (erlang:get({GdObject, '$class'})):animationFrameCount(GdObject),
            case ((Expected > 0) andalso (Expected =/= (erlang:get({IndexedAnimation, '$class'})):getSize(IndexedAnimation))) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            Timing = (erlang:get({IndexedAnimation, '$class'})):getAnimationBehavior(IndexedAnimation),
            Forward = (erlang:get({GdObject, timeScale}) > 0),
            Looping = (erlang:get({Timing, loopTotal}) < 0),
            Delay = allbinary_java:handout({Timing, frameDelayTime}),
            ScaledDelta = erlang:round((TimeDelta * erlang:abs(float(allbinary_java:handout({GdObject, timeScale}))))),
            Elapsed = (erlang:min(allbinary_java:handout({Timing, elapsedTime}), ((('Long':'MAX_VALUE'() - ScaledDelta) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) + ScaledDelta),
            erlang:put({local, ?MODULE, 'N66079', steps}, case (Delay > 0) of true -> (((Elapsed div Delay) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000); false -> 1 end),
            allbinary_java:took({Timing, elapsedTime}, case (Delay > 0) of true -> (Elapsed rem Delay); false -> 0 end),
            Size = (erlang:get({IndexedAnimation, '$class'})):getSize(IndexedAnimation),
            case (Looping andalso (Size > 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N66079', steps}, (erlang:get({local, ?MODULE, 'N66079', steps}) rem Size));
                false ->
                erlang:put({local, ?MODULE, 'N66079', steps}, erlang:min(erlang:get({local, ?MODULE, 'N66079', steps}), erlang:max(1, Size)))
            end,
            try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66079', steps}) > 0) of true ->
                case (((not Looping) andalso Forward) andalso (erlang:get({IndexedAnimation, '$class'})):isLastFrame(IndexedAnimation)) of
                    true ->
                    allbinary_java:rput({Timing, elapsedTime}, Delay),
                    throw('$break');
                    false -> ok
                end,
                case Forward of
                    true ->
                    (erlang:get({IndexedAnimation, '$class'})):nextFrame(IndexedAnimation);
                    false ->
                    (erlang:get({IndexedAnimation, '$class'})):previousFrame(IndexedAnimation)
                end,
                erlang:put({local, ?MODULE, 'N66079', steps}, ((erlang:get({local, ?MODULE, 'N66079', steps}) - 1 + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)),
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end
        catch Class_N66087:Exception_N66087:Stack_N66087 when Exception_N66087 =/= '$break', Exception_N66087 =/= '$continue', (not is_tuple(Exception_N66087) orelse (element(1, Exception_N66087) =/= '$return' andalso element(1, Exception_N66087) =/= '$break' andalso element(1, Exception_N66087) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N66087, [['Exception']]) of
            1 -> E = Exception_N66087,
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67375) -> (erlang:get({Target_N67375, '$class'})):put(Target_N67375, allbinary_java:handout({CommonStrings, 'EXCEPTION'}), This, "animate", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N66087, Exception_N66087, Stack_N66087) end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66079'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
animate(This, Argument1, Argument2, Argument3) ->
    'GDAnimationBehaviorBase':animate(This, Argument1, Argument2, Argument3).

