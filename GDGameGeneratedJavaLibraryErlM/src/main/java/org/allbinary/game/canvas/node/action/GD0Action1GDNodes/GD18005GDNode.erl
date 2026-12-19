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
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Invader1

-module('GD18005GDNode').
-allbinary_package('org.allbinary.game.canvas.node.action.GD0Action1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD18005GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD18005GDNode'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGD18005GDNode'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pGD18005GDNode'}, 'TsUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD18005GDNode'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'virtualKeyboardEventHandler_pGD18005GDNode'}, 'VirtualKeyboardEventHandler':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD18005GDNode'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD18005GDNode'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD18005GDNode'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdStrings_pGD18005GDNode'}, 'GDStrings':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD18005GDNode'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD18005GDNode'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'gdUtil_pGD18005GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD18005GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD18005GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globalResources_pGD18005GDNode'}, 'GDGlobalsGDResources':getInstance()),
    erlang:put({This, 'gdGlobalsObjectsFactory_pGD18005GDNode'}, 'GDGlobalsGDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD18005GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD18005GDNode'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD18005GDNode'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD18005GDNode'}, 'GD0SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'scale_pGD18005GDNode'}, erlang:get({'GD0LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'ACTION_AS_STRING_18005_pGD18005GDNode'}, "B: Action nodeId=N83541 - 18005 type=Create parameters=,Invader1,this.gdUtil.Variable(this.globals.invader1Count) * 64,24,,"),
    erlang:put({This, 'createdGameLayer_pGD18005GDNode'}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 18005),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        GameLayerArray = erlang:get({erlang:get({This, 'gameGlobals_pGD18005GDNode'}), tempGameLayerArray}),
        Invader1GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'Invader1GDGameLayerList'}),
        Invader1 = (fun(Target_N70356) -> (erlang:get({Target_N70356, '$class'})):get(Target_N70356, (trunc(((fun(Target_N70393) -> (erlang:get({Target_N70393, '$class'})):'Invader1Height'(Target_N70393, 0) end)(erlang:get({This, 'imageResources_pGD18005GDNode'}))))), (trunc(((fun(Target_N70439) -> (erlang:get({Target_N70439, '$class'})):'Invader1Height'(Target_N70439, 0) end)(erlang:get({This, 'imageResources_pGD18005GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'INVADER1_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18005GDNode'}), 'Invader1GDObjectFactory'})),
        (erlang:get({Invader1, '$class'})):set(Invader1, erlang:get({erlang:get({This, 'stringUtil_pGD18005GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N70589) -> (erlang:get({Target_N70589, '$class'})):'Variable'(Target_N70589, erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), invader1Count})) end)(erlang:get({This, 'gdUtil_pGD18005GDNode'})) * 64), 24, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader1),
        (erlang:get({This, '$class'})):processEnd(This),
        true.

% throws Exception
processCreate(This) ->
        'GDNode':processStats(This),
        GameLayerArray = erlang:get({erlang:get({This, 'gameGlobals_pGD18005GDNode'}), tempGameLayerArray}),
        Invader1GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'Invader1GDGameLayerList'}),
        Invader1 = (fun(Target_N70970) -> (erlang:get({Target_N70970, '$class'})):get(Target_N70970, (trunc(((fun(Target_N71007) -> (erlang:get({Target_N71007, '$class'})):'Invader1Height'(Target_N71007, 0) end)(erlang:get({This, 'imageResources_pGD18005GDNode'}))))), (trunc(((fun(Target_N71053) -> (erlang:get({Target_N71053, '$class'})):'Invader1Height'(Target_N71053, 0) end)(erlang:get({This, 'imageResources_pGD18005GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'INVADER1_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18005GDNode'}), 'Invader1GDObjectFactory'})),
        (erlang:get({Invader1, '$class'})):set(Invader1, erlang:get({erlang:get({This, 'stringUtil_pGD18005GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N71203) -> (erlang:get({Target_N71203, '$class'})):'Variable'(Target_N71203, erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), invader1Count})) end)(erlang:get({This, 'gdUtil_pGD18005GDNode'})) * 64), 24, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader1),
        true.

% throws Exception
processCreateWithGDObject(This, GdObject) ->
        'GDNode':processCreateStats(This, GdObject),
        StringBuilder = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N71356', 'Invader1GDGameLayer'}, undefined),
        case ((fun(Target_N71478) -> (erlang:get({Target_N71478, '$class'})):size(Target_N71478) end)(erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'Invader1CacheGDGameLayerList'})) < 1) of
            true ->
            case (array:get(4, erlang:get({erlang:get({This, 'gameGlobals_pGD18005GDNode'}), creationIndex})) =:= 'Integer':'MAX_VALUE'()) of
                true ->
                erlang:put({erlang:get({This, 'gameGlobals_pGD18005GDNode'}), creationIndex}, array:set(4, 0, erlang:get({erlang:get({This, 'gameGlobals_pGD18005GDNode'}), creationIndex})));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N71356', 'Invader1GDGameLayer'}, (fun(Target_N71738) -> (erlang:get({Target_N71738, '$class'})):create(Target_N71738, 0, (fun(Target_N71770) -> (erlang:get({Target_N71770, '$class'})):toString(Target_N71770) end)((fun(Target_N71777) -> (erlang:get({Target_N71777, '$class'})):appendint(Target_N71777, trunc(array:get(4, erlang:get({erlang:get({This, 'gameGlobals_pGD18005GDNode'}), creationIndex})))) end)((fun(Target_N71784) -> (erlang:get({Target_N71784, '$class'})):append(Target_N71784, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'INVADER1_OBJECT_NAME'}))))), GdObject, erlang:get({This, 'scale_pGD18005GDNode'}), erlang:get({This, 'scale_pGD18005GDNode'}), erlang:get(allbinary_java:static_key('GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS'))) end)(erlang:get({erlang:get({This, 'resources_pGD18005GDNode'}), 'Invader1GDGameLayerFactory'}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD18005GDNode'}), creationIndex}, array:set(4, (array:get(4, erlang:get({erlang:get({This, 'gameGlobals_pGD18005GDNode'}), creationIndex})) + 1), erlang:get({erlang:get({This, 'gameGlobals_pGD18005GDNode'}), creationIndex})));
            false ->
            erlang:put({local, ?MODULE, 'N71356', 'Invader1GDGameLayer'}, (fun(Target_N71533) -> (erlang:get({Target_N71533, '$class'})):removeAt(Target_N71533, 0) end)(erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'Invader1CacheGDGameLayerList'}))),
            (fun(Target_N71585) -> (erlang:get({Target_N71585, '$class'})):setGDObject(Target_N71585, GdObject) end)(erlang:get({local, ?MODULE, 'N71356', 'Invader1GDGameLayer'}))
        end,
        AbToGBUtil = 'ABToGBUtil':getInstance(),
        AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
        erlang:put({erlang:get({This, 'gameGlobals_pGD18005GDNode'}), tempGameLayerArray}, array:set(4, erlang:get({local, ?MODULE, 'N71356', 'Invader1GDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18005GDNode'}), tempGameLayerArray}))),
        (fun(Target_N72177) -> (erlang:get({Target_N72177, '$class'})):setAllBinaryGameLayerManager(Target_N72177, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N71356', 'Invader1GDGameLayer'})),
        (fun(Target_N72208) -> (erlang:get({Target_N72208, '$class'})):add(Target_N72208, erlang:get({local, ?MODULE, 'N71356', 'Invader1GDGameLayer'})) end)(erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'Invader1GDGameLayerList'})),
        erlang:put({This, 'createdGameLayer_pGD18005GDNode'}, erlang:get({local, ?MODULE, 'N71356', 'Invader1GDGameLayer'})),
        false.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processCreateGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        Invader1GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'Invader1GDGameLayerList'}),
        Invader1 = (fun(Target_N72584) -> (erlang:get({Target_N72584, '$class'})):get(Target_N72584, (trunc(((fun(Target_N72621) -> (erlang:get({Target_N72621, '$class'})):'Invader1Height'(Target_N72621, 0) end)(erlang:get({This, 'imageResources_pGD18005GDNode'}))))), (trunc(((fun(Target_N72667) -> (erlang:get({Target_N72667, '$class'})):'Invader1Height'(Target_N72667, 0) end)(erlang:get({This, 'imageResources_pGD18005GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'INVADER1_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18005GDNode'}), 'Invader1GDObjectFactory'})),
        (erlang:get({Invader1, '$class'})):set(Invader1, erlang:get({erlang:get({This, 'stringUtil_pGD18005GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N72817) -> (erlang:get({Target_N72817, '$class'})):'Variable'(Target_N72817, erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), invader1Count})) end)(erlang:get({This, 'gdUtil_pGD18005GDNode'})) * 64), 24, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader1),
        false;
processCreateGD(This, Argument1) ->
    'GDNode':processCreateGD(This, Argument1).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N73006', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N73017 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N73006', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N73029 -> erlang:put({local, ?MODULE, 'N73006', gameLayerArray}, OutArray_N73029), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73029) end, OutArrayCall_N73017 end,
        try
            Invader1GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'Invader1GDGameLayerList'}),
            Invader1 = (fun(Target_N73126) -> (erlang:get({Target_N73126, '$class'})):get(Target_N73126, (trunc(((fun(Target_N73163) -> (erlang:get({Target_N73163, '$class'})):'Invader1Height'(Target_N73163, 0) end)(erlang:get({This, 'imageResources_pGD18005GDNode'}))))), (trunc(((fun(Target_N73209) -> (erlang:get({Target_N73209, '$class'})):'Invader1Height'(Target_N73209, 0) end)(erlang:get({This, 'imageResources_pGD18005GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), 'INVADER1_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18005GDNode'}), 'Invader1GDObjectFactory'})),
            (erlang:get({Invader1, '$class'})):set(Invader1, erlang:get({erlang:get({This, 'stringUtil_pGD18005GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N73359) -> (erlang:get({Target_N73359, '$class'})):'Variable'(Target_N73359, erlang:get({erlang:get({This, 'globals_pGD18005GDNode'}), invader1Count})) end)(erlang:get({This, 'gdUtil_pGD18005GDNode'})) * 64), 24, 6),
            (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader1)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73475) -> (erlang:get({Target_N73475, '$class'})):put(Target_N73475, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_18005_pGD18005GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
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
        case (erlang:get({This, 'createdGameLayer_pGD18005GDNode'}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            Invader1GDGameLayer = erlang:get({This, 'createdGameLayer_pGD18005GDNode'}),
            (erlang:get({Invader1GDGameLayer, '$class'})):updateGDObject(Invader1GDGameLayer, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD18005GDNode'}), globalsGameTickTimeDelayHelper}), timeDelta})),
            AbToGBUtil = 'ABToGBUtil':getInstance(),
            AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, Invader1GDGameLayer);
            false ->
            ok
        end.


