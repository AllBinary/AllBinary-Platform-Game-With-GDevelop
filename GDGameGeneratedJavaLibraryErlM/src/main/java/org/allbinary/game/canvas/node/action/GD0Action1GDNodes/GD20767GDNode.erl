%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.node.action.GD0Action1GDNodes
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
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.GD0GDObjectsFactory.UFO

-module('GD20767GDNode').
-allbinary_package('org.allbinary.game.canvas.node.action.GD0Action1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD20767GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD20767GDNode'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGD20767GDNode'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pGD20767GDNode'}, 'TsUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD20767GDNode'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'virtualKeyboardEventHandler_pGD20767GDNode'}, 'VirtualKeyboardEventHandler':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD20767GDNode'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD20767GDNode'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD20767GDNode'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdStrings_pGD20767GDNode'}, 'GDStrings':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD20767GDNode'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD20767GDNode'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'gdUtil_pGD20767GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD20767GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD20767GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globalResources_pGD20767GDNode'}, 'GDGlobalsGDResources':getInstance()),
    erlang:put({This, 'gdGlobalsObjectsFactory_pGD20767GDNode'}, 'GDGlobalsGDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD20767GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD20767GDNode'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD20767GDNode'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD20767GDNode'}, 'GD0SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'scale_pGD20767GDNode'}, erlang:get({'GD0LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'ACTION_AS_STRING_20767_pGD20767GDNode'}, "B: Action nodeId=N86303 - 20767 type=Create parameters=,UFO,0,30,,"),
    erlang:put({This, 'createdGameLayer_pGD20767GDNode'}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 20767),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        GameLayerArray = erlang:get({erlang:get({This, 'gameGlobals_pGD20767GDNode'}), tempGameLayerArray}),
        UFOGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFOGDGameLayerList'}),
        UFO = (fun(Target_N70356) -> (erlang:get({Target_N70356, '$class'})):get(Target_N70356, (trunc(((fun(Target_N70393) -> (erlang:get({Target_N70393, '$class'})):'UFOHeight'(Target_N70393, 0) end)(erlang:get({This, 'imageResources_pGD20767GDNode'}))))), (trunc(((fun(Target_N70439) -> (erlang:get({Target_N70439, '$class'})):'UFOHeight'(Target_N70439, 0) end)(erlang:get({This, 'imageResources_pGD20767GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFO_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD20767GDNode'}), 'UFOGDObjectFactory'})),
        (erlang:get({UFO, '$class'})):set(UFO, erlang:get({erlang:get({This, 'stringUtil_pGD20767GDNode'}), 'EMPTY_STRING'}), 0, 30, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, UFO),
        (erlang:get({This, '$class'})):processEnd(This),
        true.

% throws Exception
processCreate(This) ->
        'GDNode':processStats(This),
        GameLayerArray = erlang:get({erlang:get({This, 'gameGlobals_pGD20767GDNode'}), tempGameLayerArray}),
        UFOGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFOGDGameLayerList'}),
        UFO = (fun(Target_N70925) -> (erlang:get({Target_N70925, '$class'})):get(Target_N70925, (trunc(((fun(Target_N70962) -> (erlang:get({Target_N70962, '$class'})):'UFOHeight'(Target_N70962, 0) end)(erlang:get({This, 'imageResources_pGD20767GDNode'}))))), (trunc(((fun(Target_N71008) -> (erlang:get({Target_N71008, '$class'})):'UFOHeight'(Target_N71008, 0) end)(erlang:get({This, 'imageResources_pGD20767GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFO_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD20767GDNode'}), 'UFOGDObjectFactory'})),
        (erlang:get({UFO, '$class'})):set(UFO, erlang:get({erlang:get({This, 'stringUtil_pGD20767GDNode'}), 'EMPTY_STRING'}), 0, 30, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, UFO),
        true.

% throws Exception
processCreateWithGDObject(This, GdObject) ->
        'GDNode':processCreateStats(This, GdObject),
        StringBuilder = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N71266', 'UFOGDGameLayer'}, undefined),
        case ((fun(Target_N71388) -> (erlang:get({Target_N71388, '$class'})):size(Target_N71388) end)(erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFOCacheGDGameLayerList'})) < 1) of
            true ->
            case (array:get(15, erlang:get({erlang:get({This, 'gameGlobals_pGD20767GDNode'}), creationIndex})) =:= 'Integer':'MAX_VALUE'()) of
                true ->
                erlang:put({erlang:get({This, 'gameGlobals_pGD20767GDNode'}), creationIndex}, array:set(15, 0, erlang:get({erlang:get({This, 'gameGlobals_pGD20767GDNode'}), creationIndex})));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N71266', 'UFOGDGameLayer'}, (fun(Target_N71648) -> (erlang:get({Target_N71648, '$class'})):create(Target_N71648, 0, (fun(Target_N71680) -> (erlang:get({Target_N71680, '$class'})):toString(Target_N71680) end)((fun(Target_N71687) -> (erlang:get({Target_N71687, '$class'})):appendint(Target_N71687, trunc(array:get(15, erlang:get({erlang:get({This, 'gameGlobals_pGD20767GDNode'}), creationIndex})))) end)((fun(Target_N71694) -> (erlang:get({Target_N71694, '$class'})):append(Target_N71694, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFO_OBJECT_NAME'}))))), GdObject, erlang:get({This, 'scale_pGD20767GDNode'}), erlang:get({This, 'scale_pGD20767GDNode'}), erlang:get(allbinary_java:static_key('GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS'))) end)(erlang:get({erlang:get({This, 'resources_pGD20767GDNode'}), 'UFOGDGameLayerFactory'}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD20767GDNode'}), creationIndex}, array:set(15, (array:get(15, erlang:get({erlang:get({This, 'gameGlobals_pGD20767GDNode'}), creationIndex})) + 1), erlang:get({erlang:get({This, 'gameGlobals_pGD20767GDNode'}), creationIndex})));
            false ->
            erlang:put({local, ?MODULE, 'N71266', 'UFOGDGameLayer'}, (fun(Target_N71443) -> (erlang:get({Target_N71443, '$class'})):removeAt(Target_N71443, 0) end)(erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFOCacheGDGameLayerList'}))),
            (fun(Target_N71495) -> (erlang:get({Target_N71495, '$class'})):setGDObject(Target_N71495, GdObject) end)(erlang:get({local, ?MODULE, 'N71266', 'UFOGDGameLayer'}))
        end,
        AbToGBUtil = 'ABToGBUtil':getInstance(),
        AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
        erlang:put({erlang:get({This, 'gameGlobals_pGD20767GDNode'}), tempGameLayerArray}, array:set(15, erlang:get({local, ?MODULE, 'N71266', 'UFOGDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD20767GDNode'}), tempGameLayerArray}))),
        (fun(Target_N72087) -> (erlang:get({Target_N72087, '$class'})):setAllBinaryGameLayerManager(Target_N72087, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N71266', 'UFOGDGameLayer'})),
        (fun(Target_N72118) -> (erlang:get({Target_N72118, '$class'})):add(Target_N72118, erlang:get({local, ?MODULE, 'N71266', 'UFOGDGameLayer'})) end)(erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFOGDGameLayerList'})),
        erlang:put({This, 'createdGameLayer_pGD20767GDNode'}, erlang:get({local, ?MODULE, 'N71266', 'UFOGDGameLayer'})),
        false.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processCreateGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        UFOGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFOGDGameLayerList'}),
        UFO = (fun(Target_N72494) -> (erlang:get({Target_N72494, '$class'})):get(Target_N72494, (trunc(((fun(Target_N72531) -> (erlang:get({Target_N72531, '$class'})):'UFOHeight'(Target_N72531, 0) end)(erlang:get({This, 'imageResources_pGD20767GDNode'}))))), (trunc(((fun(Target_N72577) -> (erlang:get({Target_N72577, '$class'})):'UFOHeight'(Target_N72577, 0) end)(erlang:get({This, 'imageResources_pGD20767GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFO_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD20767GDNode'}), 'UFOGDObjectFactory'})),
        (erlang:get({UFO, '$class'})):set(UFO, erlang:get({erlang:get({This, 'stringUtil_pGD20767GDNode'}), 'EMPTY_STRING'}), 0, 30, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, UFO),
        false;
processCreateGD(This, Argument1) ->
    'GDNode':processCreateGD(This, Argument1).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N72871', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N72882 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N72871', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N72894 -> erlang:put({local, ?MODULE, 'N72871', gameLayerArray}, OutArray_N72894), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N72894) end, OutArrayCall_N72882 end,
        try
            UFOGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFOGDGameLayerList'}),
            UFO = (fun(Target_N72991) -> (erlang:get({Target_N72991, '$class'})):get(Target_N72991, (trunc(((fun(Target_N73028) -> (erlang:get({Target_N73028, '$class'})):'UFOHeight'(Target_N73028, 0) end)(erlang:get({This, 'imageResources_pGD20767GDNode'}))))), (trunc(((fun(Target_N73074) -> (erlang:get({Target_N73074, '$class'})):'UFOHeight'(Target_N73074, 0) end)(erlang:get({This, 'imageResources_pGD20767GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD20767GDNode'}), 'UFO_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD20767GDNode'}), 'UFOGDObjectFactory'})),
            (erlang:get({UFO, '$class'})):set(UFO, erlang:get({erlang:get({This, 'stringUtil_pGD20767GDNode'}), 'EMPTY_STRING'}), 0, 30, 6),
            (erlang:get({This, '$class'})):processCreateWithGDObject(This, UFO)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73295) -> (erlang:get({Target_N73295, '$class'})):put(Target_N73295, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_20767_pGD20767GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true;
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
        case (erlang:get({This, 'createdGameLayer_pGD20767GDNode'}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            UFOGDGameLayer = erlang:get({This, 'createdGameLayer_pGD20767GDNode'}),
            (erlang:get({UFOGDGameLayer, '$class'})):updateGDObject(UFOGDGameLayer, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD20767GDNode'}), globalsGameTickTimeDelayHelper}), timeDelta})),
            AbToGBUtil = 'ABToGBUtil':getInstance(),
            AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, UFOGDGameLayer);
            false ->
            ok
        end.


