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

-module('GD21037GDNode').
-allbinary_package('org.allbinary.game.canvas.node.action.GD0Action1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD21037GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD21037GDNode'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGD21037GDNode'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pGD21037GDNode'}, 'TsUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD21037GDNode'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'virtualKeyboardEventHandler_pGD21037GDNode'}, 'VirtualKeyboardEventHandler':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD21037GDNode'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD21037GDNode'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD21037GDNode'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdStrings_pGD21037GDNode'}, 'GDStrings':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD21037GDNode'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD21037GDNode'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'gdUtil_pGD21037GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD21037GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD21037GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globalResources_pGD21037GDNode'}, 'GDGlobalsGDResources':getInstance()),
    erlang:put({This, 'gdGlobalsObjectsFactory_pGD21037GDNode'}, 'GDGlobalsGDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD21037GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD21037GDNode'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD21037GDNode'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD21037GDNode'}, 'GD0SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'scale_pGD21037GDNode'}, erlang:get({'GD0LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'ACTION_AS_STRING_21037_pGD21037GDNode'}, "B: Action nodeId=N86573 - 21037 type=Scene parameters=,Phase1,,"),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 21037),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        'GDNode':processStats(This),
        try
            InputOnNewScene = (erlang:get({erlang:get({This, 'gameGlobalsFactory_pGD21037GDNode'}), newDisplaybleTime}) > (erlang:get({erlang:get({This, 'gameTickTimeDelayHelper_pGD21037GDNode'}), startTime}) - 250)),
            case erlang:get({erlang:get({This, 'gameGlobalsFactory_pGD21037GDNode'}), newCanvas}) of
                true ->
                (fun(Target_N70697) -> (erlang:get({Target_N70697, '$class'})):putF(Target_N70697, allbinary_java:string_concat([erlang:get({erlang:get({This, 'gdStrings_pGD21037GDNode'}), 'CANVAS_NEW'}), erlang:get({This, 'ACTION_AS_STRING_21037_pGD21037GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false ->
                case InputOnNewScene of
                true ->
                (fun(Target_N70606) -> (erlang:get({Target_N70606, '$class'})):putF(Target_N70606, allbinary_java:string_concat([erlang:get({erlang:get({This, 'gdStrings_pGD21037GDNode'}), 'SCENE_NEW'}), erlang:get({This, 'ACTION_AS_STRING_21037_pGD21037GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false ->
                (fun(Target_N70329) -> (erlang:get({Target_N70329, '$class'})):putF(Target_N70329, erlang:get({This, 'ACTION_AS_STRING_21037_pGD21037GDNode'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N70388) -> (erlang:get({Target_N70388, '$class'})):clear(Target_N70388) end)('PathFindingThreadPool':getInstance()),
                AbToGBUtil = 'ABToGBUtil':getInstance(),
                AbCanvas = erlang:get({AbToGBUtil, abCanvas}),
                (fun(Target_N70528) -> (erlang:get({Target_N70528, '$class'})):commandAction(Target_N70528, erlang:get({'GDGameCommandFactory':getInstance(), 'PHASE1_GD_LAYOUT'}), 'ProgressCanvasFactory':getInstance()) end)((erlang:get({AbCanvas, '$class'})):getCustomCommandListener(AbCanvas))
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70803) -> (erlang:get({Target_N70803, '$class'})):put(Target_N70803, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_21037_pGD21037GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true.

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N71109', gameLayerArray}, GameLayerArray),
        try
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N71120 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N71109', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N71132 -> erlang:put({local, ?MODULE, 'N71109', gameLayerArray}, OutArray_N71132), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N71132) end, OutArrayCall_N71120 end,
        try
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71185) -> (erlang:get({Target_N71185, '$class'})):put(Target_N71185, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_21037_pGD21037GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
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


