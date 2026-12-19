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
% import org.allbinary.game.canvas.GD0GDObjectsFactory.Background

-module('GD17727GDNode').
-allbinary_package('org.allbinary.game.canvas.node.action.GD0Action1GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD17727GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD17727GDNode'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGD17727GDNode'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pGD17727GDNode'}, 'TsUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD17727GDNode'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'virtualKeyboardEventHandler_pGD17727GDNode'}, 'VirtualKeyboardEventHandler':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD17727GDNode'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD17727GDNode'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD17727GDNode'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdStrings_pGD17727GDNode'}, 'GDStrings':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD17727GDNode'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD17727GDNode'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'gdUtil_pGD17727GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD17727GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD17727GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globalResources_pGD17727GDNode'}, 'GDGlobalsGDResources':getInstance()),
    erlang:put({This, 'gdGlobalsObjectsFactory_pGD17727GDNode'}, 'GDGlobalsGDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD17727GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD17727GDNode'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD17727GDNode'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD17727GDNode'}, 'GD0SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'scale_pGD17727GDNode'}, erlang:get({'GD0LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'ACTION_AS_STRING_17727_pGD17727GDNode'}, "B: Action nodeId=N83263 - 17727 type=ResizableCapability::ResizableBehavior::SetSize parameters=Background,Resizable,this.gdUtil.SceneWindowWidth() + 30,this.gdUtil.SceneWindowHeight() + 30,"),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 17727),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70193'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70193'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70193', 'BackgroundGDGameLayer'}, {local, ?MODULE, 'N70193', 'Background'}]] end,
        try
        'GDNode':processStats(This),
        try
            BackgroundGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD17727GDNode'}), 'BackgroundGDGameLayerList'}),
            Size = (erlang:get({BackgroundGDGameLayerList, '$class'})):size(BackgroundGDGameLayerList),
            erlang:put({local, ?MODULE, 'N70193', 'BackgroundGDGameLayer'}, undefined),
            erlang:put({local, ?MODULE, 'N70193', 'Background'}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N70193', 'BackgroundGDGameLayer'}, (erlang:get({BackgroundGDGameLayerList, '$class'})):get(BackgroundGDGameLayerList, Index)),
                erlang:put({local, ?MODULE, 'N70193', 'Background'}, erlang:get({erlang:get({local, ?MODULE, 'N70193', 'BackgroundGDGameLayer'}), gdObject})),
                (fun(Target_N70509) -> (erlang:get({Target_N70509, '$class'})):updateSize(Target_N70509, ((fun(Target_N70530) -> (erlang:get({Target_N70530, '$class'})):'SceneWindowWidth'(Target_N70530) end)(erlang:get({This, 'gdUtil_pGD17727GDNode'})) + 30), (trunc((fun(Target_N70561) -> (erlang:get({Target_N70561, '$class'})):'SceneWindowHeight'(Target_N70561) end)(erlang:get({This, 'gdUtil_pGD17727GDNode'}))) + 30)) end)(erlang:get({local, ?MODULE, 'N70193', 'Background'})),
                (fun(Target_N70596) -> (erlang:get({Target_N70596, '$class'})):updateSize(Target_N70596) end)(erlang:get({local, ?MODULE, 'N70193', 'BackgroundGDGameLayer'})),
                (fun(Target_N70616) -> (erlang:get({Target_N70616, '$class'})):setScalable(Target_N70616) end)(erlang:get({local, ?MODULE, 'N70193', 'BackgroundGDGameLayer'})),
                (fun(Target_N70636) -> (erlang:get({Target_N70636, '$class'})):updateGDObject(Target_N70636, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD17727GDNode'}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({local, ?MODULE, 'N70193', 'BackgroundGDGameLayer'}))
            end, allbinary_java:seq(0, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70764) -> (erlang:get({Target_N70764, '$class'})):put(Target_N70764, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_17727_pGD17727GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70193'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processIndex(This, Index) when is_integer(Index) ->
        'GDNode':processStats(This),
        try
            BackgroundGDGameLayerList = erlang:get({erlang:get({This, 'globals_pGD17727GDNode'}), 'BackgroundGDGameLayerList'}),
            BackgroundGDGameLayer = (erlang:get({BackgroundGDGameLayerList, '$class'})):get(BackgroundGDGameLayerList, Index),
            Background = erlang:get({BackgroundGDGameLayer, gdObject}),
            (erlang:get({Background, '$class'})):updateSize(Background, ((fun(Target_N71189) -> (erlang:get({Target_N71189, '$class'})):'SceneWindowWidth'(Target_N71189) end)(erlang:get({This, 'gdUtil_pGD17727GDNode'})) + 30), (trunc((fun(Target_N71220) -> (erlang:get({Target_N71220, '$class'})):'SceneWindowHeight'(Target_N71220) end)(erlang:get({This, 'gdUtil_pGD17727GDNode'}))) + 30)),
            (erlang:get({BackgroundGDGameLayer, '$class'})):updateSize(BackgroundGDGameLayer),
            (erlang:get({BackgroundGDGameLayer, '$class'})):setScalable(BackgroundGDGameLayer),
            (erlang:get({BackgroundGDGameLayer, '$class'})):updateGDObject(BackgroundGDGameLayer, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD17727GDNode'}), globalsGameTickTimeDelayHelper}), timeDelta}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71357) -> (erlang:get({Target_N71357, '$class'})):put(Target_N71357, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_17727_pGD17727GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end,
        true;
processIndex(This, Argument1) ->
    'GDNode':processIndex(This, Argument1).

% throws Exception
processMotion(This, MotionGestureEvent, LastMotionGestureInput) ->
        'GDNode':processMotionStats(This, MotionGestureEvent),
        (erlang:get({This, '$class'})):process(This).

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N71682', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N71693 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N71682', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N71705 -> erlang:put({local, ?MODULE, 'N71682', gameLayerArray}, OutArray_N71705), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N71705) end, OutArrayCall_N71693 end,
        try
            BackgroundGDGameLayer = array:get(8, erlang:get({local, ?MODULE, 'N71682', gameLayerArray})),
            Background = erlang:get({BackgroundGDGameLayer, gdObject}),
            (erlang:get({Background, '$class'})):updateSize(Background, ((fun(Target_N71880) -> (erlang:get({Target_N71880, '$class'})):'SceneWindowWidth'(Target_N71880) end)(erlang:get({This, 'gdUtil_pGD17727GDNode'})) + 30), (trunc((fun(Target_N71911) -> (erlang:get({Target_N71911, '$class'})):'SceneWindowHeight'(Target_N71911) end)(erlang:get({This, 'gdUtil_pGD17727GDNode'}))) + 30)),
            (erlang:get({BackgroundGDGameLayer, '$class'})):updateSize(BackgroundGDGameLayer),
            (erlang:get({BackgroundGDGameLayer, '$class'})):setScalable(BackgroundGDGameLayer),
            (erlang:get({BackgroundGDGameLayer, '$class'})):updateGDObject(BackgroundGDGameLayer, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD17727GDNode'}), globalsGameTickTimeDelayHelper}), timeDelta}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72052) -> (erlang:get({Target_N72052, '$class'})):put(Target_N72052, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({This, 'ACTION_AS_STRING_17727_pGD17727GDNode'})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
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


