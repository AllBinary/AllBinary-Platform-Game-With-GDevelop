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
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Invader2
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Invader3

-module('GD18085GDNode').
-allbinary_package('org.allbinary.game.canvas.node.action.GD0Action1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD18085GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD18085GDNode'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGD18085GDNode'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pGD18085GDNode'}, 'TsUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD18085GDNode'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'virtualKeyboardEventHandler_pGD18085GDNode'}, 'VirtualKeyboardEventHandler':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD18085GDNode'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD18085GDNode'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD18085GDNode'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdStrings_pGD18085GDNode'}, 'GDStrings':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD18085GDNode'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD18085GDNode'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'gdUtil_pGD18085GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD18085GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD18085GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globalResources_pGD18085GDNode'}, 'GDGlobalsGDResources':getInstance()),
    erlang:put({This, 'gdGlobalsObjectsFactory_pGD18085GDNode'}, 'GDGlobalsGDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD18085GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD18085GDNode'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD18085GDNode'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD18085GDNode'}, 'GD0SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'scale_pGD18085GDNode'}, erlang:get({'GD0LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'ACTION_AS_STRING_18085_pGD18085GDNode'}, "B: Action nodeId=N83621 - 18085 type=Create parameters=,Invader3,this.gdUtil.Variable(this.globals.invader3Count) * 64,152,,"),
    erlang:put({This, 'createdGameLayer_pGD18085GDNode'}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 18085),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        GameLayerArray = erlang:get({erlang:get({This, 'gameGlobals_pGD18085GDNode'}), tempGameLayerArray}),
        Invader1GDGameLayer = array:get(4, GameLayerArray),
        Invader1 = erlang:get({Invader1GDGameLayer, gdObject}),
        Invader2GDGameLayer = array:get(5, GameLayerArray),
        Invader2 = erlang:get({Invader2GDGameLayer, gdObject}),
        Invader3GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'Invader3GDGameLayerList'}),
        Invader3 = (fun(Target_N70664) -> (erlang:get({Target_N70664, '$class'})):get(Target_N70664, (trunc(((fun(Target_N70701) -> (erlang:get({Target_N70701, '$class'})):'Invader3Height'(Target_N70701, 0) end)(erlang:get({This, 'imageResources_pGD18085GDNode'}))))), (trunc(((fun(Target_N70747) -> (erlang:get({Target_N70747, '$class'})):'Invader3Height'(Target_N70747, 0) end)(erlang:get({This, 'imageResources_pGD18085GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'INVADER3_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18085GDNode'}), 'Invader3GDObjectFactory'})),
        (erlang:get({Invader3, '$class'})):set(Invader3, erlang:get({erlang:get({This, 'stringUtil_pGD18085GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N70897) -> (erlang:get({Target_N70897, '$class'})):'Variable'(Target_N70897, erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), invader3Count})) end)(erlang:get({This, 'gdUtil_pGD18085GDNode'})) * 64), 152, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader3),
        (erlang:get({This, '$class'})):processEnd(This),
        true.

% throws Exception
processCreate(This) ->
        'GDNode':processStats(This),
        GameLayerArray = erlang:get({erlang:get({This, 'gameGlobals_pGD18085GDNode'}), tempGameLayerArray}),
        Invader1GDGameLayer = array:get(4, GameLayerArray),
        Invader1 = erlang:get({Invader1GDGameLayer, gdObject}),
        Invader2GDGameLayer = array:get(5, GameLayerArray),
        Invader2 = erlang:get({Invader2GDGameLayer, gdObject}),
        Invader3GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'Invader3GDGameLayerList'}),
        Invader3 = (fun(Target_N71542) -> (erlang:get({Target_N71542, '$class'})):get(Target_N71542, (trunc(((fun(Target_N71579) -> (erlang:get({Target_N71579, '$class'})):'Invader3Height'(Target_N71579, 0) end)(erlang:get({This, 'imageResources_pGD18085GDNode'}))))), (trunc(((fun(Target_N71625) -> (erlang:get({Target_N71625, '$class'})):'Invader3Height'(Target_N71625, 0) end)(erlang:get({This, 'imageResources_pGD18085GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'INVADER3_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18085GDNode'}), 'Invader3GDObjectFactory'})),
        (erlang:get({Invader3, '$class'})):set(Invader3, erlang:get({erlang:get({This, 'stringUtil_pGD18085GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N71775) -> (erlang:get({Target_N71775, '$class'})):'Variable'(Target_N71775, erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), invader3Count})) end)(erlang:get({This, 'gdUtil_pGD18085GDNode'})) * 64), 152, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader3),
        true.

% throws Exception
processCreateWithGDObject(This, GdObject) ->
        'GDNode':processCreateStats(This, GdObject),
        StringBuilder = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N71928', 'Invader3GDGameLayer'}, undefined),
        case ((fun(Target_N72050) -> (erlang:get({Target_N72050, '$class'})):size(Target_N72050) end)(erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'Invader3CacheGDGameLayerList'})) < 1) of
            true ->
            case (array:get(6, erlang:get({erlang:get({This, 'gameGlobals_pGD18085GDNode'}), creationIndex})) =:= 'Integer':'MAX_VALUE'()) of
                true ->
                erlang:put({erlang:get({This, 'gameGlobals_pGD18085GDNode'}), creationIndex}, array:set(6, 0, erlang:get({erlang:get({This, 'gameGlobals_pGD18085GDNode'}), creationIndex})));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N71928', 'Invader3GDGameLayer'}, (fun(Target_N72310) -> (erlang:get({Target_N72310, '$class'})):create(Target_N72310, 0, (fun(Target_N72342) -> (erlang:get({Target_N72342, '$class'})):toString(Target_N72342) end)((fun(Target_N72349) -> (erlang:get({Target_N72349, '$class'})):appendint(Target_N72349, trunc(array:get(6, erlang:get({erlang:get({This, 'gameGlobals_pGD18085GDNode'}), creationIndex})))) end)((fun(Target_N72356) -> (erlang:get({Target_N72356, '$class'})):append(Target_N72356, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'INVADER3_OBJECT_NAME'}))))), GdObject, erlang:get({This, 'scale_pGD18085GDNode'}), erlang:get({This, 'scale_pGD18085GDNode'}), erlang:get(allbinary_java:static_key('GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS'))) end)(erlang:get({erlang:get({This, 'resources_pGD18085GDNode'}), 'Invader3GDGameLayerFactory'}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD18085GDNode'}), creationIndex}, array:set(6, (array:get(6, erlang:get({erlang:get({This, 'gameGlobals_pGD18085GDNode'}), creationIndex})) + 1), erlang:get({erlang:get({This, 'gameGlobals_pGD18085GDNode'}), creationIndex})));
            false ->
            erlang:put({local, ?MODULE, 'N71928', 'Invader3GDGameLayer'}, (fun(Target_N72105) -> (erlang:get({Target_N72105, '$class'})):removeAt(Target_N72105, 0) end)(erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'Invader3CacheGDGameLayerList'}))),
            (fun(Target_N72157) -> (erlang:get({Target_N72157, '$class'})):setGDObject(Target_N72157, GdObject) end)(erlang:get({local, ?MODULE, 'N71928', 'Invader3GDGameLayer'}))
        end,
        AbToGBUtil = 'ABToGBUtil':getInstance(),
        AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
        erlang:put({erlang:get({This, 'gameGlobals_pGD18085GDNode'}), tempGameLayerArray}, array:set(6, erlang:get({local, ?MODULE, 'N71928', 'Invader3GDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18085GDNode'}), tempGameLayerArray}))),
        (fun(Target_N72749) -> (erlang:get({Target_N72749, '$class'})):setAllBinaryGameLayerManager(Target_N72749, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N71928', 'Invader3GDGameLayer'})),
        (fun(Target_N72780) -> (erlang:get({Target_N72780, '$class'})):add(Target_N72780, erlang:get({local, ?MODULE, 'N71928', 'Invader3GDGameLayer'})) end)(erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'Invader3GDGameLayerList'})),
        erlang:put({This, 'createdGameLayer_pGD18085GDNode'}, erlang:get({local, ?MODULE, 'N71928', 'Invader3GDGameLayer'})),
        false.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processCreateGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        Invader1GDGameLayer = array:get(4, GameLayerArray),
        Invader1 = erlang:get({Invader1GDGameLayer, gdObject}),
        Invader2GDGameLayer = array:get(5, GameLayerArray),
        Invader2 = erlang:get({Invader2GDGameLayer, gdObject}),
        Invader3GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'Invader3GDGameLayerList'}),
        Invader3 = (fun(Target_N73420) -> (erlang:get({Target_N73420, '$class'})):get(Target_N73420, (trunc(((fun(Target_N73457) -> (erlang:get({Target_N73457, '$class'})):'Invader3Height'(Target_N73457, 0) end)(erlang:get({This, 'imageResources_pGD18085GDNode'}))))), (trunc(((fun(Target_N73503) -> (erlang:get({Target_N73503, '$class'})):'Invader3Height'(Target_N73503, 0) end)(erlang:get({This, 'imageResources_pGD18085GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'INVADER3_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18085GDNode'}), 'Invader3GDObjectFactory'})),
        (erlang:get({Invader3, '$class'})):set(Invader3, erlang:get({erlang:get({This, 'stringUtil_pGD18085GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N73653) -> (erlang:get({Target_N73653, '$class'})):'Variable'(Target_N73653, erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), invader3Count})) end)(erlang:get({This, 'gdUtil_pGD18085GDNode'})) * 64), 152, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader3),
        false;
processCreateGD(This, Argument1) ->
    'GDNode':processCreateGD(This, Argument1).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N73842', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N73853 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N73842', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N73865 -> erlang:put({local, ?MODULE, 'N73842', gameLayerArray}, OutArray_N73865), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73865) end, OutArrayCall_N73853 end,
        try
            Invader1GDGameLayer = array:get(4, erlang:get({local, ?MODULE, 'N73842', gameLayerArray})),
            Invader1 = erlang:get({Invader1GDGameLayer, gdObject}),
            Invader2GDGameLayer = array:get(5, erlang:get({local, ?MODULE, 'N73842', gameLayerArray})),
            Invader2 = erlang:get({Invader2GDGameLayer, gdObject}),
            Invader3GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'Invader3GDGameLayerList'}),
            Invader3 = (fun(Target_N74226) -> (erlang:get({Target_N74226, '$class'})):get(Target_N74226, (trunc(((fun(Target_N74263) -> (erlang:get({Target_N74263, '$class'})):'Invader3Height'(Target_N74263, 0) end)(erlang:get({This, 'imageResources_pGD18085GDNode'}))))), (trunc(((fun(Target_N74309) -> (erlang:get({Target_N74309, '$class'})):'Invader3Height'(Target_N74309, 0) end)(erlang:get({This, 'imageResources_pGD18085GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), 'INVADER3_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18085GDNode'}), 'Invader3GDObjectFactory'})),
            (erlang:get({Invader3, '$class'})):set(Invader3, erlang:get({erlang:get({This, 'stringUtil_pGD18085GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N74459) -> (erlang:get({Target_N74459, '$class'})):'Variable'(Target_N74459, erlang:get({erlang:get({This, 'globals_pGD18085GDNode'}), invader3Count})) end)(erlang:get({This, 'gdUtil_pGD18085GDNode'})) * 64), 152, 6),
            (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader3)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74575) -> (erlang:get({Target_N74575, '$class'})):put(Target_N74575, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_18085_pGD18085GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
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
        case (erlang:get({This, 'createdGameLayer_pGD18085GDNode'}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            Invader3GDGameLayer = erlang:get({This, 'createdGameLayer_pGD18085GDNode'}),
            (erlang:get({Invader3GDGameLayer, '$class'})):updateGDObject(Invader3GDGameLayer, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD18085GDNode'}), globalsGameTickTimeDelayHelper}), timeDelta})),
            AbToGBUtil = 'ABToGBUtil':getInstance(),
            AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, Invader3GDGameLayer);
            false ->
            ok
        end.


