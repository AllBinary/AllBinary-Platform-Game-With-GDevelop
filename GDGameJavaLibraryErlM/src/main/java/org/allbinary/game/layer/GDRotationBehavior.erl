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
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GraphicsStrings
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.math.FrameUtil

-module('GDRotationBehavior').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDAnimationBehaviorBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDAnimationBehaviorBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, frameUtil}, 'FrameUtil':getInstance()),
    erlang:put({This, rotationAnimationInterfaceArrayP}, erlang:get({'NullRotationAnimationFactory':getFactoryInstance(), 'NULL_ROTATION_ANIMATION_ARRAY'})),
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


init(This, GdObject, AnimationInterfaceFactoryInterfaceArray) when (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65942'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65942'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65942', initIndexedAnimationInterfaceArray}]] end,
        try
        Size = array:size(AnimationInterfaceFactoryInterfaceArray),
        erlang:put({local, ?MODULE, 'N65942', initIndexedAnimationInterfaceArray}, array:new(Size, {default, undefined})),
        lists:foreach(fun(Index) ->
            try
                erlang:put({local, ?MODULE, 'N65942', initIndexedAnimationInterfaceArray}, array:set(Index, (fun(Target_N66108) -> (erlang:get({Target_N66108, '$class'})):getInstance(Target_N66108, 0) end)(array:get(Index, AnimationInterfaceFactoryInterfaceArray)), erlang:get({local, ?MODULE, 'N65942', initIndexedAnimationInterfaceArray})))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N66223) -> (erlang:get({Target_N66223, '$class'})):put(Target_N66223, (fun(Target_N66243) -> (erlang:get({Target_N66243, '$class'})):toString(Target_N66243) end)((fun(Target_N66250) -> (erlang:get({Target_N66250, '$class'})):appendint(Target_N66250, Index) end)((fun(Target_N66257) -> (erlang:get({Target_N66257, '$class'})):append(Target_N66257, " index: ") end)((fun(Target_N66264) -> (erlang:get({Target_N66264, '$class'})):append(Target_N66264, (fun(Target_N66285) -> (erlang:get({Target_N66285, '$class'})):toString(Target_N66285) end)(array:get(Index, AnimationInterfaceFactoryInterfaceArray))) end)('StringMaker':new())))), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil})),
                (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):put(Target_N66369, (erlang:get({GdObject, '$class'})):toString(GdObject), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:put({This, rotationAnimationInterfaceArrayP}, erlang:get({local, ?MODULE, 'N65942', initIndexedAnimationInterfaceArray})),
        erlang:get({local, ?MODULE, 'N65942', initIndexedAnimationInterfaceArray})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65942'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
init(This, Argument1, Argument2) ->
    'GDAnimationBehaviorBase':init(This, Argument1, Argument2).

setAnimationArray(This, RotationAnimationInterfaceArray) when (is_tuple(RotationAnimationInterfaceArray) orelse RotationAnimationInterfaceArray =:= undefined) ->
        erlang:put({This, rotationAnimationInterfaceArrayP}, RotationAnimationInterfaceArray);
setAnimationArray(This, Argument1) ->
    'GDAnimationBehaviorBase':setAnimationArray(This, Argument1).

getRotationAnimationInterfaceArray(This) ->
        erlang:get({This, rotationAnimationInterfaceArrayP}).

% throws Exception
set(This, GameLayer, GdObject) ->
        Size = array:size(erlang:get({This, rotationAnimationInterfaceArrayP})),
        lists:foreach(fun(Index) ->
            (fun(Target_N66888) -> (erlang:get({Target_N66888, '$class'})):setFrame(Target_N66888, (fun(Target_N66920) -> (erlang:get({Target_N66920, '$class'})):getFrameForAngle(Target_N66920, 0, 1) end)(erlang:get({This, frameUtil}))) end)(array:get(Index, erlang:get({This, rotationAnimationInterfaceArrayP})))
        end, allbinary_java:seq(0, Size - 1)).

setRotation(This, GameLayer, AngleAdjustment) when is_integer(AngleAdjustment) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67117'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67117'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67117', rotationAnimation}, {local, ?MODULE, 'N67117', value}, {local, ?MODULE, 'N67117', value}]] end,
        try
        GdObject = erlang:get({GameLayer, gdObject}),
        erlang:put({local, ?MODULE, 'N67117', rotationAnimation}, undefined),
        erlang:put({local, ?MODULE, 'N67117', rotationAnimation}, array:get(erlang:get({GdObject, animation}), erlang:get({This, rotationAnimationInterfaceArrayP}))),
        case (AngleAdjustment > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67117', value}, AngleAdjustment),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67117', value}) > 0) of true ->
                (fun(Target_N67424) -> (erlang:get({Target_N67424, '$class'})):nextRotation(Target_N67424) end)(erlang:get({local, ?MODULE, 'N67117', rotationAnimation})),
                erlang:put({local, ?MODULE, 'N67117', value}, erlang:get({local, ?MODULE, 'N67117', value}) - 1),
                Loop();
            false -> ok end end)();
            false ->
            erlang:put({local, ?MODULE, 'N67117', value}, AngleAdjustment),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67117', value}) < 0) of true ->
                (fun(Target_N67321) -> (erlang:get({Target_N67321, '$class'})):previousRotation(Target_N67321) end)(erlang:get({local, ?MODULE, 'N67117', rotationAnimation})),
                erlang:put({local, ?MODULE, 'N67117', value}, erlang:get({local, ?MODULE, 'N67117', value}) + 1),
                Loop();
            false -> ok end end)()
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67117'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
setRotation(This, Argument1, Argument2) ->
    'GDAnimationBehaviorBase':setRotation(This, Argument1, Argument2).

toString(This, GdObject, StringBuffer) ->
        RotationAnimation = array:get(erlang:get({GdObject, animation}), erlang:get({This, rotationAnimationInterfaceArrayP})),
        (fun(Target_N67632) -> (erlang:get({Target_N67632, '$class'})):appendint(Target_N67632, trunc((fun(Target_N67684) -> (erlang:get({Target_N67684, '$class'})):getAngle(Target_N67684) end)((erlang:get({RotationAnimation, '$class'})):getAngleInfoP(RotationAnimation)))) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'GraphicsStrings':getInstance(), 'ANGLE'}))).

