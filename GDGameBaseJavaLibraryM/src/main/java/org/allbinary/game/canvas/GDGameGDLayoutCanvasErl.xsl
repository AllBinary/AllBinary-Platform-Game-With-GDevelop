<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>%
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
% import org.allbinary.J2MEUtil
% import org.allbinary.game.init.GDGameStaticInitializerFactory
% import org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
% import org.allbinary.input.accelerometer.AccelerometerSensorFactory
% import org.allbinary.input.gyro.AllBinaryOrientationSensor
% import org.allbinary.input.gyro.GyroSensorFactory
% import org.allbinary.media.audio.GDGameSoundsFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.GameInfo
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.game.IntermissionFactory
% import org.allbinary.canvas.FullScreenUtil
% import org.allbinary.debug.DebugFactory
% import org.allbinary.debug.NoDebug
% import org.allbinary.game.GDGameCommandFactory
% import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
% import org.allbinary.game.configuration.GameSpeed
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeature
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.combat.canvas.CombatGameCanvas
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.displayable.canvas.BaseMenuBehavior
% import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
% import org.allbinary.game.displayable.canvas.StartIntermissionPaintable
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.game.input.event.DownKeyEventHandler
% import org.allbinary.game.input.event.UpKeyEventHandler
% import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.PaintableLayerComposite
% import org.allbinary.game.layer.PlayerGameInputGameLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.map.GDGeographicMap
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.game.gd.resource.GDLazyResources
% import org.allbinary.game.score.BasicHighScoresFactory
% import org.allbinary.game.score.NoHighScoresFactory
% import org.allbinary.game.state.GameState
% import org.allbinary.game.tick.OptimizedTickableLayerProcessor
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.media.audio.music.MusicManagerFactory
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.graphics.opengles.CurrentDisplayableFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.InitUpdatePaintable
% import org.allbinary.graphics.paint.NullInitUpdatePaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.layer.event.LayerManagerEventHandler
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.AllBinaryVibration
% import org.allbinary.media.audio.AllBinaryMediaManager
% import org.allbinary.game.displayable.canvas.GameProcessor
% import org.allbinary.game.displayable.canvas.InitGameProcessor
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
% import org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory
% import org.allbinary.media.audio.PlayerQueue
% import org.allbinary.media.audio.PrimaryPlayerQueueFactory
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.media.audio.Sound
% import org.allbinary.media.audio.music.MusicManager
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon_setPlayingGameState_1

-module('GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CombatGameCanvas']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('CombatGameCanvas', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'imageCache_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'ImageCacheFactory':getInstance()),
</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>    erlang:put({This, 'GD_LAYOUT_COLOR_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, "GDLayout1Color"),
    erlang:put({This, 'WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, (fun(Target_N68663) -&gt; (erlang:get({Target_N68663, '$class'})):getDelay(Target_N68663) end)('GameSpeed':getInstance())),
    erlang:put({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 4),
    erlang:put({This, 'gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GDResources':getInstance()),
    erlang:put({This, 'gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GDNodeStatsFactory':getInstance()),
    erlang:put({This, 'stringBuilder_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'StringMaker':new()),
    erlang:put({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'SpecialAnimation':getInstance()),
    erlang:put({This, 'tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'NullPaintable':getInstance()),
    erlang:put({This, 'gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GDGameInputProcessor':new()),
    erlang:put({This, 'downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'DownKeyEventHandler':getInstance()),
    erlang:put({This, 'upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'UpKeyEventHandler':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'SmallIntegerSingletonFactory':getInstance()),
    allbinary_java:init_field(This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas', undefined),
    allbinary_java:init_field(This, 'abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas', undefined),
    erlang:put({This, 'initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'InitGameProcessor':new(This)),
    erlang:put({This, 'gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GamePerformanceInitUpdatePaintable':new()),
    erlang:put({This, 'gyroOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GyroSensorFactory':getInstance()),
    erlang:put({This, 'accelerometerOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'AccelerometerSensorFactory':getInstance()),
    erlang:put({This, 'playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'TimeDelayHelper':new(2000)),
    erlang:put({This, 'primaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'PrimaryPlayerQueueFactory':getInstance()),
    erlang:put({This, 'secondaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'SecondaryPlayerQueueFactory':getInstance()),
    erlang:put({This, 'features_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'Features':getInstance()),
    erlang:put({This, 'soundGameFeature_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, erlang:get({'GameFeatureFactory':getInstance(), 'SOUND'})),
    ok.


new(AbeClientInformation, CommandListener, AllBinaryGameLayerManager) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, CommandListener, AllBinaryGameLayerManager),
    This.

'$init'(This, AbeClientInformation, CommandListener, AllBinaryGameLayerManager) -&gt;
        'CombatGameCanvas':'$init'(This, CommandListener, AllBinaryGameLayerManager, 'NoHighScoresFactory':getInstance(), 'GDGameStaticInitializerFactory':new(), false),
        init_fields(This),
        erlang:put({erlang:get({This, 'gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), currentLayoutRequiredTotal}, 0),
        erlang:put({This, 'abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, AbeClientInformation),
        erlang:put({This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'MusicManagerFactory':createMusicManager(erlang:get({'GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory':getInstance(), soundList}))),
        (erlang:get({This, '$class'})):cleanupGame(This),
        (fun(Target_N69448) -&gt; (erlang:get({Target_N69448, '$class'})):addListener(Target_N69448, 'GroupLayerManagerListener':getInstance()) end)('LayerManagerEventHandler':getInstance()),
        BackgroundBasicColor = (fun(Target_N69510) -&gt; (erlang:get({Target_N69510, '$class'})):getAndOrCreate(Target_N69510, (fun(Target_N69530) -&gt; (erlang:get({Target_N69530, '$class'})):getARGB(Target_N69530, 255, 99, 99, 99) end)(erlang:get({This, 'basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        ForegroundBasicColor = (fun(Target_N69608) -&gt; (erlang:get({Target_N69608, '$class'})):getAndOrCreate(Target_N69608, (fun(Target_N69628) -&gt; (erlang:get({Target_N69628, '$class'})):getARGB(Target_N69628, 255, (255 - erlang:get({BackgroundBasicColor, red})), (255 - erlang:get({BackgroundBasicColor, green})), (255 - erlang:get({BackgroundBasicColor, blue}))) end)(erlang:get({This, 'basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N69754) -&gt; (erlang:get({Target_N69754, '$class'})):setBackgroundBasicColor(Target_N69754, BackgroundBasicColor) end)(erlang:get({This, gameLayerManager})),
        (fun(Target_N69792) -&gt; (erlang:get({Target_N69792, '$class'})):setForegroundBasicColor(Target_N69792, ForegroundBasicColor) end)(erlang:get({This, gameLayerManager})).

getInGameMenuBehavior(This) -&gt;
        'BaseMenuBehavior':getInstance().

setProcessGameProcessorInit(This) -&gt;
        case (fun(Target_N70047) -&gt; (erlang:get({Target_N70047, '$class'})):isInGame(Target_N70047) end)('ProgressCanvasFactory':getInstance()) of
            true -&gt;
            (erlang:get({This, '$class'})):setProcessGameProcessor(This, 'GameProcessor':new(This)),
            case ((erlang:get({This, '$class'})):getMainStateProcessor(This) =:= erlang:get({This, 'initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})) of
                true -&gt;
                case ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) of
                    true -&gt;
                    (erlang:get({This, '$class'})):setMainStateProcessor(This, (erlang:get({This, '$class'})):getProcessGameProcessor(This));
                    false -&gt; ok
                end;
                false -&gt; ok
            end;
            false -&gt;
            (erlang:get({This, '$class'})):setProcessGameProcessor(This, erlang:get({This, 'initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))
        end.

setPlayingGameState(This) -&gt;
        (erlang:get({This, '$class'})):setWait(This, erlang:get({This, 'WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (erlang:get({This, '$class'})):setGameSpecificPaintableP(This, 'GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon_setPlayingGameState_1':new()).

open(This) -&gt;
        'CombatGameCanvas':open(This),
        (fun(Target_N70406) -&gt; (erlang:get({Target_N70406, '$class'})):open(Target_N70406) end)(erlang:get({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

close(This) -&gt;
        'CombatGameCanvas':close(This),
        (fun(Target_N70480) -&gt; (erlang:get({Target_N70480, '$class'})):close(Target_N70480) end)(erlang:get({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

initSpecialPaint(This) -&gt;
        'CombatGameCanvas':initSpecialPaint(This),
        erlang:put({'GameNotificationEventHandler':getInstance(), enabled}, false),
        (erlang:get({This, '$class'})):setStartIntermissionPaintable(This, 'NullInitUpdatePaintable':getInstance()).

% throws Exception
mediaInit(This) -&gt;
        (fun(Target_N70661) -&gt; (erlang:get({Target_N70661, '$class'})):putF(Target_N70661, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "mediaInit") end)(erlang:get({This, logUtil})),
        'AllBinaryMediaManager':init('GDGameSoundsFactory':getInstance()).

% throws Exception
updateTouch(This) -&gt;
        GameInfo = (fun(Target_N70807) -&gt; (erlang:get({Target_N70807, '$class'})):getGameInfo(Target_N70807) end)(erlang:get({This, gameLayerManager})).

% throws Exception
initConfigurable(This, AbeClientInformation) -&gt;
        try
        try
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            case (fun(Target_N70954) -&gt; (erlang:get({Target_N70954, '$class'})):isChanged(Target_N70954) end)('ChangedGameFeatureListener':getInstance()) of
                true -&gt;
                'CombatGameCanvas':initConfigurable(This, AbeClientInformation),
                'AllBinaryVibration':init(),
                'CombatGameCanvas':initConfigurablePortion(This, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
                (fun(Target_N71103) -&gt; (erlang:get({Target_N71103, '$class'})):setChanged(Target_N71103, false) end)('ChangedGameFeatureListener':getInstance()),
                case (not (erlang:get({This, '$class'})):isRunning(This)) of
                    true -&gt;
                    throw({'$return', ok});
                    false -&gt; ok
                end;
                false -&gt;
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 4, "Skipping Configurable")
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N71183) -&gt; (erlang:get({Target_N71183, '$class'})):put(Target_N71183, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "initConfigurable", E) end)(erlang:get({This, logUtil}))
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
threadInit(This) -&gt;
        try
        try
            Portion = 60,
            'CombatGameCanvas':initApp(This, erlang:get({This, 'abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
            case (not (erlang:get({This, '$class'})):isRunning(This)) of
                true -&gt;
                throw({'$return', ok});
                false -&gt; ok
            end,
            case (not (erlang:get({This, '$class'})):isInitialized(This)) of
                true -&gt;
                case (not (erlang:get({This, '$class'})):isRunning(This)) of
                    true -&gt;
                    throw({'$return', ok});
                    false -&gt; ok
                end,
                ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), "Main Processors"),
                (erlang:get({This, '$class'})):setWait(This, erlang:get({This, 'WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
                (erlang:get({This, '$class'})):loadState(This),
                List = 'BasicArrayListD':new(),
                Features = 'Features':getInstance(),
                GameFeatureFactory = 'GameFeatureFactory':getInstance(),
                case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'ARTIFICIAL_INTELLEGENCE_PROCESSOR'})) of
                    true -&gt;
                    (erlang:get({List, '$class'})):add(List, 'OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer':new());
                    false -&gt; ok
                end,
                case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'GAME_INPUT_LAYER_PROCESSOR'})) of
                    true -&gt;
                    (erlang:get({List, '$class'})):add(List, 'OptimizedGameInputLayerProcessorForCollidableLayer':new());
                    false -&gt; ok
                end,
                case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'TICKABLE_LAYER_PROCESSOR'})) of
                    true -&gt;
                    (erlang:get({List, '$class'})):add(List, 'OptimizedTickableLayerProcessor':new());
                    false -&gt; ok
                end,
                (fun(Target_N72003) -&gt; (erlang:get({Target_N72003, '$class'})):setLayerProcessorList(Target_N72003, List) end)(erlang:get({This, gameLayerManager})),
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), "Initializing Game");
                false -&gt; ok
            end,
            (erlang:get({This, '$class'})):addPlayerGameInput(This, (fun(Target_N72090) -&gt; (erlang:get({Target_N72090, '$class'})):getPlayerGameInput(Target_N72090) end)(erlang:get({This, 'gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))),
            (erlang:get({This, '$class'})):buildGame(This, false),
            (fun(Target_N72137) -&gt; (erlang:get({Target_N72137, '$class'})):initOnRun(Target_N72137, This, (erlang:get({This, '$class'})):getCustomCommandListener(This)) end)('FullScreenUtil':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N72194) -&gt; (erlang:get({Target_N72194, '$class'})):put(Target_N72194, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "_init", E) end)(erlang:get({This, logUtil}))
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
buildGame(This, IsProgress) when is_boolean(IsProgress) -&gt;
        try
        erlang:put({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation':getInstance(This, erlang:get({This, gameLayerManager}))),
        (erlang:get({This, '$class'})):setPlayingGameState(This),
        (erlang:get({This, '$class'})):loadResources(This, (fun(Target_N72407) -&gt; (erlang:get({Target_N72407, '$class'})):getCurrentLevel(Target_N72407) end)((fun(Target_N72414) -&gt; (erlang:get({Target_N72414, '$class'})):getGameInfo(Target_N72414) end)(erlang:get({This, gameLayerManager})))),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N72312', portion}, 30),
        case (IsProgress andalso (erlang:get({This, '$class'})):isMainCanvas(This)) of
            true -&gt;
            (erlang:get({ProgressCanvas, '$class'})):start(ProgressCanvas),
            (fun(Target_N72569) -&gt; (erlang:get({Target_N72569, '$class'})):commandAction(Target_N72569, erlang:get({'MyCommandsFactory':getInstance(), 'SET_DISPLAYABLE'}), ProgressCanvas) end)((erlang:get({This, '$class'})):getCustomCommandListener(This)),
            erlang:put({local, ?MODULE, 'N72312', portion}, 4);
            false -&gt; ok
        end,
        (fun(Target_N72655) -&gt; (erlang:get({Target_N72655, '$class'})):clear(Target_N72655) end)('PrimaryPlayerQueueFactory':getInstance()),
        (fun(Target_N72687) -&gt; (erlang:get({Target_N72687, '$class'})):clear(Target_N72687) end)('SecondaryPlayerQueueFactory':getInstance()),
        case (not (erlang:get({This, '$class'})):isRunning(This)) of
            true -&gt;
            throw({'$return', ok});
            false -&gt; ok
        end,
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), "Building Game Level"),
        LayerManager = (erlang:get({This, '$class'})):getLayerManager(This),
        (fun(Target_N72832) -&gt; (erlang:get({Target_N72832, '$class'})):build(Target_N72832) end)('GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder':new(LayerManager)),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), "Set Background"),
        case (not (erlang:get({This, '$class'})):isRunning(This)) of
            true -&gt;
            throw({'$return', ok});
            false -&gt; ok
        end,
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), "Ending Custom Build"),
        case ((fun(Target_N72985) -&gt; (erlang:get({Target_N72985, '$class'})):getGameType(Target_N72985) end)((fun(Target_N72992) -&gt; (erlang:get({Target_N72992, '$class'})):getGameInfo(Target_N72992) end)(erlang:get({This, gameLayerManager}))) =/= erlang:get({'GameTypeFactory':getInstance(), 'BOT'})) of
            true -&gt;
            ok;
            false -&gt; ok
        end,
        'CombatGameCanvas':buildGame(This, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N73073) -&gt; (erlang:get({Target_N73073, '$class'})):setEnabled(Target_N73073, true) end)((erlang:get({This, '$class'})):getStartIntermissionInterface(This)),
        (fun(Target_N73103) -&gt; (erlang:get({Target_N73103, '$class'})):setEnabled(Target_N73103, false) end)((erlang:get({This, '$class'})):getEndLevelIntermissionInterface(This)),
        (erlang:get({This, '$class'})):setGameState(This, erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'}))
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
buildGame(This, Argument1) -&gt;
    'CombatGameCanvas':buildGame(This, Argument1).

% throws Exception
setGameState(This, GameState) -&gt;
        'CombatGameCanvas':setGameState(This, GameState),
        IntermissionFactory = 'IntermissionFactory':getInstance(),
        case ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) of
            true -&gt;
            (erlang:get({This, '$class'})):setMainStateProcessor(This, (erlang:get({This, '$class'})):getProcessGameProcessor(This));
            false -&gt;
            case ((((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({IntermissionFactory, 'WAIT_LEVEL_INTERMISSION_GAME_STATE'})) orelse ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({IntermissionFactory, 'SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE'}))) orelse ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({IntermissionFactory, 'SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE'}))) of
            true -&gt;
            ok;
            false -&gt;
            (erlang:get({This, '$class'})):setMainStateProcessor(This, (erlang:get({This, '$class'})):getProcessGameProcessor(This))
        end
        end.

draw(This, Graphics) -&gt;
        (erlang:get({This, '$class'})):clear(This, Graphics),
        (fun(Target_N73774) -&gt; (erlang:get({Target_N73774, '$class'})):setBasicColorP(Target_N73774, Graphics, (fun(Target_N73802) -&gt; (erlang:get({Target_N73802, '$class'})):getForegroundBasicColor(Target_N73802) end)(erlang:get({This, gameLayerManager}))) end)(erlang:get({This, basicSetColorUtil})),
        (fun(Target_N73827) -&gt; (erlang:get({Target_N73827, '$class'})):paint(Target_N73827, Graphics) end)(erlang:get({This, 'tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N73865) -&gt; (erlang:get({Target_N73865, '$class'})):paint(Target_N73865, Graphics, 0, 0) end)(erlang:get({This, gameLayerManager})),
        (fun(Target_N73907) -&gt; (erlang:get({Target_N73907, '$class'})):paint(Target_N73907, Graphics) end)(erlang:get({This, nonBotPaintable})),
        (fun(Target_N73941) -&gt; (erlang:get({Target_N73941, '$class'})):paint(Target_N73941, Graphics) end)(erlang:get({This, gameSpecificPaintable})),
        (fun(Target_N73975) -&gt; (erlang:get({Target_N73975, '$class'})):paint(Target_N73975, Graphics) end)(erlang:get({This, touchPaintable})),
        (fun(Target_N74013) -&gt; (erlang:get({Target_N74013, '$class'})):saveFrame(Target_N74013) end)(erlang:get({This, screenCapture})),
        (fun(Target_N74036) -&gt; (erlang:get({Target_N74036, '$class'})):paint(Target_N74036, Graphics) end)((erlang:get({This, '$class'})):getTouchPaintableP(This)).

% throws Exception
processGame(This) -&gt;
        case (fun(Target_N74391) -&gt; (erlang:get({Target_N74391, '$class'})):isTimeTNT(Target_N74391) end)(erlang:get({This, 'playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})) of
            true -&gt;
            case (fun(Target_N74418) -&gt; (erlang:get({Target_N74418, '$class'})):isFeature(Target_N74418, erlang:get({This, 'soundGameFeature_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})) end)(erlang:get({This, 'features_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})) of
                true -&gt;
                ok;
                false -&gt; ok
            end;
            false -&gt; ok
        end,
        'CombatGameCanvas':processGame(This),
        (fun(Target_N74476) -&gt; (erlang:get({Target_N74476, '$class'})):update(Target_N74476) end)(erlang:get({This, 'gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

% throws Exception
processPlayingGame(This) -&gt;
        (fun(Target_N74550) -&gt; (erlang:get({Target_N74550, '$class'})):reset(Target_N74550) end)(erlang:get({This, 'gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N74573) -&gt; (erlang:get({Target_N74573, '$class'})):process(Target_N74573) end)(erlang:get({This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N74596) -&gt; (erlang:get({Target_N74596, '$class'})):process(Target_N74596, erlang:get({This, gameLayerManager}), erlang:get({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})) end)(erlang:get({This, 'gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        'CombatGameCanvas':processPlayingGame(This),
        (fun(Target_N74659) -&gt; (erlang:get({Target_N74659, '$class'})):process(Target_N74659) end)(erlang:get({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N74682) -&gt; (erlang:get({Target_N74682, '$class'})):log(Target_N74682, erlang:get({This, 'stringBuilder_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), This) end)(erlang:get({This, 'gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

nextSong(This, NextSongSound, LeftVolume, RightVolume) when is_integer(LeftVolume), is_integer(RightVolume) -&gt;
        (fun(Target_N74769) -&gt; (erlang:get({Target_N74769, '$class'})):nextSong(Target_N74769, NextSongSound, LeftVolume, RightVolume) end)(erlang:get({This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}));
nextSong(This, Argument1, Argument2, Argument3) -&gt;
    'CombatGameCanvas':nextSong(This, Argument1, Argument2, Argument3).

% throws Exception
endGameThread(This) -&gt;
        'CombatGameCanvas':endGameThread(This),
        (fun(Target_N74937) -&gt; (erlang:get({Target_N74937, '$class'})):stop(Target_N74937) end)(erlang:get({This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

addCommands(This) -&gt;
        GdGameCommandFactory = 'GDGameCommandFactory':getInstance(),
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        MyCommandsFactory = 'MyCommandsFactory':getInstance(),
        case ('DebugFactory':getInstance() =/= 'NoDebug':getInstance()) of
            true -&gt;
            (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'START_TRACE'}));
            false -&gt; ok
        end,
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'RESTART_COMMAND'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({MyCommandsFactory, 'PAUSE_COMMAND'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'QUIT_COMMAND'})).

% throws Exception
handleRawKey(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) -&gt;
        ok;
handleRawKey(This, Argument1, Argument2, Argument3) -&gt;
    'CombatGameCanvas':handleRawKey(This, Argument1, Argument2, Argument3).

addKeyInputListener(This, PlayerGameInput) -&gt;
        'CombatGameCanvas':addKeyInputListener(This, PlayerGameInput),
        (fun(Target_N75509) -&gt; (erlang:get({Target_N75509, '$class'})):addListenerSingleThreaded(Target_N75509, PlayerGameInput) end)((fun(Target_N75516) -&gt; (erlang:get({Target_N75516, '$class'})):getInstanceForPlayer(Target_N75516, (erlang:get({PlayerGameInput, '$class'})):getPlayerInputId(PlayerGameInput)) end)(erlang:get({This, 'downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))),
        (fun(Target_N75570) -&gt; (erlang:get({Target_N75570, '$class'})):addListenerSingleThreaded(Target_N75570, PlayerGameInput) end)((fun(Target_N75577) -&gt; (erlang:get({Target_N75577, '$class'})):getInstanceForPlayer(Target_N75577, (erlang:get({PlayerGameInput, '$class'})):getPlayerInputId(PlayerGameInput)) end)(erlang:get({This, 'upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))).

removeAllGameKeyInputListenersOnBuild(This) -&gt;
        ok.

removeKeyInputListener(This, PlayerGameInput) -&gt;
        'CombatGameCanvas':removeKeyInputListener(This, PlayerGameInput),
        (fun(Target_N75756) -&gt; (erlang:get({Target_N75756, '$class'})):removeListener(Target_N75756, PlayerGameInput) end)(erlang:get({This, 'downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N75790) -&gt; (erlang:get({Target_N75790, '$class'})):removeListener(Target_N75790, PlayerGameInput) end)(erlang:get({This, 'upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

setRunning(This, Running) when is_boolean(Running) -&gt;
        'CombatGameCanvas':setRunning(This, Running),
        try
            Features = 'Features':getInstance(),
            case ((((erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})) orelse 'J2MEUtil':isHTML())) andalso (not Running)) of
                true -&gt;
                CurrentDisplayableFactory = 'CurrentDisplayableFactory':getInstance(),
                (erlang:get({CurrentDisplayableFactory, '$class'})):clearRunnable(CurrentDisplayableFactory),
                (erlang:get({This, '$class'})):'end'(This);
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N76169) -&gt; (erlang:get({Target_N76169, '$class'})):put(Target_N76169, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, allbinary_java:inherited_constant(This, 'SET_RUNNING', 'CombatGameCanvas'), E) end)(erlang:get({This, logUtil}))
        end;
setRunning(This, Argument1) -&gt;
    'CombatGameCanvas':setRunning(This, Argument1).

end2(This) -&gt;
        ok.

'end'(This) -&gt;
        try
            'CombatGameCanvas':'end'(This),
            (fun(Target_N76373) -&gt; (erlang:get({Target_N76373, '$class'})):stop(Target_N76373) end)(erlang:get({This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
            (erlang:get({This, '$class'})):cleanupManager(This),
            (fun(Target_N76411) -&gt; (erlang:get({Target_N76411, '$class'})):reset(Target_N76411) end)(erlang:get({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
            (fun(Target_N76434) -&gt; (erlang:get({Target_N76434, '$class'})):reset(Target_N76434) end)('GDGameGlobals':getInstance()),
            (fun(Target_N76466) -&gt; (erlang:get({Target_N76466, '$class'})):putF(Target_N76466, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'END'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N76545) -&gt; (erlang:get({Target_N76545, '$class'})):put(Target_N76545, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'END'}), E) end)(erlang:get({This, logUtil}))
</xsl:text></xsl:when><xsl:otherwise><xsl:text>    erlang:put({This, 'GD_LAYOUT_COLOR_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, "GDLayout2Color"),
    erlang:put({This, 'WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, (fun(Target_N68663) -&gt; (erlang:get({Target_N68663, '$class'})):getDelay(Target_N68663) end)('GameSpeed':getInstance())),
    erlang:put({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 4),
    erlang:put({This, 'gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GDResources':getInstance()),
    erlang:put({This, 'gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GDNodeStatsFactory':getInstance()),
    erlang:put({This, 'stringBuilder_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'StringMaker':new()),
    erlang:put({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'SpecialAnimation':getInstance()),
    erlang:put({This, 'tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'NullPaintable':getInstance()),
    erlang:put({This, 'gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GDGameInputProcessor':new()),
    erlang:put({This, 'downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'DownKeyEventHandler':getInstance()),
    erlang:put({This, 'upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'UpKeyEventHandler':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'SmallIntegerSingletonFactory':getInstance()),
    allbinary_java:init_field(This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas', undefined),
    allbinary_java:init_field(This, 'abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas', undefined),
    erlang:put({This, 'initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'InitGameProcessor':new(This)),
    erlang:put({This, 'gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GamePerformanceInitUpdatePaintable':new()),
    erlang:put({This, 'gyroOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GyroSensorFactory':getInstance()),
    erlang:put({This, 'accelerometerOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'AccelerometerSensorFactory':getInstance()),
    erlang:put({This, 'playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'TimeDelayHelper':new(2000)),
    erlang:put({This, 'primaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'PrimaryPlayerQueueFactory':getInstance()),
    erlang:put({This, 'secondaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'SecondaryPlayerQueueFactory':getInstance()),
    erlang:put({This, 'features_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'Features':getInstance()),
    erlang:put({This, 'soundGameFeature_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, erlang:get({'GameFeatureFactory':getInstance(), 'SOUND'})),
    ok.


new(AbeClientInformation, CommandListener, AllBinaryGameLayerManager) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, CommandListener, AllBinaryGameLayerManager),
    This.

'$init'(This, AbeClientInformation, CommandListener, AllBinaryGameLayerManager) -&gt;
        'CombatGameCanvas':'$init'(This, CommandListener, AllBinaryGameLayerManager, 'NoHighScoresFactory':getInstance(), 'GDGameStaticInitializerFactory':new(), false),
        init_fields(This),
        (fun(Target_N69310) -&gt; (erlang:get({Target_N69310, '$class'})):initProgress(Target_N69310) end)(erlang:get({This, 'imageCache_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        ResourceStringArray = erlang:get({erlang:get({This, 'gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), resourceStringArray}),
        erlang:put({erlang:get({This, 'gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), currentLayoutRequiredTotal}, array:size(ResourceStringArray)),
        erlang:put({This, 'abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, AbeClientInformation),
        erlang:put({This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'MusicManagerFactory':createMusicManager(erlang:get({'GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory':getInstance(), soundList}))),
        (erlang:get({This, '$class'})):cleanupGame(This),
        (fun(Target_N69541) -&gt; (erlang:get({Target_N69541, '$class'})):addListener(Target_N69541, 'GroupLayerManagerListener':getInstance()) end)('LayerManagerEventHandler':getInstance()),
        BackgroundBasicColor = (fun(Target_N69603) -&gt; (erlang:get({Target_N69603, '$class'})):getAndOrCreate(Target_N69603, (fun(Target_N69623) -&gt; (erlang:get({Target_N69623, '$class'})):getARGB(Target_N69623, 255, 209, 209, 209) end)(erlang:get({This, 'basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        ForegroundBasicColor = (fun(Target_N69701) -&gt; (erlang:get({Target_N69701, '$class'})):getAndOrCreate(Target_N69701, (fun(Target_N69721) -&gt; (erlang:get({Target_N69721, '$class'})):getARGB(Target_N69721, 255, (255 - erlang:get({BackgroundBasicColor, red})), (255 - erlang:get({BackgroundBasicColor, green})), (255 - erlang:get({BackgroundBasicColor, blue}))) end)(erlang:get({This, 'basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N69847) -&gt; (erlang:get({Target_N69847, '$class'})):setBackgroundBasicColor(Target_N69847, BackgroundBasicColor) end)(erlang:get({This, gameLayerManager})),
        (fun(Target_N69885) -&gt; (erlang:get({Target_N69885, '$class'})):setForegroundBasicColor(Target_N69885, ForegroundBasicColor) end)(erlang:get({This, gameLayerManager})).

getInGameMenuBehavior(This) -&gt;
        'BaseMenuBehavior':getInstance().

setProcessGameProcessorInit(This) -&gt;
        case (fun(Target_N70140) -&gt; (erlang:get({Target_N70140, '$class'})):isInGame(Target_N70140) end)('ProgressCanvasFactory':getInstance()) of
            true -&gt;
            (erlang:get({This, '$class'})):setProcessGameProcessor(This, 'GameProcessor':new(This)),
            case ((erlang:get({This, '$class'})):getMainStateProcessor(This) =:= erlang:get({This, 'initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})) of
                true -&gt;
                case ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) of
                    true -&gt;
                    (erlang:get({This, '$class'})):setMainStateProcessor(This, (erlang:get({This, '$class'})):getProcessGameProcessor(This));
                    false -&gt; ok
                end;
                false -&gt; ok
            end;
            false -&gt;
            (erlang:get({This, '$class'})):setProcessGameProcessor(This, erlang:get({This, 'initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))
        end.

setPlayingGameState(This) -&gt;
        (erlang:get({This, '$class'})):setWait(This, erlang:get({This, 'WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (erlang:get({This, '$class'})):setGameSpecificPaintableP(This, 'GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon_setPlayingGameState_1':new()).

open(This) -&gt;
        'CombatGameCanvas':open(This),
        (fun(Target_N70499) -&gt; (erlang:get({Target_N70499, '$class'})):open(Target_N70499) end)(erlang:get({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

close(This) -&gt;
        'CombatGameCanvas':close(This),
        (fun(Target_N70573) -&gt; (erlang:get({Target_N70573, '$class'})):close(Target_N70573) end)(erlang:get({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

initSpecialPaint(This) -&gt;
        'CombatGameCanvas':initSpecialPaint(This),
        erlang:put({'GameNotificationEventHandler':getInstance(), enabled}, false),
        (erlang:get({This, '$class'})):setStartIntermissionPaintable(This, 'NullInitUpdatePaintable':getInstance()).

% throws Exception
mediaInit(This) -&gt;
        (fun(Target_N70754) -&gt; (erlang:get({Target_N70754, '$class'})):putF(Target_N70754, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "mediaInit") end)(erlang:get({This, logUtil})),
        'AllBinaryMediaManager':init('GDGameSoundsFactory':getInstance()).

% throws Exception
updateTouch(This) -&gt;
        GameInfo = (fun(Target_N70900) -&gt; (erlang:get({Target_N70900, '$class'})):getGameInfo(Target_N70900) end)(erlang:get({This, gameLayerManager})).

% throws Exception
initConfigurable(This, AbeClientInformation) -&gt;
        try
        try
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            case (fun(Target_N71047) -&gt; (erlang:get({Target_N71047, '$class'})):isChanged(Target_N71047) end)('ChangedGameFeatureListener':getInstance()) of
                true -&gt;
                'CombatGameCanvas':initConfigurable(This, AbeClientInformation),
                'AllBinaryVibration':init(),
                'CombatGameCanvas':initConfigurablePortion(This, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
                (fun(Target_N71196) -&gt; (erlang:get({Target_N71196, '$class'})):setChanged(Target_N71196, false) end)('ChangedGameFeatureListener':getInstance()),
                case (not (erlang:get({This, '$class'})):isRunning(This)) of
                    true -&gt;
                    throw({'$return', ok});
                    false -&gt; ok
                end;
                false -&gt;
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 4, "Skipping Configurable")
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N71276) -&gt; (erlang:get({Target_N71276, '$class'})):put(Target_N71276, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "initConfigurable", E) end)(erlang:get({This, logUtil}))
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
threadInit(This) -&gt;
        try
        try
            Portion = 60,
            'CombatGameCanvas':initApp(This, erlang:get({This, 'abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
            case (not (erlang:get({This, '$class'})):isRunning(This)) of
                true -&gt;
                throw({'$return', ok});
                false -&gt; ok
            end,
            case (not (erlang:get({This, '$class'})):isInitialized(This)) of
                true -&gt;
                case (not (erlang:get({This, '$class'})):isRunning(This)) of
                    true -&gt;
                    throw({'$return', ok});
                    false -&gt; ok
                end,
                ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), "Main Processors"),
                (erlang:get({This, '$class'})):setWait(This, erlang:get({This, 'WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
                (erlang:get({This, '$class'})):loadState(This),
                List = 'BasicArrayListD':new(),
                Features = 'Features':getInstance(),
                GameFeatureFactory = 'GameFeatureFactory':getInstance(),
                case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'ARTIFICIAL_INTELLEGENCE_PROCESSOR'})) of
                    true -&gt;
                    (erlang:get({List, '$class'})):add(List, 'OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer':new());
                    false -&gt; ok
                end,
                case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'GAME_INPUT_LAYER_PROCESSOR'})) of
                    true -&gt;
                    (erlang:get({List, '$class'})):add(List, 'OptimizedGameInputLayerProcessorForCollidableLayer':new());
                    false -&gt; ok
                end,
                case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GameFeatureFactory, 'TICKABLE_LAYER_PROCESSOR'})) of
                    true -&gt;
                    (erlang:get({List, '$class'})):add(List, 'OptimizedTickableLayerProcessor':new());
                    false -&gt; ok
                end,
                (fun(Target_N72096) -&gt; (erlang:get({Target_N72096, '$class'})):setLayerProcessorList(Target_N72096, List) end)(erlang:get({This, gameLayerManager})),
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), "Initializing Game");
                false -&gt; ok
            end,
            (erlang:get({This, '$class'})):addPlayerGameInput(This, (fun(Target_N72183) -&gt; (erlang:get({Target_N72183, '$class'})):getPlayerGameInput(Target_N72183) end)(erlang:get({This, 'gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))),
            (erlang:get({This, '$class'})):buildGame(This, false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N72242) -&gt; (erlang:get({Target_N72242, '$class'})):put(Target_N72242, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "_init", E) end)(erlang:get({This, logUtil}))
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
buildGame(This, IsProgress) when is_boolean(IsProgress) -&gt;
        try
        erlang:put({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}, 'GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation':getInstance(This, erlang:get({This, gameLayerManager}))),
        (erlang:get({This, '$class'})):setPlayingGameState(This),
        (erlang:get({This, '$class'})):loadResources(This, (fun(Target_N72455) -&gt; (erlang:get({Target_N72455, '$class'})):getCurrentLevel(Target_N72455) end)((fun(Target_N72462) -&gt; (erlang:get({Target_N72462, '$class'})):getGameInfo(Target_N72462) end)(erlang:get({This, gameLayerManager})))),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N72360', portion}, 30),
        case (IsProgress andalso (erlang:get({This, '$class'})):isMainCanvas(This)) of
            true -&gt;
            (erlang:get({ProgressCanvas, '$class'})):start(ProgressCanvas),
            (fun(Target_N72617) -&gt; (erlang:get({Target_N72617, '$class'})):commandAction(Target_N72617, erlang:get({'MyCommandsFactory':getInstance(), 'SET_DISPLAYABLE'}), ProgressCanvas) end)((erlang:get({This, '$class'})):getCustomCommandListener(This)),
            erlang:put({local, ?MODULE, 'N72360', portion}, 4);
            false -&gt; ok
        end,
        (fun(Target_N72703) -&gt; (erlang:get({Target_N72703, '$class'})):clear(Target_N72703) end)('PrimaryPlayerQueueFactory':getInstance()),
        (fun(Target_N72735) -&gt; (erlang:get({Target_N72735, '$class'})):clear(Target_N72735) end)('SecondaryPlayerQueueFactory':getInstance()),
        case (not (erlang:get({This, '$class'})):isRunning(This)) of
            true -&gt;
            throw({'$return', ok});
            false -&gt; ok
        end,
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), "Building Game Level"),
        LayerManager = (erlang:get({This, '$class'})):getLayerManager(This),
        (fun(Target_N72880) -&gt; (erlang:get({Target_N72880, '$class'})):build(Target_N72880) end)('GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder':new(LayerManager)),
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), "Set Background"),
        case (not (erlang:get({This, '$class'})):isRunning(This)) of
            true -&gt;
            throw({'$return', ok});
            false -&gt; ok
        end,
        (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), "Ending Custom Build"),
        case ((fun(Target_N73033) -&gt; (erlang:get({Target_N73033, '$class'})):getGameType(Target_N73033) end)((fun(Target_N73040) -&gt; (erlang:get({Target_N73040, '$class'})):getGameInfo(Target_N73040) end)(erlang:get({This, gameLayerManager}))) =/= erlang:get({'GameTypeFactory':getInstance(), 'BOT'})) of
            true -&gt;
            ok;
            false -&gt; ok
        end,
        'CombatGameCanvas':buildGame(This, erlang:get({This, 'portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N73121) -&gt; (erlang:get({Target_N73121, '$class'})):setEnabled(Target_N73121, true) end)((erlang:get({This, '$class'})):getStartIntermissionInterface(This)),
        (fun(Target_N73151) -&gt; (erlang:get({Target_N73151, '$class'})):setEnabled(Target_N73151, false) end)((erlang:get({This, '$class'})):getEndLevelIntermissionInterface(This)),
        (erlang:get({This, '$class'})):setGameState(This, erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'}))
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
buildGame(This, Argument1) -&gt;
    'CombatGameCanvas':buildGame(This, Argument1).

% throws Exception
setGameState(This, GameState) -&gt;
        'CombatGameCanvas':setGameState(This, GameState),
        IntermissionFactory = 'IntermissionFactory':getInstance(),
        case ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({erlang:get({This, gameStateFactory}), 'PLAYING_GAME_STATE'})) of
            true -&gt;
            (erlang:get({This, '$class'})):setMainStateProcessor(This, (erlang:get({This, '$class'})):getProcessGameProcessor(This));
            false -&gt;
            case ((((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({IntermissionFactory, 'WAIT_LEVEL_INTERMISSION_GAME_STATE'})) orelse ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({IntermissionFactory, 'SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE'}))) orelse ((erlang:get({This, '$class'})):getGameState(This) =:= erlang:get({IntermissionFactory, 'SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE'}))) of
            true -&gt;
            ok;
            false -&gt;
            (erlang:get({This, '$class'})):setMainStateProcessor(This, (erlang:get({This, '$class'})):getProcessGameProcessor(This))
        end
        end.

draw(This, Graphics) -&gt;
        (erlang:get({This, '$class'})):clear(This, Graphics),
        (fun(Target_N73822) -&gt; (erlang:get({Target_N73822, '$class'})):setBasicColorP(Target_N73822, Graphics, (fun(Target_N73850) -&gt; (erlang:get({Target_N73850, '$class'})):getForegroundBasicColor(Target_N73850) end)(erlang:get({This, gameLayerManager}))) end)(erlang:get({This, basicSetColorUtil})),
        (fun(Target_N73875) -&gt; (erlang:get({Target_N73875, '$class'})):paint(Target_N73875, Graphics) end)(erlang:get({This, 'tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N73913) -&gt; (erlang:get({Target_N73913, '$class'})):paint(Target_N73913, Graphics, 0, 0) end)(erlang:get({This, gameLayerManager})),
        (fun(Target_N73955) -&gt; (erlang:get({Target_N73955, '$class'})):paint(Target_N73955, Graphics) end)(erlang:get({This, nonBotPaintable})),
        (fun(Target_N73989) -&gt; (erlang:get({Target_N73989, '$class'})):paint(Target_N73989, Graphics) end)(erlang:get({This, gameSpecificPaintable})),
        (fun(Target_N74023) -&gt; (erlang:get({Target_N74023, '$class'})):paint(Target_N74023, Graphics) end)(erlang:get({This, touchPaintable})),
        (fun(Target_N74061) -&gt; (erlang:get({Target_N74061, '$class'})):saveFrame(Target_N74061) end)(erlang:get({This, screenCapture})),
        (fun(Target_N74084) -&gt; (erlang:get({Target_N74084, '$class'})):paint(Target_N74084, Graphics) end)((erlang:get({This, '$class'})):getTouchPaintableP(This)).

% throws Exception
processGame(This) -&gt;
        case (fun(Target_N74439) -&gt; (erlang:get({Target_N74439, '$class'})):isTimeTNT(Target_N74439) end)(erlang:get({This, 'playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})) of
            true -&gt;
            case (fun(Target_N74466) -&gt; (erlang:get({Target_N74466, '$class'})):isFeature(Target_N74466, erlang:get({This, 'soundGameFeature_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})) end)(erlang:get({This, 'features_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})) of
                true -&gt;
                ok;
                false -&gt; ok
            end;
            false -&gt; ok
        end,
        'CombatGameCanvas':processGame(This),
        (fun(Target_N74524) -&gt; (erlang:get({Target_N74524, '$class'})):update(Target_N74524) end)(erlang:get({This, 'gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

% throws Exception
processPlayingGame(This) -&gt;
        (fun(Target_N74598) -&gt; (erlang:get({Target_N74598, '$class'})):reset(Target_N74598) end)(erlang:get({This, 'gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N74621) -&gt; (erlang:get({Target_N74621, '$class'})):process(Target_N74621) end)(erlang:get({This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N74644) -&gt; (erlang:get({Target_N74644, '$class'})):process(Target_N74644, erlang:get({This, gameLayerManager}), erlang:get({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})) end)(erlang:get({This, 'gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        'CombatGameCanvas':processPlayingGame(This),
        (fun(Target_N74707) -&gt; (erlang:get({Target_N74707, '$class'})):process(Target_N74707) end)(erlang:get({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N74730) -&gt; (erlang:get({Target_N74730, '$class'})):log(Target_N74730, erlang:get({This, 'stringBuilder_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}), This) end)(erlang:get({This, 'gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

nextSong(This, NextSongSound, LeftVolume, RightVolume) when is_integer(LeftVolume), is_integer(RightVolume) -&gt;
        (fun(Target_N74817) -&gt; (erlang:get({Target_N74817, '$class'})):nextSong(Target_N74817, NextSongSound, LeftVolume, RightVolume) end)(erlang:get({This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}));
nextSong(This, Argument1, Argument2, Argument3) -&gt;
    'CombatGameCanvas':nextSong(This, Argument1, Argument2, Argument3).

% throws Exception
endGameThread(This) -&gt;
        'CombatGameCanvas':endGameThread(This),
        (fun(Target_N74985) -&gt; (erlang:get({Target_N74985, '$class'})):stop(Target_N74985) end)(erlang:get({This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

addCommands(This) -&gt;
        GdGameCommandFactory = 'GDGameCommandFactory':getInstance(),
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        MyCommandsFactory = 'MyCommandsFactory':getInstance(),
        case ('DebugFactory':getInstance() =/= 'NoDebug':getInstance()) of
            true -&gt;
            (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'START_TRACE'}));
            false -&gt; ok
        end,
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'RESTART_COMMAND'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({MyCommandsFactory, 'PAUSE_COMMAND'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'QUIT_COMMAND'})).

% throws Exception
handleRawKey(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) -&gt;
        ok;
handleRawKey(This, Argument1, Argument2, Argument3) -&gt;
    'CombatGameCanvas':handleRawKey(This, Argument1, Argument2, Argument3).

addKeyInputListener(This, PlayerGameInput) -&gt;
        'CombatGameCanvas':addKeyInputListener(This, PlayerGameInput),
        (fun(Target_N75557) -&gt; (erlang:get({Target_N75557, '$class'})):addListenerSingleThreaded(Target_N75557, PlayerGameInput) end)((fun(Target_N75564) -&gt; (erlang:get({Target_N75564, '$class'})):getInstanceForPlayer(Target_N75564, (erlang:get({PlayerGameInput, '$class'})):getPlayerInputId(PlayerGameInput)) end)(erlang:get({This, 'downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))),
        (fun(Target_N75618) -&gt; (erlang:get({Target_N75618, '$class'})):addListenerSingleThreaded(Target_N75618, PlayerGameInput) end)((fun(Target_N75625) -&gt; (erlang:get({Target_N75625, '$class'})):getInstanceForPlayer(Target_N75625, (erlang:get({PlayerGameInput, '$class'})):getPlayerInputId(PlayerGameInput)) end)(erlang:get({This, 'upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'}))).

removeKeyInputListener(This, PlayerGameInput) -&gt;
        'CombatGameCanvas':removeKeyInputListener(This, PlayerGameInput),
        (fun(Target_N75768) -&gt; (erlang:get({Target_N75768, '$class'})):removeListener(Target_N75768, PlayerGameInput) end)(erlang:get({This, 'downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
        (fun(Target_N75802) -&gt; (erlang:get({Target_N75802, '$class'})):removeListener(Target_N75802, PlayerGameInput) end)(erlang:get({This, 'upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})).

setRunning(This, Running) when is_boolean(Running) -&gt;
        'CombatGameCanvas':setRunning(This, Running),
        try
            Features = 'Features':getInstance(),
            case ((((erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})) orelse 'J2MEUtil':isHTML())) andalso (not Running)) of
                true -&gt;
                CurrentDisplayableFactory = 'CurrentDisplayableFactory':getInstance(),
                (erlang:get({CurrentDisplayableFactory, '$class'})):clearRunnable(CurrentDisplayableFactory),
                (erlang:get({This, '$class'})):'end'(This);
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N76181) -&gt; (erlang:get({Target_N76181, '$class'})):put(Target_N76181, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, allbinary_java:inherited_constant(This, 'SET_RUNNING', 'CombatGameCanvas'), E) end)(erlang:get({This, logUtil}))
        end;
setRunning(This, Argument1) -&gt;
    'CombatGameCanvas':setRunning(This, Argument1).

end2(This) -&gt;
        ok.

'end'(This) -&gt;
        try
            'CombatGameCanvas':'end'(This),
            (fun(Target_N76385) -&gt; (erlang:get({Target_N76385, '$class'})):stop(Target_N76385) end)(erlang:get({This, 'musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
            (erlang:get({This, '$class'})):cleanupManager(This),
            (fun(Target_N76423) -&gt; (erlang:get({Target_N76423, '$class'})):reset(Target_N76423) end)(erlang:get({This, 'specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas'})),
            (fun(Target_N76446) -&gt; (erlang:get({Target_N76446, '$class'})):reset(Target_N76446) end)('GDGameGlobals':getInstance()),
            (fun(Target_N76478) -&gt; (erlang:get({Target_N76478, '$class'})):putF(Target_N76478, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'END'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N76557) -&gt; (erlang:get({Target_N76557, '$class'})):put(Target_N76557, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'END'}), E) end)(erlang:get({This, logUtil}))
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>        end.


% GD_MODULE GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon_setPlayingGameState_1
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
% package org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.J2MEUtil
% import org.allbinary.game.init.GDGameStaticInitializerFactory
% import org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
% import org.allbinary.input.accelerometer.AccelerometerSensorFactory
% import org.allbinary.input.gyro.AllBinaryOrientationSensor
% import org.allbinary.input.gyro.GyroSensorFactory
% import org.allbinary.media.audio.GDGameSoundsFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.GameInfo
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.game.IntermissionFactory
% import org.allbinary.canvas.FullScreenUtil
% import org.allbinary.debug.DebugFactory
% import org.allbinary.debug.NoDebug
% import org.allbinary.game.GDGameCommandFactory
% import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
% import org.allbinary.game.configuration.GameSpeed
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeature
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.combat.canvas.CombatGameCanvas
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.displayable.canvas.BaseMenuBehavior
% import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
% import org.allbinary.game.displayable.canvas.StartIntermissionPaintable
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.game.input.event.DownKeyEventHandler
% import org.allbinary.game.input.event.UpKeyEventHandler
% import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.PaintableLayerComposite
% import org.allbinary.game.layer.PlayerGameInputGameLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.map.GDGeographicMap
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.game.gd.resource.GDLazyResources
% import org.allbinary.game.score.BasicHighScoresFactory
% import org.allbinary.game.score.NoHighScoresFactory
% import org.allbinary.game.state.GameState
% import org.allbinary.game.tick.OptimizedTickableLayerProcessor
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.media.audio.music.MusicManagerFactory
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.graphics.opengles.CurrentDisplayableFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.InitUpdatePaintable
% import org.allbinary.graphics.paint.NullInitUpdatePaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.layer.event.LayerManagerEventHandler
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.AllBinaryVibration
% import org.allbinary.media.audio.AllBinaryMediaManager
% import org.allbinary.game.displayable.canvas.GameProcessor
% import org.allbinary.game.displayable.canvas.InitGameProcessor
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
% import org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory
% import org.allbinary.media.audio.PlayerQueue
% import org.allbinary.media.audio.PrimaryPlayerQueueFactory
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.media.audio.Sound
% import org.allbinary.media.audio.music.MusicManager
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas

-module('GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon_setPlayingGameState_1').
-allbinary_package('org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Paintable']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('Paintable', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, specialAnimation, undefined),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'Paintable':'$init'(This),
        init_fields(This),
        erlang:put({This, specialAnimation}, 'GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation':getInstance()).

paint(This, Graphics) -&gt;
        (fun(Target_N68515) -&gt; (erlang:get({Target_N68515, '$class'})):paintXY(Target_N68515, Graphics, 0, 0) end)(erlang:get({This, specialAnimation})).

paintThreed(This, Graphics) -&gt;
        (fun(Target_N68612) -&gt; (erlang:get({Target_N68612, '$class'})):paintThreedXYZ(Target_N68612, Graphics, 0, 0, 0) end)(erlang:get({This, specialAnimation})).

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
