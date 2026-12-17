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
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.NullCommandListener
% import org.allbinary.game.init.GDGameStaticInitializerFactory
% import org.allbinary.game.state.GameStateFactory
% import org.allbinary.input.accelerometer.AccelerometerSensorFactory
% import org.allbinary.input.gyro.AllBinaryOrientationSensor
% import org.allbinary.input.gyro.GyroSensorFactory
% import org.allbinary.media.audio.GDGameSoundsFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
% import org.allbinary.game.GameInfo
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.game.IntermissionFactory
% import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
% import org.allbinary.game.combat.canvas.CombatGameCanvas
% import org.allbinary.game.configuration.GameSpeed
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeature
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.game.configuration.feature.TouchFeatureFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
% import org.allbinary.game.displayable.canvas.StartIntermissionPaintable
% import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.PlayerGameInputGameLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.score.BasicHighScoresFactory
% import org.allbinary.game.state.GameState
% import org.allbinary.game.tick.OptimizedTickableLayerProcessor
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.input.motion.button.BaseTouchInput
% import org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder
% import org.allbinary.input.motion.button.GDGameTouchButtonsBuilder
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.media.AllBinaryVibration
% import org.allbinary.media.audio.AllBinaryMediaManager
% import org.allbinary.media.audio.PlayerQueue
% import org.allbinary.media.audio.PrimaryPlayerQueueFactory
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.time.TimeDelayHelper

-module('GDGameGameCanvas').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryGameCanvas']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryGameCanvas', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'WAIT_pGDGameGameCanvas'}, (fun(Target_N67154) -> (erlang:get({Target_N67154, '$class'})):getDelay(Target_N67154) end)('GameSpeed':getInstance())),
    erlang:put({This, 'portion_pGDGameGameCanvas'}, 4),
    allbinary_java:init_field(This, 'abeClientInformation_pGDGameGameCanvas', undefined),
    erlang:put({This, 'gamePerformanceInitUpdatePaintable_pGDGameGameCanvas'}, 'GamePerformanceInitUpdatePaintable':new()),
    erlang:put({This, 'gyroOrientationSensor_pGDGameGameCanvas'}, 'GyroSensorFactory':getInstance()),
    erlang:put({This, 'accelerometerOrientationSensor_pGDGameGameCanvas'}, 'AccelerometerSensorFactory':getInstance()),
    erlang:put({This, 'playerTimeDelayHelper_pGDGameGameCanvas'}, 'TimeDelayHelper':new(2000)),
    erlang:put({This, 'primaryPlayerQueue_pGDGameGameCanvas'}, 'PrimaryPlayerQueueFactory':getInstance()),
    erlang:put({This, 'secondaryPlayerQueue_pGDGameGameCanvas'}, 'SecondaryPlayerQueueFactory':getInstance()),
    erlang:put({This, 'features_pGDGameGameCanvas'}, 'Features':getInstance()),
    erlang:put({This, 'soundGameFeature_pGDGameGameCanvas'}, erlang:get({'GameFeatureFactory':getInstance(), 'SOUND'})),
    ok.


new(AbeClientInformation, CommandListener, AllBinaryGameLayerManager) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, CommandListener, AllBinaryGameLayerManager),
    This.

'$init'(This, AbeClientInformation, CommandListener, AllBinaryGameLayerManager) ->
        'AllBinaryGameCanvas':'$init'(This, CommandListener, AllBinaryGameLayerManager, 'BasicHighScoresFactory':new(AbeClientInformation, 'GDGameSoftwareInfo':getInstance()), 'GDGameStaticInitializerFactory':new(), false),
        init_fields(This),
        erlang:put({This, 'abeClientInformation_pGDGameGameCanvas'}, AbeClientInformation).

initSpecialPaint(This) ->
        'AllBinaryGameCanvas':initSpecialPaint(This),
        ok % Java nested type GDStartIntermissionPaintable: move it to its own module
,
        (erlang:get({This, '$class'})):setStartIntermissionPaintable(This, 'GDStartIntermissionPaintable':new(This)).

% throws Exception
mediaInit(This) ->
        (fun(Target_N67802) -> (erlang:get({Target_N67802, '$class'})):putF(Target_N67802, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "mediaInit") end)(erlang:get({This, logUtil})),
        'AllBinaryMediaManager':init('GDGameSoundsFactory':getInstance()).

% throws Exception
updateTouch(This) ->
        GameInfo = (fun(Target_N67948) -> (erlang:get({Target_N67948, '$class'})):getGameInfo(Target_N67948) end)(erlang:get({This, gameLayerManager})),
        case ((erlang:get({GameInfo, '$class'})):getGameType(GameInfo) =/= erlang:get({'GameTypeFactory':getInstance(), 'BOT'})) of
            true ->
            erlang:put({local, ?MODULE, 'N67929', nextTouchInputFactory}, 'GDGameTouchButtonsBuilder':getInstance((erlang:get({This, '$class'})):getSensorGameUpdateProcessor(This))),
            case (fun(Target_N68096) -> (erlang:get({Target_N68096, '$class'})):isFeature(Target_N68096, erlang:get({'TouchFeatureFactory':getInstance(), 'AUTO_HIDE_SHOW_SCREEN_BUTTONS'})) end)('Features':getInstance()) of
                true ->
                case (((erlang:get({GameInfo, '$class'})):getCurrentLevel(GameInfo) - (erlang:get({This, '$class'})):getStartLevel(This)) >= 1) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67929', nextTouchInputFactory}, 'GDGameNeededTouchButtonsBuilder':getInstance((erlang:get({This, '$class'})):getSensorGameUpdateProcessor(This)));
                    false -> ok
                end;
                false -> ok
            end,
            (erlang:get({This, '$class'})):updateCurrentTouchInputFactory(This, erlang:get({local, ?MODULE, 'N67929', nextTouchInputFactory}));
            false -> ok
        end.

% throws Exception
initConfigurable(This, AbeClientInformation) ->
        try
        try
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            case (fun(Target_N68395) -> (erlang:get({Target_N68395, '$class'})):isChanged(Target_N68395) end)('ChangedGameFeatureListener':getInstance()) of
                true ->
                'AllBinaryGameCanvas':initConfigurable(This, AbeClientInformation),
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGameGameCanvas'}), "Group Manager"),
                (fun(Target_N68529) -> (erlang:get({Target_N68529, '$class'})):init(Target_N68529, 3) end)('GroupLayerManagerListener':getInstance()),
                'AllBinaryVibration':init(),
                (fun(Target_N68584) -> (erlang:get({Target_N68584, '$class'})):setChanged(Target_N68584, false) end)('ChangedGameFeatureListener':getInstance()),
                case (not (erlang:get({This, '$class'})):isRunning(This)) of
                    true ->
                    throw({'$return', ok});
                    false -> ok
                end;
                false ->
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 4, "Skipping Configurable")
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68668) -> (erlang:get({Target_N68668, '$class'})):put(Target_N68668, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "initConfigurable", E) end)(erlang:get({This, logUtil}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
threadInit(This) ->
        try
        try
            Portion = 60,
            'AllBinaryGameCanvas':initApp(This, erlang:get({This, 'abeClientInformation_pGDGameGameCanvas'})),
            case (not (erlang:get({This, '$class'})):isRunning(This)) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            case (not (erlang:get({This, '$class'})):isInitialized(This)) of
                true ->
                case (not (erlang:get({This, '$class'})):isRunning(This)) of
                    true ->
                    throw({'$return', ok});
                    false -> ok
                end,
                ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGameGameCanvas'}), "Main Processors"),
                (erlang:get({This, '$class'})):setWait(This, erlang:get({This, 'WAIT_pGDGameGameCanvas'})),
                (erlang:get({This, '$class'})):loadState(This),
                List = 'BasicArrayListD':new(),
                Features = 'Features':getInstance(),
                GameFeatureFactory = 'GameFeatureFactory':getInstance(),
                case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'ARTIFICIAL_INTELLEGENCE_PROCESSOR'})) of
                    true ->
                    (erlang:get({List, '$class'})):add(List, 'OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer':new());
                    false -> ok
                end,
                case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'GAME_INPUT_LAYER_PROCESSOR'})) of
                    true ->
                    (erlang:get({List, '$class'})):add(List, 'OptimizedGameInputLayerProcessorForCollidableLayer':new());
                    false -> ok
                end,
                case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'COLLIDABLE_INTERFACE_LAYER_PROCESSOR'})) of
                    true ->
                    (erlang:get({List, '$class'})):add(List, 'OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer':new());
                    false -> ok
                end,
                case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'TICKABLE_LAYER_PROCESSOR'})) of
                    true ->
                    (erlang:get({List, '$class'})):add(List, 'OptimizedTickableLayerProcessor':new());
                    false -> ok
                end,
                (fun(Target_N69557) -> (erlang:get({Target_N69557, '$class'})):setLayerProcessorList(Target_N69557, List) end)(erlang:get({This, gameLayerManager})),
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGameGameCanvas'}), "Initializing Game");
                false -> ok
            end,
            (erlang:get({This, '$class'})):buildGameInit(This, false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69666) -> (erlang:get({Target_N69666, '$class'})):put(Target_N69666, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "_init", E) end)(erlang:get({This, logUtil}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
buildGameInit(This, IsProgress) when is_boolean(IsProgress) ->
        try
        (erlang:get({This, '$class'})):loadResources(This, (fun(Target_N69807) -> (erlang:get({Target_N69807, '$class'})):getCurrentLevel(Target_N69807) end)((fun(Target_N69814) -> (erlang:get({Target_N69814, '$class'})):getGameInfo(Target_N69814) end)(erlang:get({This, gameLayerManager})))),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N69784', portion}, 30),
        case (IsProgress andalso (erlang:get({This, '$class'})):isMainCanvas(This)) of
            true ->
            (erlang:get({ProgressCanvas, '$class'})):start(ProgressCanvas),
            (fun(Target_N69962) -> (erlang:get({Target_N69962, '$class'})):commandAction(Target_N69962, erlang:get({'MyCommandsFactory':getInstance(), 'SET_DISPLAYABLE'}), ProgressCanvas) end)((erlang:get({This, '$class'})):getCustomCommandListener(This)),
            erlang:put({local, ?MODULE, 'N69784', portion}, 4);
            false -> ok
        end,
        (fun(Target_N70048) -> (erlang:get({Target_N70048, '$class'})):clear(Target_N70048) end)('PrimaryPlayerQueueFactory':getInstance()),
        (fun(Target_N70080) -> (erlang:get({Target_N70080, '$class'})):clear(Target_N70080) end)('SecondaryPlayerQueueFactory':getInstance()),
        (fun(Target_N70108) -> (erlang:get({Target_N70108, '$class'})):cleanup(Target_N70108) end)(erlang:get({This, gameLayerManager})),
        case (not (erlang:get({This, '$class'})):isRunning(This)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGameGameCanvas'}), "Building Game Level"),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGameGameCanvas'}), "Set Background"),
        case (not (erlang:get({This, '$class'})):isRunning(This)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (fun(Target_N70279) -> (erlang:get({Target_N70279, '$class'})):append(Target_N70279, 'PlayerGameInputGameLayer':new(0)) end)(erlang:get({This, gameLayerManager})),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGameGameCanvas'}), "Ending Custom Build"),
        case ((fun(Target_N70366) -> (erlang:get({Target_N70366, '$class'})):getGameType(Target_N70366) end)((fun(Target_N70373) -> (erlang:get({Target_N70373, '$class'})):getGameInfo(Target_N70373) end)(erlang:get({This, gameLayerManager}))) =/= erlang:get({'GameTypeFactory':getInstance(), 'BOT'})) of
            true ->
            ok;
            false -> ok
        end,
        'AllBinaryGameCanvas':buildGame(This, erlang:get({This, 'portion_pGDGameGameCanvas'})),
        (fun(Target_N70454) -> (erlang:get({Target_N70454, '$class'})):setEnabled(Target_N70454, true) end)((erlang:get({This, '$class'})):getStartIntermissionInterface(This)),
        (fun(Target_N70484) -> (erlang:get({Target_N70484, '$class'})):setEnabled(Target_N70484, false) end)((erlang:get({This, '$class'})):getEndLevelIntermissionInterface(This)),
        (erlang:get({This, '$class'})):setGameState(This, erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
buildGameInit(This, Argument1) ->
    'AllBinaryGameCanvas':buildGameInit(This, Argument1).

% throws Exception
setGameState(This, GameState) ->
        'AllBinaryGameCanvas':setGameState(This, GameState),
        IntermissionFactory = 'IntermissionFactory':getInstance(),
        case ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) of
            true ->
            (erlang:get({This, '$class'})):setMainStateProcessor(This, (erlang:get({This, '$class'})):getProcessGameProcessor(This));
            false ->
            case ((((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({IntermissionFactory, 'WAIT_LEVEL_INTERMISSION_GAME_STATE'})) orelse ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({IntermissionFactory, 'SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE'}))) orelse ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({IntermissionFactory, 'SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE'}))) of
            true ->
            ok;
            false ->
            (erlang:get({This, '$class'})):setMainStateProcessor(This, (erlang:get({This, '$class'})):getProcessGameProcessor(This))
        end
        end.

draw(This, Graphics) ->
        (erlang:get({This, '$class'})):clear(This, Graphics),
        (fun(Target_N71158) -> (erlang:get({Target_N71158, '$class'})):setBasicColorP(Target_N71158, Graphics, (fun(Target_N71186) -> (erlang:get({Target_N71186, '$class'})):getForegroundBasicColor(Target_N71186) end)(erlang:get({This, gameLayerManager}))) end)(erlang:get({This, basicSetColorUtil})),
        (fun(Target_N71211) -> (erlang:get({Target_N71211, '$class'})):paint(Target_N71211, Graphics, 0, 0) end)(erlang:get({This, gameLayerManager})),
        (fun(Target_N71257) -> (erlang:get({Target_N71257, '$class'})):paint(Target_N71257, Graphics) end)(erlang:get({This, nonBotPaintable})),
        (fun(Target_N71291) -> (erlang:get({Target_N71291, '$class'})):paint(Target_N71291, Graphics) end)(erlang:get({This, gameSpecificPaintable})),
        (fun(Target_N71325) -> (erlang:get({Target_N71325, '$class'})):paint(Target_N71325, Graphics) end)(erlang:get({This, 'gamePerformanceInitUpdatePaintable_pGDGameGameCanvas'})),
        (fun(Target_N71359) -> (erlang:get({Target_N71359, '$class'})):paint(Target_N71359, Graphics) end)(erlang:get({This, touchPaintable})),
        (fun(Target_N71393) -> (erlang:get({Target_N71393, '$class'})):saveFrame(Target_N71393) end)(erlang:get({This, screenCapture})),
        HalfHeight = (fun(Target_N71431) -> (erlang:get({Target_N71431, '$class'})):getLastHalfHeight(Target_N71431) end)('GameTickDisplayInfoSingleton':getInstance()),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N71487) -> (erlang:get({Target_N71487, '$class'})):toString(Target_N71487) end)(erlang:get({This, 'gyroOrientationSensor_pGDGameGameCanvas'})), 0, ((HalfHeight + 30) + 60), 0),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N71563) -> (erlang:get({Target_N71563, '$class'})):toString(Target_N71563) end)(erlang:get({This, 'accelerometerOrientationSensor_pGDGameGameCanvas'})), 0, ((HalfHeight + 30) + 75), 0),
        (fun(Target_N71622) -> (erlang:get({Target_N71622, '$class'})):paint(Target_N71622, Graphics) end)((erlang:get({This, '$class'})):getTouchPaintableP(This)).

% throws Exception
processGame(This) ->
        case (fun(Target_N71977) -> (erlang:get({Target_N71977, '$class'})):isTimeTNT(Target_N71977) end)(erlang:get({This, 'playerTimeDelayHelper_pGDGameGameCanvas'})) of
            true ->
            case (fun(Target_N72004) -> (erlang:get({Target_N72004, '$class'})):isFeature(Target_N72004, erlang:get({This, 'soundGameFeature_pGDGameGameCanvas'})) end)(erlang:get({This, 'features_pGDGameGameCanvas'})) of
                true ->
                ok;
                false -> ok
            end;
            false -> ok
        end,
        'AllBinaryGameCanvas':processGame(This),
        (fun(Target_N72062) -> (erlang:get({Target_N72062, '$class'})):update(Target_N72062) end)(erlang:get({This, 'gamePerformanceInitUpdatePaintable_pGDGameGameCanvas'})).


