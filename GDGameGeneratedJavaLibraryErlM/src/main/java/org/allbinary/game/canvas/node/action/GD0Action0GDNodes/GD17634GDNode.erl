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

-module('GD17634GDNode').
-allbinary_package('org.allbinary.game.canvas.node.action.GD0Action0GDNodes').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'nullUtil_pGD17634GDNode'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD17634GDNode'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'stringUtil_pGD17634GDNode'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pGD17634GDNode'}, 'TsUtil':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD17634GDNode'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'virtualKeyboardEventHandler_pGD17634GDNode'}, 'VirtualKeyboardEventHandler':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD17634GDNode'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gameTickTimeDelayHelper_pGD17634GDNode'}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, 'gameGlobalsFactory_pGD17634GDNode'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'gdStrings_pGD17634GDNode'}, 'GDStrings':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGD17634GDNode'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD17634GDNode'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    erlang:put({This, 'gdUtil_pGD17634GDNode'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD17634GDNode'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD17634GDNode'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globalResources_pGD17634GDNode'}, 'GDGlobalsGDResources':getInstance()),
    erlang:put({This, 'gdGlobalsObjectsFactory_pGD17634GDNode'}, 'GDGlobalsGDObjectsFactory':getInstance()),
    erlang:put({This, 'globals_pGD17634GDNode'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD17634GDNode'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD17634GDNode'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD17634GDNode'}, 'GD0SpecialAnimationGDResources':getInstance()),
    erlang:put({This, 'scale_pGD17634GDNode'}, erlang:get({'GD0LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'ACTION_AS_STRING_17634_pGD17634GDNode'}, "B: Action nodeId=N83170 - 17634 type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,LandscapeBases,0,0,1,"),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'GDNode':'$init'(This, 17634),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

% throws Exception
process(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70171'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70171'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70171', key}, {local, ?MODULE, 'N70171', index}]] end,
        try
        'GDNode':processStats(This),
        GdLayoutGDNodes = 'GD0SpecialAnimationExternalLayoutGDNodes':getInstance(),
        LAYOUT = "LandscapeBases",
        Size = (fun(Target_N70300) -> (erlang:get({Target_N70300, '$class'})):size(Target_N70300) end)(erlang:get({GdLayoutGDNodes, layoutNameList})),
        erlang:put({local, ?MODULE, 'N70171', key}, undefined),
        erlang:put({local, ?MODULE, 'N70171', index}, 0),
        try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N70171', index}) < Size) of true ->
            erlang:put({local, ?MODULE, 'N70171', key}, (fun(Target_N70416) -> (erlang:get({Target_N70416, '$class'})):get(Target_N70416, erlang:get({local, ?MODULE, 'N70171', index})) end)(erlang:get({GdLayoutGDNodes, layoutNameList}))),
            case ((fun(Target_N70469) -> (erlang:get({Target_N70469, '$class'})):compareTo(Target_N70469, erlang:get({local, ?MODULE, 'N70171', key}), LAYOUT) end)(erlang:get({This, 'tsUtil_pGD17634GDNode'})) =:= 0) of
                true ->
                throw('$break');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N70171', index}, erlang:get({local, ?MODULE, 'N70171', index}) + 1),
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        LayoutGDNode = (fun(Target_N70589) -> (erlang:get({Target_N70589, '$class'})):get(Target_N70589, erlang:get({local, ?MODULE, 'N70171', index})) end)(erlang:get({GdLayoutGDNodes, layoutGDNodeList})),
        (erlang:get({LayoutGDNode, '$class'})):process(LayoutGDNode),
        true
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70171'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processGD(This, GameLayerArray) when (is_tuple(GameLayerArray) orelse GameLayerArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N70729', gameLayerArray}, GameLayerArray),
        begin erlang:erase({'$out_array', 'processGDStats', 1, 1}), erlang:put({'$out_array_taking', 'processGDStats', 1, 1}, true), OutArrayCall_N70740 = 'GDNode':processGDStats(This, erlang:get({local, ?MODULE, 'N70729', gameLayerArray})), erlang:erase({'$out_array_taking', 'processGDStats', 1, 1}), case erlang:erase({'$out_array', 'processGDStats', 1, 1}) of undefined -> ok; OutArray_N70752 -> erlang:put({local, ?MODULE, 'N70729', gameLayerArray}, OutArray_N70752), erlang:put({'$out_array', 'processGD', 1, 1}, OutArray_N70752) end, OutArrayCall_N70740 end,
        (erlang:get({This, '$class'})):process(This);
processGD(This, Argument1) ->
    'GDNode':processGD(This, Argument1).


