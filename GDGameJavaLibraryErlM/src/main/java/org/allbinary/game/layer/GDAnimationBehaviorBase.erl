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
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.game.layout.GDObject
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil

-module('GDAnimationBehaviorBase').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, instance}, 'GDAnimationBehaviorBase':new()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,logUtil}, 'LogUtil':getInstance()),
    ok.

'$fields'() -> [logUtil].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDAnimationBehaviorBase', instance)).

init(This, GdObject, AnimationInterfaceFactoryInterfaceArray) when (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65915'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65915'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65915', initIndexedAnimationInterfaceArray}]] end,
        try
        Size = array:size(AnimationInterfaceFactoryInterfaceArray),
        erlang:put({local, ?MODULE, 'N65915', initIndexedAnimationInterfaceArray}, array:new(Size, {default, undefined})),
        lists:foreach(fun(Index) ->
            try
                erlang:put({local, ?MODULE, 'N65915', initIndexedAnimationInterfaceArray}, allbinary_java:rc_set(Index, (fun(Target_N66081) -> (erlang:get({Target_N66081, '$class'})):getInstance(Target_N66081, (erlang:get({GdObject, '$class'})):hashCode(GdObject)) end)(array:get(Index, AnimationInterfaceFactoryInterfaceArray)), erlang:get({local, ?MODULE, 'N65915', initIndexedAnimationInterfaceArray})))
            catch Class_N66043:Exception_N66043:Stack_N66043 when Exception_N66043 =/= '$break', Exception_N66043 =/= '$continue', (not is_tuple(Exception_N66043) orelse (element(1, Exception_N66043) =/= '$return' andalso element(1, Exception_N66043) =/= '$break' andalso element(1, Exception_N66043) =/= '$continue')) ->
                case allbinary_java:catch_index(Exception_N66043, [['Exception']]) of
                1 -> E = Exception_N66043,
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N66208) -> (erlang:get({Target_N66208, '$class'})):put(Target_N66208, (fun(Target_N66228) -> (erlang:get({Target_N66228, '$class'})):toString(Target_N66228) end)((fun(Target_N66235) -> (erlang:get({Target_N66235, '$class'})):appendint(Target_N66235, Index) end)((fun(Target_N66242) -> (erlang:get({Target_N66242, '$class'})):append(Target_N66242, " index: ") end)((fun(Target_N66249) -> (erlang:get({Target_N66249, '$class'})):append(Target_N66249, (fun(Target_N66270) -> (erlang:get({Target_N66270, '$class'})):toString(Target_N66270) end)(array:get(Index, AnimationInterfaceFactoryInterfaceArray))) end)('StringMaker':new())))), This, allbinary_java:handout({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil})),
                (fun(Target_N66354) -> (erlang:get({Target_N66354, '$class'})):put(Target_N66354, (erlang:get({GdObject, '$class'})):toString(GdObject), This, allbinary_java:handout({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
                _ -> erlang:raise(Class_N66043, Exception_N66043, Stack_N66043) end
            end
        end, allbinary_java:seq(0, Size - 1)),
        allbinary_java:handout({local, ?MODULE, 'N65915', initIndexedAnimationInterfaceArray})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65915'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

setAnimationArray(This, RotationAnimationInterfaceArray) when (is_tuple(RotationAnimationInterfaceArray) orelse RotationAnimationInterfaceArray =:= undefined) ->
        ok.

hasFocus(This) ->
        false.

setFocus(This, Focused) when is_boolean(Focused) ->
        ok.

add(This, GameLayer) ->
        ok.

% throws Exception
set(This, GameLayer, GdObject) ->
        ok.

setRotation(This, GameLayer, AngleAdjustment) when is_integer(AngleAdjustment) ->
        ok.

animate(This, GdObject, InitIndexedAnimationInterfaceArray, TimeDelta) when (is_tuple(InitIndexedAnimationInterfaceArray) orelse InitIndexedAnimationInterfaceArray =:= undefined), is_integer(TimeDelta) ->
        ok.

toString(This, GdObject, StringBuffer) ->
        ok.

