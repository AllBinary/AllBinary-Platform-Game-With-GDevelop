%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.TsUtil
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.canvas.ABToGBUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGDResources
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD0SpecialAnimationImageResources
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.canvas.GDGameSoftwareInfo
% import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
% import org.allbinary.game.canvas.GDGlobalsGDResources
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.GDGameCommandFactory
% import org.allbinary.game.GameInfo
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.physics.velocity.DragVelocityBehavior
% import org.allbinary.game.physics.velocity.NoDragVelocityBehavior
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.game.score.BasicHighScoresFactory
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScoreNamePersistanceSingleton
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.score.HighScoresHelperBase
% import org.allbinary.game.score.HighScoresResultsListener
% import org.allbinary.game.score.displayable.HighScoreUtil
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.input.event.VirtualKeyboardEventHandler
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.media.audio.Sound
% import org.allbinary.math.NoDecimalTrigTable
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.audio.PlayerComposite
% import org.allbinary.thread.SecondaryThreadPool
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.layer.behavior.PathFindingBehavior
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.thread.PathFindingThreadPool
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDStrings
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes
% import org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes
% import org.allbinary.game.gd.resource.GDBombLaserretro003Sound
% import org.allbinary.game.gd.resource.GDLowrandomSound
% import org.allbinary.game.gd.resource.GDLaserretro004Sound
% import org.allbinary.game.gd.resource.GDLaserretro004Sound
% import org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound
% import org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound
% import org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound
% import org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound
% import org.allbinary.game.gd.resource.GDTwotone2Sound
% import org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Fire

-module('GD18282GDNode').
-allbinary_package('org.allbinary.game.canvas.node.action.GD0Action0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD18282GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD18282GDNode'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGD18282GDNode'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pGD18282GDNode'}, 'TsUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD18282GDNode'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'virtualKeyboardEventHandler_pGD18282GDNode'}, 'VirtualKeyboardEventHandler':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD18282GDNode'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD18282GDNode'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD18282GDNode'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdStrings_pGD18282GDNode'}, 'GDStrings':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD18282GDNode'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD18282GDNode'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'gdUtil_pGD18282GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD18282GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD18282GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globalResources_pGD18282GDNode'}, 'GDGlobalsGDResources':getInstance()),
    erlang:put({This, 'gdGlobalsObjectsFactory_pGD18282GDNode'}, 'GDGlobalsGDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD18282GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD18282GDNode'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD18282GDNode'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD18282GDNode'}, 'GD0SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'scale_pGD18282GDNode'}, erlang:get({'GD0LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'ACTION_AS_STRING_18282_pGD18282GDNode'}, "B: Action nodeId=N83818 - 18282 type=SetX parameters=Fire,=,this.gdUtil.SceneWindowWidth() - Fire.Width(null),"),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 18282),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

process(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70193'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70193'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70193', 'FireGDGameLayer'}, {local, ?MODULE, 'N70193', 'Fire'}]] end,
        try
        Result = true,
        try
            GameLayerArray = erlang:get({erlang:get({This, 'gameGlobals_pGD18282GDNode'}), tempGameLayerArray}),
            FireGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18282GDNode'}), 'FireGDGameLayerList'}),
            Size2 = (erlang:get({FireGDGameLayerList, '$class'})):size(FireGDGameLayerList),
            erlang:put({local, ?MODULE, 'N70193', 'FireGDGameLayer'}, undefined),
            erlang:put({local, ?MODULE, 'N70193', 'Fire'}, undefined),
            lists:foreach(fun(Index2) ->
                erlang:put({local, ?MODULE, 'N70193', 'FireGDGameLayer'}, (erlang:get({FireGDGameLayerList, '$class'})):get(FireGDGameLayerList, Index2)),
                erlang:put({local, ?MODULE, 'N70193', 'Fire'}, erlang:get({erlang:get({local, ?MODULE, 'N70193', 'FireGDGameLayer'}), gdObject})),
                (fun(Target_N70591) -> (erlang:get({Target_N70591, '$class'})):setX(Target_N70591, ((fun(Target_N70612) -> (erlang:get({Target_N70612, '$class'})):'SceneWindowWidth'(Target_N70612) end)(erlang:get({This, 'gdUtil_pGD18282GDNode'})) - (fun(Target_N70631) -> (erlang:get({Target_N70631, '$class'})):'Width'(Target_N70631, undefined) end)(erlang:get({local, ?MODULE, 'N70193', 'Fire'})))) end)(erlang:get({local, ?MODULE, 'N70193', 'Fire'})),
                (fun(Target_N70664) -> (erlang:get({Target_N70664, '$class'})):updatePosition(Target_N70664) end)(erlang:get({local, ?MODULE, 'N70193', 'FireGDGameLayer'}))
            end, allbinary_java:seq(0, Size2 - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70762) -> (erlang:get({Target_N70762, '$class'})):put(Target_N70762, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_18282_pGD18282GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        Result
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70193'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        try
        try
            FireGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18282GDNode'}), 'FireGDGameLayerList'}),
            case ((erlang:get({FireGDGameLayerList, '$class'})):size(FireGDGameLayerList) =:= 0) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            FireGDGameLayer = (erlang:get({FireGDGameLayerList, '$class'})):get(FireGDGameLayerList, 0),
            Fire = erlang:get({FireGDGameLayer, gdObject}),
            (erlang:get({Fire, '$class'})):setX(Fire, ((fun(Target_N71353) -> (erlang:get({Target_N71353, '$class'})):'SceneWindowWidth'(Target_N71353) end)(erlang:get({This, 'gdUtil_pGD18282GDNode'})) - (erlang:get({Fire, '$class'})):'Width'(Fire, undefined))),
            (erlang:get({FireGDGameLayer, '$class'})):updatePosition(FireGDGameLayer)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71437) -> (erlang:get({Target_N71437, '$class'})):put(Target_N71437, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_18282_pGD18282GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).

processGDGameLayer(This, GameLayer, X, Y) when is_integer(X), is_integer(Y) ->
        GdObject = erlang:get({GameLayer, gdObject}),
        (erlang:get({This, '$class'})):processGDObject(This, GdObject, X, Y);
processGDGameLayer(This, Argument1, Argument2, Argument3) ->
    'GDNode':processGDGameLayer(This, Argument1, Argument2, Argument3).

processGDObject(This, GdObject, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({GdObject, '$class'})):setX(GdObject, X);
processGDObject(This, Argument1, Argument2, Argument3) ->
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).


