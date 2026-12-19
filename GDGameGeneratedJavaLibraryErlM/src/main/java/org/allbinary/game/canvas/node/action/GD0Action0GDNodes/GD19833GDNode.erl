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
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Ship
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Bullet

-module('GD19833GDNode').
-allbinary_package('org.allbinary.game.canvas.node.action.GD0Action0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD19833GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD19833GDNode'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGD19833GDNode'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pGD19833GDNode'}, 'TsUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD19833GDNode'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'virtualKeyboardEventHandler_pGD19833GDNode'}, 'VirtualKeyboardEventHandler':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD19833GDNode'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD19833GDNode'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD19833GDNode'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdStrings_pGD19833GDNode'}, 'GDStrings':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD19833GDNode'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD19833GDNode'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'gdUtil_pGD19833GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD19833GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD19833GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globalResources_pGD19833GDNode'}, 'GDGlobalsGDResources':getInstance()),
    erlang:put({This, 'gdGlobalsObjectsFactory_pGD19833GDNode'}, 'GDGlobalsGDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD19833GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD19833GDNode'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD19833GDNode'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD19833GDNode'}, 'GD0SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'scale_pGD19833GDNode'}, erlang:get({'GD0LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'ACTION_AS_STRING_19833_pGD19833GDNode'}, "B: Action nodeId=N85369 - 19833 type=Create parameters=,Bullet,Ship.X() + (Ship.Width(null) / 2) - 4,Ship.Y(),,"),
    erlang:put({This, 'createdGameLayer_pGD19833GDNode'}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 19833),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        try
        'GDNode':processStats(This),
        GameLayerArray = erlang:get({erlang:get({This, 'gameGlobals_pGD19833GDNode'}), tempGameLayerArray}),
        ShipGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'ShipGDGameLayerList'}),
        case ((erlang:get({ShipGDGameLayerList, '$class'})):size(ShipGDGameLayerList) =:= 0) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        ShipGDGameLayer = (erlang:get({ShipGDGameLayerList, '$class'})):get(ShipGDGameLayerList, 0),
        Ship = erlang:get({ShipGDGameLayer, gdObject}),
        BulletGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BulletGDGameLayerList'}),
        Bullet = (fun(Target_N70630) -> (erlang:get({Target_N70630, '$class'})):get(Target_N70630, (trunc(((fun(Target_N70667) -> (erlang:get({Target_N70667, '$class'})):'BulletHeight'(Target_N70667, 0) end)(erlang:get({This, 'imageResources_pGD19833GDNode'}))))), (trunc(((fun(Target_N70713) -> (erlang:get({Target_N70713, '$class'})):'BulletHeight'(Target_N70713, 0) end)(erlang:get({This, 'imageResources_pGD19833GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BULLET_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD19833GDNode'}), 'BulletGDObjectFactory'})),
        (erlang:get({Bullet, '$class'})):set(Bullet, erlang:get({erlang:get({This, 'stringUtil_pGD19833GDNode'}), 'EMPTY_STRING'}), (((erlang:get({Ship, '$class'})):'X'(Ship) + (allbinary_java:divide((erlang:get({Ship, '$class'})):'Width'(Ship, undefined), 2))) - 4), (erlang:get({Ship, '$class'})):'Y'(Ship), 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Bullet),
        (erlang:get({This, '$class'})):processEnd(This),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processCreate(This) ->
        try
        'GDNode':processStats(This),
        GameLayerArray = erlang:get({erlang:get({This, 'gameGlobals_pGD19833GDNode'}), tempGameLayerArray}),
        ShipGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'ShipGDGameLayerList'}),
        case ((erlang:get({ShipGDGameLayerList, '$class'})):size(ShipGDGameLayerList) =:= 0) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        ShipGDGameLayer = (erlang:get({ShipGDGameLayerList, '$class'})):get(ShipGDGameLayerList, 0),
        Ship = erlang:get({ShipGDGameLayer, gdObject}),
        BulletGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BulletGDGameLayerList'}),
        Bullet = (fun(Target_N71522) -> (erlang:get({Target_N71522, '$class'})):get(Target_N71522, (trunc(((fun(Target_N71559) -> (erlang:get({Target_N71559, '$class'})):'BulletHeight'(Target_N71559, 0) end)(erlang:get({This, 'imageResources_pGD19833GDNode'}))))), (trunc(((fun(Target_N71605) -> (erlang:get({Target_N71605, '$class'})):'BulletHeight'(Target_N71605, 0) end)(erlang:get({This, 'imageResources_pGD19833GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BULLET_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD19833GDNode'}), 'BulletGDObjectFactory'})),
        (erlang:get({Bullet, '$class'})):set(Bullet, erlang:get({erlang:get({This, 'stringUtil_pGD19833GDNode'}), 'EMPTY_STRING'}), (((erlang:get({Ship, '$class'})):'X'(Ship) + (allbinary_java:divide((erlang:get({Ship, '$class'})):'Width'(Ship, undefined), 2))) - 4), (erlang:get({Ship, '$class'})):'Y'(Ship), 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Bullet),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processCreateWithGDObject(This, GdObject) ->
        'GDNode':processCreateStats(This, GdObject),
        StringBuilder = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N71934', 'BulletGDGameLayer'}, undefined),
        case ((fun(Target_N72056) -> (erlang:get({Target_N72056, '$class'})):size(Target_N72056) end)(erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BulletCacheGDGameLayerList'})) < 1) of
            true ->
            case (array:get(9, erlang:get({erlang:get({This, 'gameGlobals_pGD19833GDNode'}), creationIndex})) =:= 'Integer':'MAX_VALUE'()) of
                true ->
                erlang:put({erlang:get({This, 'gameGlobals_pGD19833GDNode'}), creationIndex}, array:set(9, 0, erlang:get({erlang:get({This, 'gameGlobals_pGD19833GDNode'}), creationIndex})));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N71934', 'BulletGDGameLayer'}, (fun(Target_N72316) -> (erlang:get({Target_N72316, '$class'})):create(Target_N72316, 0, (fun(Target_N72348) -> (erlang:get({Target_N72348, '$class'})):toString(Target_N72348) end)((fun(Target_N72355) -> (erlang:get({Target_N72355, '$class'})):appendint(Target_N72355, trunc(array:get(9, erlang:get({erlang:get({This, 'gameGlobals_pGD19833GDNode'}), creationIndex})))) end)((fun(Target_N72362) -> (erlang:get({Target_N72362, '$class'})):append(Target_N72362, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BULLET_OBJECT_NAME'}))))), GdObject, erlang:get({This, 'scale_pGD19833GDNode'}), erlang:get({This, 'scale_pGD19833GDNode'}), erlang:get(allbinary_java:static_key('GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS'))) end)(erlang:get({erlang:get({This, 'resources_pGD19833GDNode'}), 'BulletGDGameLayerFactory'}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD19833GDNode'}), creationIndex}, array:set(9, (array:get(9, erlang:get({erlang:get({This, 'gameGlobals_pGD19833GDNode'}), creationIndex})) + 1), erlang:get({erlang:get({This, 'gameGlobals_pGD19833GDNode'}), creationIndex})));
            false ->
            erlang:put({local, ?MODULE, 'N71934', 'BulletGDGameLayer'}, (fun(Target_N72111) -> (erlang:get({Target_N72111, '$class'})):removeAt(Target_N72111, 0) end)(erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BulletCacheGDGameLayerList'}))),
            (fun(Target_N72163) -> (erlang:get({Target_N72163, '$class'})):setGDObject(Target_N72163, GdObject) end)(erlang:get({local, ?MODULE, 'N71934', 'BulletGDGameLayer'}))
        end,
        AbToGBUtil = 'ABToGBUtil':getInstance(),
        AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
        erlang:put({erlang:get({This, 'gameGlobals_pGD19833GDNode'}), tempGameLayerArray}, array:set(9, erlang:get({local, ?MODULE, 'N71934', 'BulletGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD19833GDNode'}), tempGameLayerArray}))),
        (fun(Target_N72755) -> (erlang:get({Target_N72755, '$class'})):setAllBinaryGameLayerManager(Target_N72755, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N71934', 'BulletGDGameLayer'})),
        (fun(Target_N72786) -> (erlang:get({Target_N72786, '$class'})):add(Target_N72786, erlang:get({local, ?MODULE, 'N71934', 'BulletGDGameLayer'})) end)(erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BulletGDGameLayerList'})),
        erlang:put({This, 'createdGameLayer_pGD19833GDNode'}, erlang:get({local, ?MODULE, 'N71934', 'BulletGDGameLayer'})),
        false.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processCreateGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        try
        ShipGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'ShipGDGameLayerList'}),
        case ((erlang:get({ShipGDGameLayerList, '$class'})):size(ShipGDGameLayerList) =:= 0) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        ShipGDGameLayer = (erlang:get({ShipGDGameLayerList, '$class'})):get(ShipGDGameLayerList, 0),
        Ship = erlang:get({ShipGDGameLayer, gdObject}),
        BulletGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BulletGDGameLayerList'}),
        Bullet = (fun(Target_N73414) -> (erlang:get({Target_N73414, '$class'})):get(Target_N73414, (trunc(((fun(Target_N73451) -> (erlang:get({Target_N73451, '$class'})):'BulletHeight'(Target_N73451, 0) end)(erlang:get({This, 'imageResources_pGD19833GDNode'}))))), (trunc(((fun(Target_N73497) -> (erlang:get({Target_N73497, '$class'})):'BulletHeight'(Target_N73497, 0) end)(erlang:get({This, 'imageResources_pGD19833GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BULLET_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD19833GDNode'}), 'BulletGDObjectFactory'})),
        (erlang:get({Bullet, '$class'})):set(Bullet, erlang:get({erlang:get({This, 'stringUtil_pGD19833GDNode'}), 'EMPTY_STRING'}), (((erlang:get({Ship, '$class'})):'X'(Ship) + (allbinary_java:divide((erlang:get({Ship, '$class'})):'Width'(Ship, undefined), 2))) - 4), (erlang:get({Ship, '$class'})):'Y'(Ship), 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Bullet),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
processCreateGD(This, Argument1) ->
    'GDNode':processCreateGD(This, Argument1).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N73862', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N73873 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N73862', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N73885 -> erlang:put({local, ?MODULE, 'N73862', gameLayerArray}, OutArray_N73885), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73885) end, OutArrayCall_N73873 end,
        try
            ShipGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'ShipGDGameLayerList'}),
            case ((erlang:get({ShipGDGameLayerList, '$class'})):size(ShipGDGameLayerList) =:= 0) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            ShipGDGameLayer = (erlang:get({ShipGDGameLayerList, '$class'})):get(ShipGDGameLayerList, 0),
            Ship = erlang:get({ShipGDGameLayer, gdObject}),
            BulletGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BulletGDGameLayerList'}),
            Bullet = (fun(Target_N74234) -> (erlang:get({Target_N74234, '$class'})):get(Target_N74234, (trunc(((fun(Target_N74271) -> (erlang:get({Target_N74271, '$class'})):'BulletHeight'(Target_N74271, 0) end)(erlang:get({This, 'imageResources_pGD19833GDNode'}))))), (trunc(((fun(Target_N74317) -> (erlang:get({Target_N74317, '$class'})):'BulletHeight'(Target_N74317, 0) end)(erlang:get({This, 'imageResources_pGD19833GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD19833GDNode'}), 'BULLET_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD19833GDNode'}), 'BulletGDObjectFactory'})),
            (erlang:get({Bullet, '$class'})):set(Bullet, erlang:get({erlang:get({This, 'stringUtil_pGD19833GDNode'}), 'EMPTY_STRING'}), (((erlang:get({Ship, '$class'})):'X'(Ship) + (allbinary_java:divide((erlang:get({Ship, '$class'})):'Width'(Ship, undefined), 2))) - 4), (erlang:get({Ship, '$class'})):'Y'(Ship), 6),
            (erlang:get({This, '$class'})):processCreateWithGDObject(This, Bullet)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74609) -> (erlang:get({Target_N74609, '$class'})):put(Target_N74609, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_19833_pGD19833GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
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
        erlang:error({'RuntimeException'});
processGDObject(This, Argument1, Argument2, Argument3) ->
    'GDNode':processGDObject(This, Argument1, Argument2, Argument3).

% throws Exception
processEnd(This) ->
        'GDNode':processEndStats(This),
        case (erlang:get({This, 'createdGameLayer_pGD19833GDNode'}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            BulletGDGameLayer = erlang:get({This, 'createdGameLayer_pGD19833GDNode'}),
            (erlang:get({BulletGDGameLayer, '$class'})):updateGDObject(BulletGDGameLayer, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD19833GDNode'}), globalsGameTickTimeDelayHelper}), timeDelta})),
            AbToGBUtil = 'ABToGBUtil':getInstance(),
            AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, BulletGDGameLayer);
            false ->
            ok
        end.


