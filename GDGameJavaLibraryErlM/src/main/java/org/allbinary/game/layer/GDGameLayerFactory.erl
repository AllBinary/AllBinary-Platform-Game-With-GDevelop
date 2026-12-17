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
% package org.allbinary.game.layer
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.view.ViewPosition

-module('GDGameLayerFactory').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, behaviorList, undefined),
    allbinary_java:init_field(This, groupInterface, undefined),
    allbinary_java:init_field(This, animationInterfaceFactoryInterfaceArray, undefined),
    allbinary_java:init_field(This, proceduralAnimationInterfaceFactoryInterfaceArray, undefined),
    allbinary_java:init_field(This, layerInfo, undefined),
    allbinary_java:init_field(This, rectangleArrayOfArrays, undefined),
    allbinary_java:init_field(This, animationBehaviorFactory, undefined),
    allbinary_java:init_field(This, gameLayerList, undefined),
    allbinary_java:init_field(This, gameLayerDestroyedList, undefined),
    allbinary_java:init_field(This, resetAnimationBehavior, false),
    ok.


new(GameLayerList, GameLayerDestroyedList, GroupInterface, BehaviorList, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, AnimationBehaviorFactory, ResetAnimationBehavior) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(ProceduralAnimationInterfaceFactoryInterfaceArray) orelse ProceduralAnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(RectangleArrayOfArrays) orelse RectangleArrayOfArrays =:= undefined), is_boolean(ResetAnimationBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameLayerList, GameLayerDestroyedList, GroupInterface, BehaviorList, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, AnimationBehaviorFactory, ResetAnimationBehavior),
    This.

'$init'(This, GameLayerList, GameLayerDestroyedList, GroupInterface, BehaviorList, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, AnimationBehaviorFactory, ResetAnimationBehavior) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(ProceduralAnimationInterfaceFactoryInterfaceArray) orelse ProceduralAnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(RectangleArrayOfArrays) orelse RectangleArrayOfArrays =:= undefined), is_boolean(ResetAnimationBehavior) ->
    init_fields(This),
        erlang:put({This, groupInterface}, GroupInterface),
        erlang:put({This, behaviorList}, BehaviorList),
        erlang:put({This, animationInterfaceFactoryInterfaceArray}, AnimationInterfaceFactoryInterfaceArray),
        erlang:put({This, proceduralAnimationInterfaceFactoryInterfaceArray}, ProceduralAnimationInterfaceFactoryInterfaceArray),
        erlang:put({This, layerInfo}, LayerInfo),
        erlang:put({This, rectangleArrayOfArrays}, RectangleArrayOfArrays),
        erlang:put({This, animationBehaviorFactory}, AnimationBehaviorFactory),
        erlang:put({This, gameLayerList}, GameLayerList),
        erlang:put({This, gameLayerDestroyedList}, GameLayerDestroyedList),
        erlang:put({This, resetAnimationBehavior}, ResetAnimationBehavior).

% throws Exception
create(This, LayoutIndex, Name, GdObject, ScaleX, ScaleY, CollidableBehavior) when is_integer(LayoutIndex), (is_list(Name) orelse Name =:= undefined), is_number(ScaleX), is_number(ScaleY) ->
        case (not lists:prefix(erlang:get({GdObject, name}), Name)) of
            true ->
            AnimationName = case (array:size(erlang:get({This, animationInterfaceFactoryInterfaceArray})) > 0) of true -> (fun(Target_N67115) -> (erlang:get({Target_N67115, '$class'})):toString(Target_N67115) end)(array:get(0, erlang:get({This, animationInterfaceFactoryInterfaceArray}))); false -> "empty" end,
            (fun(Target_N67162) -> (erlang:get({Target_N67162, '$class'})):put(Target_N67162, (fun(Target_N67182) -> (erlang:get({Target_N67182, '$class'})):toString(Target_N67182) end)((fun(Target_N67189) -> (erlang:get({Target_N67189, '$class'})):append(Target_N67189, AnimationName) end)((fun(Target_N67196) -> (erlang:get({Target_N67196, '$class'})):append(Target_N67196, " animationInterfaceFactoryInterfaceArray[0]: ") end)((fun(Target_N67203) -> (erlang:get({Target_N67203, '$class'})):appendint(Target_N67203, array:size(erlang:get({This, animationInterfaceFactoryInterfaceArray}))) end)((fun(Target_N67210) -> (erlang:get({Target_N67210, '$class'})):append(Target_N67210, " animationInterfaceFactoryInterfaceArray size: ") end)((fun(Target_N67217) -> (erlang:get({Target_N67217, '$class'})):append(Target_N67217, erlang:get({GdObject, name})) end)((fun(Target_N67224) -> (erlang:get({Target_N67224, '$class'})):append(Target_N67224, " GDObject name: ") end)((fun(Target_N67231) -> (erlang:get({Target_N67231, '$class'})):append(Target_N67231, Name) end)('StringMaker':new())))))))), This, "create", {'Exception'}) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Rectangle = 'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), trunc((((fun(Target_N67433) -> (erlang:get({Target_N67433, '$class'})):getWidth(Target_N67433) end)(erlang:get({This, layerInfo})) * ScaleX))), trunc((((fun(Target_N67477) -> (erlang:get({Target_N67477, '$class'})):getHeight(Target_N67477) end)(erlang:get({This, layerInfo})) * ScaleY)))),
        (erlang:get({GdObject, '$class'})):updateScale(GdObject, ScaleX, ScaleY),
        GameLayer = 'GDGameLayer':new((fun(Target_N67600) -> (erlang:get({Target_N67600, '$class'})):getInstance(Target_N67600, 0) end)('NullAnimationFactory':getFactoryInstance()), erlang:get({This, gameLayerList}), erlang:get({This, gameLayerDestroyedList}), erlang:get({This, behaviorList}), 'VelocityProperties':new(9600, 9600), erlang:get(allbinary_java:static_key('RemoteInfo', 'REMOTE_INFO')), erlang:get({This, groupInterface}), Name, erlang:get({This, animationInterfaceFactoryInterfaceArray}), erlang:get({This, proceduralAnimationInterfaceFactoryInterfaceArray}), Rectangle, erlang:get({This, rectangleArrayOfArrays}), 'ViewPosition':getInstanceD(), GdObject, (fun(Target_N67787) -> (erlang:get({Target_N67787, '$class'})):create(Target_N67787) end)(erlang:get({This, animationBehaviorFactory})), erlang:get({This, resetAnimationBehavior})),
        GameLayer.

