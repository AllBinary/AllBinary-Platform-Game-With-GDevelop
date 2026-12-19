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

-module('GD18045GDNode').
-allbinary_package('org.allbinary.game.canvas.node.action.GD0Action1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD18045GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD18045GDNode'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGD18045GDNode'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pGD18045GDNode'}, 'TsUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD18045GDNode'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'virtualKeyboardEventHandler_pGD18045GDNode'}, 'VirtualKeyboardEventHandler':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD18045GDNode'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD18045GDNode'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD18045GDNode'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdStrings_pGD18045GDNode'}, 'GDStrings':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD18045GDNode'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD18045GDNode'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'gdUtil_pGD18045GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD18045GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD18045GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globalResources_pGD18045GDNode'}, 'GDGlobalsGDResources':getInstance()),
    erlang:put({This, 'gdGlobalsObjectsFactory_pGD18045GDNode'}, 'GDGlobalsGDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD18045GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD18045GDNode'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD18045GDNode'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD18045GDNode'}, 'GD0SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'scale_pGD18045GDNode'}, erlang:get({'GD0LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'ACTION_AS_STRING_18045_pGD18045GDNode'}, "B: Action nodeId=N83581 - 18045 type=Create parameters=,Invader2,this.gdUtil.Variable(this.globals.invader2Count) * 64,88,,"),
    erlang:put({This, 'createdGameLayer_pGD18045GDNode'}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 18045),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        GameLayerArray = erlang:get({erlang:get({This, 'gameGlobals_pGD18045GDNode'}), tempGameLayerArray}),
        Invader1GDGameLayer = array:get(4, GameLayerArray),
        Invader1 = erlang:get({Invader1GDGameLayer, gdObject}),
        Invader2GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'Invader2GDGameLayerList'}),
        Invader2 = (fun(Target_N70510) -> (erlang:get({Target_N70510, '$class'})):get(Target_N70510, (trunc(((fun(Target_N70547) -> (erlang:get({Target_N70547, '$class'})):'Invader2Height'(Target_N70547, 0) end)(erlang:get({This, 'imageResources_pGD18045GDNode'}))))), (trunc(((fun(Target_N70593) -> (erlang:get({Target_N70593, '$class'})):'Invader2Height'(Target_N70593, 0) end)(erlang:get({This, 'imageResources_pGD18045GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'INVADER2_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18045GDNode'}), 'Invader2GDObjectFactory'})),
        (erlang:get({Invader2, '$class'})):set(Invader2, erlang:get({erlang:get({This, 'stringUtil_pGD18045GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N70743) -> (erlang:get({Target_N70743, '$class'})):'Variable'(Target_N70743, erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), invader2Count})) end)(erlang:get({This, 'gdUtil_pGD18045GDNode'})) * 64), 88, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader2),
        (erlang:get({This, '$class'})):processEnd(This),
        true.

% throws Exception
processCreate(This) ->
        'GDNode':processStats(This),
        GameLayerArray = erlang:get({erlang:get({This, 'gameGlobals_pGD18045GDNode'}), tempGameLayerArray}),
        Invader1GDGameLayer = array:get(4, GameLayerArray),
        Invader1 = erlang:get({Invader1GDGameLayer, gdObject}),
        Invader2GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'Invader2GDGameLayerList'}),
        Invader2 = (fun(Target_N71256) -> (erlang:get({Target_N71256, '$class'})):get(Target_N71256, (trunc(((fun(Target_N71293) -> (erlang:get({Target_N71293, '$class'})):'Invader2Height'(Target_N71293, 0) end)(erlang:get({This, 'imageResources_pGD18045GDNode'}))))), (trunc(((fun(Target_N71339) -> (erlang:get({Target_N71339, '$class'})):'Invader2Height'(Target_N71339, 0) end)(erlang:get({This, 'imageResources_pGD18045GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'INVADER2_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18045GDNode'}), 'Invader2GDObjectFactory'})),
        (erlang:get({Invader2, '$class'})):set(Invader2, erlang:get({erlang:get({This, 'stringUtil_pGD18045GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N71489) -> (erlang:get({Target_N71489, '$class'})):'Variable'(Target_N71489, erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), invader2Count})) end)(erlang:get({This, 'gdUtil_pGD18045GDNode'})) * 64), 88, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader2),
        true.

% throws Exception
processCreateWithGDObject(This, GdObject) ->
        'GDNode':processCreateStats(This, GdObject),
        StringBuilder = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N71642', 'Invader2GDGameLayer'}, undefined),
        case ((fun(Target_N71764) -> (erlang:get({Target_N71764, '$class'})):size(Target_N71764) end)(erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'Invader2CacheGDGameLayerList'})) < 1) of
            true ->
            case (array:get(5, erlang:get({erlang:get({This, 'gameGlobals_pGD18045GDNode'}), creationIndex})) =:= 'Integer':'MAX_VALUE'()) of
                true ->
                erlang:put({erlang:get({This, 'gameGlobals_pGD18045GDNode'}), creationIndex}, array:set(5, 0, erlang:get({erlang:get({This, 'gameGlobals_pGD18045GDNode'}), creationIndex})));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N71642', 'Invader2GDGameLayer'}, (fun(Target_N72024) -> (erlang:get({Target_N72024, '$class'})):create(Target_N72024, 0, (fun(Target_N72056) -> (erlang:get({Target_N72056, '$class'})):toString(Target_N72056) end)((fun(Target_N72063) -> (erlang:get({Target_N72063, '$class'})):appendint(Target_N72063, trunc(array:get(5, erlang:get({erlang:get({This, 'gameGlobals_pGD18045GDNode'}), creationIndex})))) end)((fun(Target_N72070) -> (erlang:get({Target_N72070, '$class'})):append(Target_N72070, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'INVADER2_OBJECT_NAME'}))))), GdObject, erlang:get({This, 'scale_pGD18045GDNode'}), erlang:get({This, 'scale_pGD18045GDNode'}), erlang:get(allbinary_java:static_key('GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS'))) end)(erlang:get({erlang:get({This, 'resources_pGD18045GDNode'}), 'Invader2GDGameLayerFactory'}))),
            erlang:put({erlang:get({This, 'gameGlobals_pGD18045GDNode'}), creationIndex}, array:set(5, (array:get(5, erlang:get({erlang:get({This, 'gameGlobals_pGD18045GDNode'}), creationIndex})) + 1), erlang:get({erlang:get({This, 'gameGlobals_pGD18045GDNode'}), creationIndex})));
            false ->
            erlang:put({local, ?MODULE, 'N71642', 'Invader2GDGameLayer'}, (fun(Target_N71819) -> (erlang:get({Target_N71819, '$class'})):removeAt(Target_N71819, 0) end)(erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'Invader2CacheGDGameLayerList'}))),
            (fun(Target_N71871) -> (erlang:get({Target_N71871, '$class'})):setGDObject(Target_N71871, GdObject) end)(erlang:get({local, ?MODULE, 'N71642', 'Invader2GDGameLayer'}))
        end,
        AbToGBUtil = 'ABToGBUtil':getInstance(),
        AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
        erlang:put({erlang:get({This, 'gameGlobals_pGD18045GDNode'}), tempGameLayerArray}, array:set(5, erlang:get({local, ?MODULE, 'N71642', 'Invader2GDGameLayer'}), erlang:get({erlang:get({This, 'gameGlobals_pGD18045GDNode'}), tempGameLayerArray}))),
        (fun(Target_N72463) -> (erlang:get({Target_N72463, '$class'})):setAllBinaryGameLayerManager(Target_N72463, AllBinaryGameLayerManager) end)(erlang:get({local, ?MODULE, 'N71642', 'Invader2GDGameLayer'})),
        (fun(Target_N72494) -> (erlang:get({Target_N72494, '$class'})):add(Target_N72494, erlang:get({local, ?MODULE, 'N71642', 'Invader2GDGameLayer'})) end)(erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'Invader2GDGameLayerList'})),
        erlang:put({This, 'createdGameLayer_pGD18045GDNode'}, erlang:get({local, ?MODULE, 'N71642', 'Invader2GDGameLayer'})),
        false.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processCreateGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        Invader1GDGameLayer = array:get(4, GameLayerArray),
        Invader1 = erlang:get({Invader1GDGameLayer, gdObject}),
        Invader2GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'Invader2GDGameLayerList'}),
        Invader2 = (fun(Target_N73002) -> (erlang:get({Target_N73002, '$class'})):get(Target_N73002, (trunc(((fun(Target_N73039) -> (erlang:get({Target_N73039, '$class'})):'Invader2Height'(Target_N73039, 0) end)(erlang:get({This, 'imageResources_pGD18045GDNode'}))))), (trunc(((fun(Target_N73085) -> (erlang:get({Target_N73085, '$class'})):'Invader2Height'(Target_N73085, 0) end)(erlang:get({This, 'imageResources_pGD18045GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'INVADER2_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18045GDNode'}), 'Invader2GDObjectFactory'})),
        (erlang:get({Invader2, '$class'})):set(Invader2, erlang:get({erlang:get({This, 'stringUtil_pGD18045GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N73235) -> (erlang:get({Target_N73235, '$class'})):'Variable'(Target_N73235, erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), invader2Count})) end)(erlang:get({This, 'gdUtil_pGD18045GDNode'})) * 64), 88, 6),
        (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader2),
        false;
processCreateGD(This, Argument1) ->
    'GDNode':processCreateGD(This, Argument1).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N73424', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N73435 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N73424', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N73447 -> erlang:put({local, ?MODULE, 'N73424', gameLayerArray}, OutArray_N73447), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N73447) end, OutArrayCall_N73435 end,
        try
            Invader1GDGameLayer = array:get(4, erlang:get({local, ?MODULE, 'N73424', gameLayerArray})),
            Invader1 = erlang:get({Invader1GDGameLayer, gdObject}),
            Invader2GDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'Invader2GDGameLayerList'}),
            Invader2 = (fun(Target_N73676) -> (erlang:get({Target_N73676, '$class'})):get(Target_N73676, (trunc(((fun(Target_N73713) -> (erlang:get({Target_N73713, '$class'})):'Invader2Height'(Target_N73713, 0) end)(erlang:get({This, 'imageResources_pGD18045GDNode'}))))), (trunc(((fun(Target_N73759) -> (erlang:get({Target_N73759, '$class'})):'Invader2Height'(Target_N73759, 0) end)(erlang:get({This, 'imageResources_pGD18045GDNode'}))))), erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), 'INVADER2_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD18045GDNode'}), 'Invader2GDObjectFactory'})),
            (erlang:get({Invader2, '$class'})):set(Invader2, erlang:get({erlang:get({This, 'stringUtil_pGD18045GDNode'}), 'EMPTY_STRING'}), ((fun(Target_N73909) -> (erlang:get({Target_N73909, '$class'})):'Variable'(Target_N73909, erlang:get({erlang:get({This, 'globals_pGD18045GDNode'}), invader2Count})) end)(erlang:get({This, 'gdUtil_pGD18045GDNode'})) * 64), 88, 6),
            (erlang:get({This, '$class'})):processCreateWithGDObject(This, Invader2)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74025) -> (erlang:get({Target_N74025, '$class'})):put(Target_N74025, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_18045_pGD18045GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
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
        case (erlang:get({This, 'createdGameLayer_pGD18045GDNode'}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            Invader2GDGameLayer = erlang:get({This, 'createdGameLayer_pGD18045GDNode'}),
            (erlang:get({Invader2GDGameLayer, '$class'})):updateGDObject(Invader2GDGameLayer, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD18045GDNode'}), globalsGameTickTimeDelayHelper}), timeDelta})),
            AbToGBUtil = 'ABToGBUtil':getInstance(),
            AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
            (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, Invader2GDGameLayer);
            false ->
            ok
        end.


