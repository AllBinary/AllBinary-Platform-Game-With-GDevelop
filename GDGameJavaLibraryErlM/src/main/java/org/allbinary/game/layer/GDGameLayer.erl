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
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.NullGraphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.NullIndexedAnimationFactory
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.animation.text.AnimationTextChangeListener
% import org.allbinary.canvas.Processor
% import org.allbinary.game.combat.CombatBaseBehavior
% import org.allbinary.game.combat.damage.DamageableBaseBehavior
% import org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.game.physics.velocity.DragVelocityBehavior
% import org.allbinary.game.physics.velocity.VelocityBehaviorBase
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.math.ScaleFactorFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.FrameUtil
% import org.allbinary.media.ScaleProperties
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.view.ViewPosition
% import org.allbinary.view.ViewPositionBase
% import org.allbinary.animation.text.TextInterface
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.game.layer.ResetAnimationBehavior
% import org.allbinary.game.layer.GDTwodBehavior
% import org.allbinary.game.layer.ScalableBaseProcessor
% import org.allbinary.game.layer.GDGameLayer.MoveProcessor
% import org.allbinary.game.layer.GDGameLayer.GDTextChangeListener
% import org.allbinary.game.layer.GDThreedBehavior
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDGameLayer.MoveAndUpdateProcessor
% import org.allbinary.game.layer.ResetRotationAnimationBehavior
% import org.allbinary.game.layer.ScalableProcessor

-module('GDGameLayer').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MultiPlayerGameLayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MultiPlayerGameLayer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'HACK_ANIMATION_NAME'}, "ttack"),
    ok.

init_fields(This) ->
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, frameUtil}, 'FrameUtil':getInstance()),
    erlang:put({This, 'scaleFactorFactory_pGDGameLayer'}, 'ScaleFactorFactory':getInstance()),
    erlang:put({This, 'SCALE_FACTOR'}, erlang:get({erlang:get({This, 'scaleFactorFactory_pGDGameLayer'}), 'DEFAULT_SCALE_FACTOR'})),
    erlang:put({This, 'SCALE_FACTOR2'}, (erlang:get({This, 'SCALE_FACTOR'}) * 2)),
    erlang:put({This, quarterWidth}, ((((erlang:get({This, '$class'})):getHalfWidth(This) bsr 1)) - 1)),
    erlang:put({This, quarterHeight}, ((((erlang:get({This, '$class'})):getHalfHeight(This) bsr 1)) - 1)),
    allbinary_java:init_field(This, combatBaseBehaviorP, undefined),
    allbinary_java:init_field(This, initIndexedAnimationInterfaceArrayP, undefined),
    erlang:put({This, indexedAnimationInterfaceArrayP}, erlang:get(allbinary_java:static_key('NullIndexedAnimationFactory', 'NULL_INDEXED_ANIMATION_ARRAY'))),
    allbinary_java:init_field(This, 'resetAnimationBehavior_pGDGameLayer', undefined),
    allbinary_java:init_field(This, velocityInterface, undefined),
    allbinary_java:init_field(This, realX, 0),
    allbinary_java:init_field(This, realY, 0),
    allbinary_java:init_field(This, 'dimensionalBehavior_pGDGameLayer', undefined),
    allbinary_java:init_field(This, gameLayerList, undefined),
    allbinary_java:init_field(This, gameLayerDestroyedList, undefined),
    allbinary_java:init_field(This, behaviorList, undefined),
    allbinary_java:init_field(This, rectangleArrayOfArrays, undefined),
    erlang:put({This, linkedGDGameLayerList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, gdObject, undefined),
    allbinary_java:init_field(This, primitiveDrawing, undefined),
    erlang:put({This, scalableProcessor}, 'ScalableBaseProcessor':getInstance()),
    erlang:put({This, moveProcessor}, 'MoveProcessor':new(This, This)),
    erlang:put({This, processor}, erlang:get({This, moveProcessor})),
    erlang:put({This, velocityBehavior}, erlang:get(allbinary_java:static_key('DragVelocityBehavior', instance))),
    erlang:put({This, 'textChangeListener_pGDGameLayer'}, 'GDTextChangeListener':new(This, This)),
    ok.


new(PrimitiveDrawing, GameLayerList, GameLayerDestroyedList, BehaviorList, VelocityInterface, RemoteInfo, GroupInterface, GdName, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, ViewPosition, GdObject, AnimationBehavior, RotationAdjustment) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(GdName) orelse GdName =:= undefined), (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(ProceduralAnimationInterfaceFactoryInterfaceArray) orelse ProceduralAnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(RectangleArrayOfArrays) orelse RectangleArrayOfArrays =:= undefined), is_boolean(RotationAdjustment) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PrimitiveDrawing, GameLayerList, GameLayerDestroyedList, BehaviorList, VelocityInterface, RemoteInfo, GroupInterface, GdName, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, ViewPosition, GdObject, AnimationBehavior, RotationAdjustment),
    This.

'$init'(This, PrimitiveDrawing, GameLayerList, GameLayerDestroyedList, BehaviorList, VelocityInterface, RemoteInfo, GroupInterface, GdName, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, ViewPosition, GdObject, AnimationBehavior, RotationAdjustment) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(GdName) orelse GdName =:= undefined), (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(ProceduralAnimationInterfaceFactoryInterfaceArray) orelse ProceduralAnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(RectangleArrayOfArrays) orelse RectangleArrayOfArrays =:= undefined), is_boolean(RotationAdjustment) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68007'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68007'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68007', dimensionalBehavior}, {local, ?MODULE, 'N68007', animationInterfaceFactoryInterfaceArray}]] end,
        try
        erlang:put({local, ?MODULE, 'N68007', animationInterfaceFactoryInterfaceArray}, AnimationInterfaceFactoryInterfaceArray),
        'MultiPlayerGameLayer':'$init'(This, RemoteInfo, GroupInterface, GdName, LayerInfo, ViewPosition),
        init_fields(This),
        erlang:put({This, primitiveDrawing}, PrimitiveDrawing),
        erlang:put({This, gameLayerList}, GameLayerList),
        erlang:put({This, gameLayerDestroyedList}, GameLayerDestroyedList),
        erlang:put({This, behaviorList}, BehaviorList),
        erlang:put({This, gdObject}, GdObject),
        erlang:put({This, velocityInterface}, VelocityInterface),
        (erlang:get({This, '$class'})):initPositionXYZ(This, erlang:get({erlang:get({This, gdObject}), xP}), erlang:get({erlang:get({This, gdObject}), yP}), erlang:get({erlang:get({This, gdObject}), zOrder})),
        (erlang:get({This, '$class'})):initPosition(This),
        Size = array:size(erlang:get({local, ?MODULE, 'N68007', animationInterfaceFactoryInterfaceArray})),
        lists:foreach(fun(Index) ->
            AnimationName = (fun(Target_N68409) -> (erlang:get({Target_N68409, '$class'})):getAnimationFromIndex(Target_N68409, Index) end)(erlang:get({This, gdObject})),
            ScaleProperties = 'ScaleProperties':new(),
            erlang:put({ScaleProperties, scaleX}, (erlang:get({erlang:get({This, gdObject}), initScaleX}) * erlang:get({erlang:get({This, gdObject}), customScale}))),
            erlang:put({ScaleProperties, scaleY}, (erlang:get({erlang:get({This, gdObject}), initScaleY}) * erlang:get({erlang:get({This, gdObject}), customScale}))),
            erlang:put({ScaleProperties, scaleWidth}, (fun(Target_N68660) -> (erlang:get({Target_N68660, '$class'})):'Width'(Target_N68660, erlang:get(allbinary_java:static_key('NullGraphics', 'NULL_GRAPHICS'))) end)(erlang:get({This, gdObject}))),
            erlang:put({ScaleProperties, scaleHeight}, (fun(Target_N68723) -> (erlang:get({Target_N68723, '$class'})):'Height'(Target_N68723, erlang:get(allbinary_java:static_key('NullGraphics', 'NULL_GRAPHICS'))) end)(erlang:get({This, gdObject}))),
            case ((AnimationName =/= erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) andalso (allbinary_java:index_of(AnimationName, erlang:get(allbinary_java:static_key('GDGameLayer', 'HACK_ANIMATION_NAME'))) >= 0)) of
                true ->
                erlang:put({ScaleProperties, shouldScale}, true);
                false -> ok
            end,
            (fun(Target_N68892) -> (erlang:get({Target_N68892, '$class'})):setInitialScale(Target_N68892, ScaleProperties) end)(array:get(Index, erlang:get({local, ?MODULE, 'N68007', animationInterfaceFactoryInterfaceArray})))
        end, allbinary_java:seq(0, Size - 1)),
        erlang:put({This, initIndexedAnimationInterfaceArrayP}, begin erlang:erase({'$out_array', 'init', 2, 2}), erlang:put({'$out_array_taking', 'init', 2, 2}, true), OutArrayCall_N69016 = (erlang:get({AnimationBehavior, '$class'})):init(AnimationBehavior, erlang:get({This, gdObject}), erlang:get({local, ?MODULE, 'N68007', animationInterfaceFactoryInterfaceArray})), erlang:erase({'$out_array_taking', 'init', 2, 2}), case erlang:erase({'$out_array', 'init', 2, 2}) of undefined -> ok; OutArray_N69044 -> erlang:put({local, ?MODULE, 'N68007', animationInterfaceFactoryInterfaceArray}, OutArray_N69044) end, OutArrayCall_N69016 end),
        (erlang:get({This, '$class'})):setIndexedAnimationInterfaceArray(This, erlang:get({This, initIndexedAnimationInterfaceArrayP})),
        case (((fun(Target_N69096) -> (erlang:get({Target_N69096, '$class'})):getSize(Target_N69096) end)(array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP}))) >= 90) andalso RotationAdjustment) of
            true ->
            erlang:put({This, 'resetAnimationBehavior_pGDGameLayer'}, 'ResetRotationAnimationBehavior':getInstance());
            false ->
            erlang:put({This, 'resetAnimationBehavior_pGDGameLayer'}, 'ResetAnimationBehavior':getInstance())
        end,
        (erlang:get({AnimationBehavior, '$class'})):add(AnimationBehavior, This),
        erlang:put({local, ?MODULE, 'N68007', dimensionalBehavior}, undefined),
        case ((array:size(erlang:get({This, initIndexedAnimationInterfaceArrayP})) > 0) andalso (fun(Target_N69316) -> (erlang:get({Target_N69316, '$class'})):isThreed(Target_N69316) end)(array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP})))) of
            true ->
            erlang:put({local, ?MODULE, 'N68007', dimensionalBehavior}, 'GDThreedBehavior':new(AnimationBehavior, erlang:get({This, initIndexedAnimationInterfaceArrayP})));
            false ->
            erlang:put({local, ?MODULE, 'N68007', dimensionalBehavior}, 'GDTwodBehavior':new(AnimationBehavior))
        end,
        erlang:put({This, 'dimensionalBehavior_pGDGameLayer'}, erlang:get({local, ?MODULE, 'N68007', dimensionalBehavior})),
        erlang:put({This, combatBaseBehaviorP}, 'CombatBaseBehavior':new('DamageableBaseBehavior':getInstance(), 'GDDestroyableSimpleBehavior':new(This))),
        (fun(Target_N69571) -> (erlang:get({Target_N69571, '$class'})):reset(Target_N69571, This, GdObject) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'})),
        erlang:put({This, rectangleArrayOfArrays}, RectangleArrayOfArrays)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68007'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

hasCollisionMask(This) ->
        try
        case (((erlang:get({This, rectangleArrayOfArrays}) =/= undefined) andalso (array:size(erlang:get({This, rectangleArrayOfArrays})) > 0)) andalso (array:size(array:get(0, erlang:get({This, rectangleArrayOfArrays}))) > 0)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
setGDObject(This, GdObject) ->
        Size = array:size(erlang:get({This, initIndexedAnimationInterfaceArrayP})),
        lists:foreach(fun(Index) ->
            (fun(Target_N70294) -> (erlang:get({Target_N70294, '$class'})):setFrame(Target_N70294, (fun(Target_N70326) -> (erlang:get({Target_N70326, '$class'})):getFrameForAngle(Target_N70326, 0, 1) end)(erlang:get({This, frameUtil}))) end)(array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP})))
        end, allbinary_java:seq(0, Size - 1)),
        erlang:put({GdObject, angleP}, erlang:get({erlang:get({This, gdObject}), angleP})),
        begin erlang:erase({'$out_array', 'setAnimationArray', 1, 1}), erlang:put({'$out_array_taking', 'setAnimationArray', 1, 1}, true), OutArrayCall_N70484 = (fun(Target_N70484) -> (erlang:get({Target_N70484, '$class'})):setAnimationArray(Target_N70484, erlang:get({This, initIndexedAnimationInterfaceArrayP})) end)((fun(Target_N70491) -> (erlang:get({Target_N70491, '$class'})):getAnimationBehavior(Target_N70491) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'}))), erlang:erase({'$out_array_taking', 'setAnimationArray', 1, 1}), case erlang:erase({'$out_array', 'setAnimationArray', 1, 1}) of undefined -> ok; OutArray_N70512 -> erlang:put({This, initIndexedAnimationInterfaceArrayP}, OutArray_N70512) end, OutArrayCall_N70484 end,
        (erlang:get({This, '$class'})):setIndexedAnimationInterfaceArray(This, erlang:get({This, initIndexedAnimationInterfaceArrayP})),
        (fun(Target_N70558) -> (erlang:get({Target_N70558, '$class'})):reset(Target_N70558, This, GdObject) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'})),
        erlang:put({This, gdObject}, GdObject),
        (erlang:get({This, '$class'})):initPositionXYZ(This, erlang:get({erlang:get({This, gdObject}), xP}), erlang:get({erlang:get({This, gdObject}), yP}), erlang:get({erlang:get({This, gdObject}), zOrder})),
        (erlang:get({This, '$class'})):initPosition(This),
        (erlang:get({This, '$class'})):setDestroyed(This, false).

% throws Exception
set(This, Gl) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70787'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70787'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70787', openGLSurfaceChangedInterface}]] end,
        try
        Size = array:size(erlang:get({This, initIndexedAnimationInterfaceArrayP})),
        erlang:put({local, ?MODULE, 'N70787', openGLSurfaceChangedInterface}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N70787', openGLSurfaceChangedInterface}, array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
            (fun(Target_N70934) -> (erlang:get({Target_N70934, '$class'})):set(Target_N70934, Gl) end)(erlang:get({local, ?MODULE, 'N70787', openGLSurfaceChangedInterface}))
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70787'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

getVelocityProperties(This) ->
        erlang:get({This, velocityInterface}).

setRotation(This, AngleAdjustment) when is_integer(AngleAdjustment) ->
        (fun(Target_N71154) -> (erlang:get({Target_N71154, '$class'})):setRotation(Target_N71154, This, AngleAdjustment) end)((fun(Target_N71161) -> (erlang:get({Target_N71161, '$class'})):getAnimationBehavior(Target_N71161) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'})));
setRotation(This, Argument1) ->
    'MultiPlayerGameLayer':setRotation(This, Argument1).

getInitIndexedAnimationInterfaceArray(This) ->
        erlang:get({This, initIndexedAnimationInterfaceArrayP}).

setIndexedAnimationInterfaceArray(This, AnimationInterface) when (is_tuple(AnimationInterface) orelse AnimationInterface =:= undefined) ->
        erlang:put({This, indexedAnimationInterfaceArrayP}, AnimationInterface);
setIndexedAnimationInterfaceArray(This, Argument1) ->
    'MultiPlayerGameLayer':setIndexedAnimationInterfaceArray(This, Argument1).

getIndexedAnimationInterfaceArray(This) ->
        erlang:get({This, indexedAnimationInterfaceArrayP}).

getIndexedAnimationInterface(This) ->
        array:get(erlang:get({erlang:get({This, gdObject}), animation}), erlang:get({This, indexedAnimationInterfaceArrayP})).

getCombatBaseBehavior(This) ->
        erlang:get({This, combatBaseBehaviorP}).

% throws Exception
damage(This, Damage, DamageType) when is_integer(Damage), is_integer(DamageType) ->
        (fun(Target_N71549) -> (erlang:get({Target_N71549, '$class'})):damage(Target_N71549, Damage, DamageType) end)((fun(Target_N71556) -> (erlang:get({Target_N71556, '$class'})):getDamageableBaseBehavior(Target_N71556) end)(erlang:get({This, combatBaseBehaviorP})));
damage(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':damage(This, Argument1, Argument2).

% throws Exception
getDamage(This, DamageType) when is_integer(DamageType) ->
        (fun(Target_N71689) -> (erlang:get({Target_N71689, '$class'})):getDamage(Target_N71689, DamageType) end)((fun(Target_N71696) -> (erlang:get({Target_N71696, '$class'})):getDamageableBaseBehavior(Target_N71696) end)(erlang:get({This, combatBaseBehaviorP})));
getDamage(This, Argument1) ->
    'MultiPlayerGameLayer':getDamage(This, Argument1).

% throws Exception
isDestroyed(This) ->
        (fun(Target_N71802) -> (erlang:get({Target_N71802, '$class'})):isDestroyed(Target_N71802) end)((fun(Target_N71809) -> (erlang:get({Target_N71809, '$class'})):getDestroyableBaseBehavior(Target_N71809) end)(erlang:get({This, combatBaseBehaviorP}))).

% throws Exception
setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        (fun(Target_N71881) -> (erlang:get({Target_N71881, '$class'})):remove(Target_N71881, This) end)(erlang:get({This, gameLayerList})),
        (fun(Target_N71914) -> (erlang:get({Target_N71914, '$class'})):add(Target_N71914, This) end)(erlang:get({This, gameLayerDestroyedList})),
        (fun(Target_N71943) -> (erlang:get({Target_N71943, '$class'})):setDestroyed(Target_N71943, Destroyed) end)((fun(Target_N71950) -> (erlang:get({Target_N71950, '$class'})):getDestroyableBaseBehavior(Target_N71950) end)(erlang:get({This, combatBaseBehaviorP})));
setDestroyed(This, Argument1) ->
    'MultiPlayerGameLayer':setDestroyed(This, Argument1).

move(This) ->
        VelocityX = (fun(Target_N72063) -> (erlang:get({Target_N72063, '$class'})):getUnscaled(Target_N72063) end)((fun(Target_N72070) -> (erlang:get({Target_N72070, '$class'})):getVelocityXBasicDecimalP(Target_N72070) end)(erlang:get({This, velocityInterface}))),
        VelocityY = (fun(Target_N72124) -> (erlang:get({Target_N72124, '$class'})):getUnscaled(Target_N72124) end)((fun(Target_N72131) -> (erlang:get({Target_N72131, '$class'})):getVelocityYBasicDecimalP(Target_N72131) end)(erlang:get({This, velocityInterface}))),
        erlang:put({This, realX}, (erlang:get({This, realX}) + VelocityX)),
        erlang:put({This, realY}, (erlang:get({This, realY}) + VelocityY)),
        ScaleFactorValue = erlang:get({erlang:get({This, 'scaleFactorFactory_pGDGameLayer'}), 'DEFAULT_SCALE_VALUE'}),
        X = ((erlang:get({This, realX}) div ScaleFactorValue)),
        Y = ((erlang:get({This, realY}) div ScaleFactorValue)),
        'MultiPlayerGameLayer':setPosition(This, X, Y, erlang:get({This, z})).

isMovingX(This) ->
        trunc((allbinary_java:divide((fun(Target_N72538) -> (erlang:get({Target_N72538, '$class'})):getScaled(Target_N72538) end)((fun(Target_N72545) -> (erlang:get({Target_N72545, '$class'})):getVelocityXBasicDecimalP(Target_N72545) end)(erlang:get({This, velocityInterface}))), erlang:get({This, 'SCALE_FACTOR'})))).

isMovingY(This) ->
        trunc((allbinary_java:divide((fun(Target_N72623) -> (erlang:get({Target_N72623, '$class'})):getScaled(Target_N72623) end)((fun(Target_N72630) -> (erlang:get({Target_N72630, '$class'})):getVelocityYBasicDecimalP(Target_N72630) end)(erlang:get({This, velocityInterface}))), erlang:get({This, 'SCALE_FACTOR'})))).

setPosition(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        'MultiPlayerGameLayer':setPosition(This, X, Y, Z),
        ScaleFactorValue = erlang:get({'ScaleFactorFactory':getInstance(), 'DEFAULT_SCALE_VALUE'}),
        erlang:put({This, realX}, (X * ScaleFactorValue)),
        erlang:put({This, realY}, (Y * ScaleFactorValue));
setPosition(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':setPosition(This, Argument1, Argument2, Argument3).

'AddForceUsingPolarCoordinates'(This, Angle, Length, Clearing) when is_number(Angle), is_number(Length), is_number(Clearing) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N72964'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N72964'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N72964', adjustedAngle}]] end,
        try
        erlang:put({local, ?MODULE, 'N72964', adjustedAngle}, trunc(Angle)),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N72964', adjustedAngle}) > 359) of true ->
            erlang:put({local, ?MODULE, 'N72964', adjustedAngle}, (erlang:get({local, ?MODULE, 'N72964', adjustedAngle}) - 360)),
            Loop();
        false -> ok end end)(),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N72964', adjustedAngle}) < 0) of true ->
            erlang:put({local, ?MODULE, 'N72964', adjustedAngle}, (erlang:get({local, ?MODULE, 'N72964', adjustedAngle}) + 360)),
            Loop();
        false -> ok end end)(),
        erlang:put({erlang:get({This, gdObject}), forceAngle}, erlang:get({local, ?MODULE, 'N72964', adjustedAngle})),
        (fun(Target_N73164) -> (erlang:get({Target_N73164, '$class'})):setVelocityi(Target_N73164, (trunc(Length) * erlang:get({This, 'SCALE_FACTOR2'})), erlang:get({local, ?MODULE, 'N72964', adjustedAngle}), 0) end)(erlang:get({This, velocityInterface})),
        case (Clearing == 1.0) of
            true ->
            case (erlang:get({This, processor}) =:= erlang:get({This, moveProcessor})) of
                true ->
                erlang:put({This, processor}, 'MoveAndUpdateProcessor':new(This, This));
                false -> ok
            end;
            false -> ok
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N72964'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
'AddForceUsingPolarCoordinates'(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':'AddForceUsingPolarCoordinates'(This, Argument1, Argument2, Argument3).

'StopForce'(This) ->
        (fun(Target_N73444) -> (erlang:get({Target_N73444, '$class'})):setVelocityi(Target_N73444, 0, 0, 0) end)(erlang:get({This, velocityInterface})).

'AddForce'(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N73507) -> (erlang:get({Target_N73507, '$class'})):setint(Target_N73507, (X * erlang:get({This, 'SCALE_FACTOR2'}))) end)((fun(Target_N73514) -> (erlang:get({Target_N73514, '$class'})):getVelocityXBasicDecimalP(Target_N73514) end)(erlang:get({This, velocityInterface}))),
        (fun(Target_N73565) -> (erlang:get({Target_N73565, '$class'})):setint(Target_N73565, (Y * erlang:get({This, 'SCALE_FACTOR2'}))) end)((fun(Target_N73572) -> (erlang:get({Target_N73572, '$class'})):getVelocityYBasicDecimalP(Target_N73572) end)(erlang:get({This, velocityInterface})));
'AddForce'(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':'AddForce'(This, Argument1, Argument2).

updatePosition(This) ->
        (erlang:get({This, '$class'})):setPosition(This, erlang:get({erlang:get({This, gdObject}), xP}), erlang:get({erlang:get({This, gdObject}), yP}), erlang:get({erlang:get({This, gdObject}), zOrder})).

updateSize(This) ->
        (erlang:get({This, '$class'})):setWidth(This, erlang:get({erlang:get({This, gdObject}), width})),
        (erlang:get({This, '$class'})):setHeight(This, erlang:get({erlang:get({This, gdObject}), height})).

% throws Exception
process(This, TimeDelta) when is_integer(TimeDelta) ->
        (fun(Target_N73894) -> (erlang:get({Target_N73894, '$class'})):processt(Target_N73894, TimeDelta) end)(erlang:get({This, processor}));
process(This, Argument1) ->
    'MultiPlayerGameLayer':process(This, Argument1).

updateGDObject(This, TimeDelta) when is_integer(TimeDelta) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N73976'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N73976'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N73976', opacity}]] end,
        try
        (fun(Target_N73987) -> (erlang:get({Target_N73987, '$class'})):setX(Target_N73987, erlang:get({This, x})) end)(erlang:get({This, gdObject})),
        (fun(Target_N74028) -> (erlang:get({Target_N74028, '$class'})):setY(Target_N74028, erlang:get({This, y})) end)(erlang:get({This, gdObject})),
        (erlang:get({This, '$class'})):updateRotation(This, TimeDelta),
        erlang:put({local, ?MODULE, 'N73976', opacity}, trunc(erlang:get({erlang:get({This, gdObject}), opacity}))),
        case (erlang:get({local, ?MODULE, 'N73976', opacity}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N73976', opacity}, 0);
            false -> ok
        end,
        Size = array:size(erlang:get({This, initIndexedAnimationInterfaceArrayP})),
        lists:foreach(fun(Index) ->
            (fun(Target_N74247) -> (erlang:get({Target_N74247, '$class'})):setAlpha(Target_N74247, erlang:get({local, ?MODULE, 'N73976', opacity})) end)(array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
            (fun(Target_N74297) -> (erlang:get({Target_N74297, '$class'})):process(Target_N74297, This, array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP}))) end)(erlang:get({This, scalableProcessor})),
            case (erlang:get({erlang:get({This, gdObject}), basicColor}) =/= erlang:get({'BasicColorFactory':getInstance(), 'NULL_COLOR'})) of
                true ->
                (fun(Target_N74405) -> (erlang:get({Target_N74405, '$class'})):changeBasicColor(Target_N74405, erlang:get({erlang:get({This, gdObject}), basicColor})) end)(array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP})));
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N73976'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
updateGDObject(This, Argument1) ->
    'MultiPlayerGameLayer':updateGDObject(This, Argument1).

resetAnimation(This) ->
        begin erlang:erase({'$out_array', 'resetAnimation', 2, 1}), erlang:put({'$out_array_taking', 'resetAnimation', 2, 1}, true), OutArrayCall_N74583 = (fun(Target_N74583) -> (erlang:get({Target_N74583, '$class'})):resetAnimation(Target_N74583, erlang:get({This, indexedAnimationInterfaceArrayP}), erlang:get({erlang:get({This, gdObject}), animation})) end)(erlang:get({This, 'resetAnimationBehavior_pGDGameLayer'})), erlang:erase({'$out_array_taking', 'resetAnimation', 2, 1}), case erlang:erase({'$out_array', 'resetAnimation', 2, 1}) of undefined -> ok; OutArray_N74603 -> erlang:put({This, indexedAnimationInterfaceArrayP}, OutArray_N74603) end, OutArrayCall_N74583 end.

% throws Exception
animate(This, TimeDelta) when is_integer(TimeDelta) ->
        (fun(Target_N74664) -> (erlang:get({Target_N74664, '$class'})):reduce(Target_N74664, erlang:get({This, velocityInterface}), 30, 100) end)(erlang:get({This, velocityBehavior})),
        begin erlang:erase({'$out_array', 'animate', 3, 2}), erlang:put({'$out_array_taking', 'animate', 3, 2}, true), OutArrayCall_N74709 = (fun(Target_N74709) -> (erlang:get({Target_N74709, '$class'})):animate(Target_N74709, erlang:get({This, gdObject}), erlang:get({This, initIndexedAnimationInterfaceArrayP}), TimeDelta) end)((fun(Target_N74716) -> (erlang:get({Target_N74716, '$class'})):getAnimationBehavior(Target_N74716) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'}))), erlang:erase({'$out_array_taking', 'animate', 3, 2}), case erlang:erase({'$out_array', 'animate', 3, 2}) of undefined -> ok; OutArray_N74748 -> erlang:put({This, initIndexedAnimationInterfaceArrayP}, OutArray_N74748) end, OutArrayCall_N74709 end,
        (fun(Target_N74773) -> (erlang:get({Target_N74773, '$class'})):nextFrame(Target_N74773) end)(erlang:get({This, primitiveDrawing}));
animate(This, Argument1) ->
    'MultiPlayerGameLayer':animate(This, Argument1).

updateRotation(This, TimeDelta) when is_integer(TimeDelta) ->
        (fun(Target_N74855) -> (erlang:get({Target_N74855, '$class'})):updateRotation(Target_N74855, This, TimeDelta) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'}));
updateRotation(This, Argument1) ->
    'MultiPlayerGameLayer':updateRotation(This, Argument1).

setScalable(This) ->
        case (erlang:get({This, scalableProcessor}) =:= 'ScalableBaseProcessor':getInstance()) of
            true ->
            Size = array:size(erlang:get({This, initIndexedAnimationInterfaceArrayP})),
            lists:foreach(fun(Index) ->
                (fun(Target_N75041) -> (erlang:get({Target_N75041, '$class'})):setMaxScale(Target_N75041, 5.0, 5.0) end)(array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP})))
            end, allbinary_java:seq(0, Size - 1));
            false -> ok
        end,
        erlang:put({This, scalableProcessor}, 'ScalableProcessor':getInstance()).

% throws Exception
isDestination(This, GdGameLayer) ->
        erlang:error({'RuntimeException'}).

% throws Exception
'AnimationFrameCount'(This) ->
        (fun(Target_N75305) -> (erlang:get({Target_N75305, '$class'})):getSize(Target_N75305) end)((erlang:get({This, '$class'})):getIndexedAnimationInterface(This)).

paint(This, Graphics) ->
        try
            'MultiPlayerGameLayer':paintFirst(This, Graphics),
            ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
            X = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
            Y = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
            (fun(Target_N75540) -> (erlang:get({Target_N75540, '$class'})):paintXY(Target_N75540, Graphics, X, Y) end)(array:get(erlang:get({erlang:get({This, gdObject}), animation}), erlang:get({This, indexedAnimationInterfaceArrayP}))),
            (fun(Target_N75617) -> (erlang:get({Target_N75617, '$class'})):paintXY(Target_N75617, Graphics, X, Y) end)(erlang:get({This, primitiveDrawing})),
            (erlang:get({This, '$class'})):paintDebug(This, Graphics)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75713) -> (erlang:get({Target_N75713, '$class'})):put(Target_N75713, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "paint", E) end)(erlang:get({This, logUtil}))
        end.

paintThreed(This, Graphics) ->
        try
            ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
            X = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
            Y = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
            Z = (erlang:get({ViewPosition, '$class'})):getZ(ViewPosition),
            (fun(Target_N76057) -> (erlang:get({Target_N76057, '$class'})):paintThreedXYZ(Target_N76057, Graphics, X, Y, Z) end)(array:get(erlang:get({erlang:get({This, gdObject}), animation}), erlang:get({This, indexedAnimationInterfaceArrayP}))),
            (fun(Target_N76138) -> (erlang:get({Target_N76138, '$class'})):paintThreedXYZ(Target_N76138, Graphics, X, Y, Z) end)(erlang:get({This, primitiveDrawing}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76208) -> (erlang:get({Target_N76208, '$class'})):put(Target_N76208, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "paintThreed", E) end)(erlang:get({This, logUtil}))
        end.

paintPoints(This, Graphics) ->
        ok.

paintAngle(This, Angle, Graphics) when is_integer(Angle) ->
        AdjustedAngle = Angle;
paintAngle(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':paintAngle(This, Argument1, Argument2).

paintDebug(This, Graphics) ->
        'MultiPlayerGameLayer':paintDebug(This, Graphics),
        (fun(Target_N76542) -> (erlang:get({Target_N76542, '$class'})):paint(Target_N76542, This, Graphics) end)((erlang:get({This, '$class'})):getCollidableInferface(This)).

setBasicColor(This, BasicColor) ->
        (fun(Target_N76646) -> (erlang:get({Target_N76646, '$class'})):setBasicColorP(Target_N76646, BasicColor) end)(array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP}))).

setBackgroundBasicColor(This, BasicColor) ->
        (fun(Target_N76744) -> (erlang:get({Target_N76744, '$class'})):setBackgroundBasicColorP(Target_N76744, BasicColor) end)(array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP}))).

setText(This, Value) when is_integer(Value) ->
        (erlang:get({This, '$class'})):setText(This, allbinary_java:to_string(Value));
setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        TextInterface = (array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
        case (Text =:= undefined) of
            true ->
            (erlang:get({TextInterface, '$class'})):setTextWithOnMeasure(TextInterface, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}), erlang:get({This, 'textChangeListener_pGDGameLayer'}));
            false ->
            (erlang:get({TextInterface, '$class'})):setTextWithOnMeasure(TextInterface, Text, erlang:get({This, 'textChangeListener_pGDGameLayer'}))
        end;
setText(This, Argument1) ->
    'MultiPlayerGameLayer':setText(This, Argument1).


onMeasure(This) ->
        erlang:error({'RuntimeException'}).

'Text'(This) ->
        TextInterface = (array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
        (erlang:get({TextInterface, '$class'})):getText(TextInterface).

getDimensionalBehavior(This) ->
        erlang:get({This, 'dimensionalBehavior_pGDGameLayer'}).

setValue(This, Value) when is_integer(Value) ->
        erlang:error({'RuntimeException'});
setValue(This, Argument1) ->
    'MultiPlayerGameLayer':setValue(This, Argument1).

'Value'(This) ->
        erlang:error({'RuntimeException'}).

toStringAppend(This, StringBuffer) ->
        'MultiPlayerGameLayer':toStringAppend(This, StringBuffer),
        case (erlang:get({This, 'dimensionalBehavior_pGDGameLayer'}) =/= undefined) of
            true ->
            (fun(Target_N77545) -> (erlang:get({Target_N77545, '$class'})):toString(Target_N77545, erlang:get({This, gdObject}), StringBuffer) end)((fun(Target_N77552) -> (erlang:get({Target_N77552, '$class'})):getAnimationBehavior(Target_N77552) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'})));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N77618) -> (erlang:get({Target_N77618, '$class'})):toString(Target_N77618) end)(erlang:get({This, gdObject}))).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({This, '$class'})):toStringAppend(This, StringBuffer),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

