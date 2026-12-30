<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.CommandListener;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.J2MEUtil;
import org.allbinary.game.init.GDGameStaticInitializerFactory;
import org.allbinary.game.level.GDGamePhase1LevelBuilder;
import org.allbinary.input.accelerometer.AccelerometerSensorFactory;
import org.allbinary.input.gyro.AllBinaryOrientationSensor;
import org.allbinary.input.gyro.GyroSensorFactory;
import org.allbinary.media.audio.GDGameSoundsFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.GameInfo;
import org.allbinary.game.GameTypeFactory;
import org.allbinary.game.IntermissionFactory;
import org.allbinary.canvas.FullScreenUtil;
import org.allbinary.debug.DebugFactory;
import org.allbinary.debug.NoDebug;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
import org.allbinary.game.configuration.GameSpeed;
import org.allbinary.game.configuration.event.ChangedGameFeatureListener;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeature;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.combat.canvas.CombatGameCanvas;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.displayable.canvas.BaseMenuBehavior;
import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable;
import org.allbinary.game.displayable.canvas.StartIntermissionPaintable;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.PlayerGameInput;
import org.allbinary.game.input.event.DownKeyEventHandler;
import org.allbinary.game.input.event.UpKeyEventHandler;
import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.PaintableLayerComposite;
import org.allbinary.game.layer.PlayerGameInputGameLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.map.GDGeographicMap;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.game.gd.resource.GDLazyResources;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.NoHighScoresFactory;
import org.allbinary.game.state.GameState;
import org.allbinary.game.tick.OptimizedTickableLayerProcessor;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.media.audio.music.MusicManagerFactory;
import org.allbinary.game.layer.hud.event.GameNotificationEventHandler;
import org.allbinary.graphics.opengles.CurrentDisplayableFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.graphics.paint.NullPaintable;
import org.allbinary.graphics.paint.InitUpdatePaintable;
import org.allbinary.graphics.paint.NullInitUpdatePaintable;
import org.allbinary.graphics.paint.Paintable;
import org.allbinary.graphics.paint.PaintableInterface;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.media.AllBinaryVibration;
import org.allbinary.media.audio.AllBinaryMediaManager;
import org.allbinary.game.displayable.canvas.GameProcessor;
import org.allbinary.game.displayable.canvas.InitGameProcessor;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.media.audio.GD0GameMusicFactory;
import org.allbinary.media.audio.PlayerQueue;
import org.allbinary.media.audio.PrimaryPlayerQueueFactory;
import org.allbinary.media.audio.SecondaryPlayerQueueFactory;
import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.music.MusicManager;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

@:allow(org.allbinary.game.canvas) class GDGamePhase1Canvas extends CombatGameCanvas {
    private final basicColorUtil : BasicColorUtil;
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory;
    private final imageCache : ImageCache;
    private final GD_LAYOUT_COLOR : String = "GDLayout1Color";
    private final WAIT : Int;
    private final portion : Int = 4;
    private final gdResources : GDResources;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final stringBuilder : StringMaker;
    private var specialAnimation : SpecialAnimation;
    private var tileLayerPaintable : PaintableInterface;
    private final gdGameInputProcessor : GDGameInputProcessor;
    private final downKeyEventHandler : DownKeyEventHandler;
    private final upKeyEventHandler : UpKeyEventHandler;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final musicManager : MusicManager;
    private final abeClientInformation : AbeClientInformationInterface;
    public function new(abeClientInformation : AbeClientInformationInterface, commandListener : CommandListener, allBinaryGameLayerManager : AllBinaryGameLayerManager) {
        super(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), new GDGameStaticInitializerFactory(), false);
        this.basicColorUtil = BasicColorUtil.getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
        this.imageCache = ImageCacheFactory.getInstance();
        this.WAIT = GameSpeed.getInstance().getDelay();
        this.gdResources = GDResources.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.stringBuilder = new StringMaker();
        this.specialAnimation = SpecialAnimation.getInstance();
        this.tileLayerPaintable = NullPaintable.getInstance();
        this.gdGameInputProcessor = new GDGameInputProcessor();
        this.downKeyEventHandler = DownKeyEventHandler.getInstance();
        this.upKeyEventHandler = UpKeyEventHandler.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.initGameProcessor = new InitGameProcessor(this);
        this.gamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable();
        this.gyroOrientationSensor = GyroSensorFactory.getInstance();
        this.accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();
        this.playerTimeDelayHelper = new TimeDelayHelper(2000);
        this.primaryPlayerQueue_GDGamePhase1Canvas = PrimaryPlayerQueueFactory.getInstance();
        this.secondaryPlayerQueue_GDGamePhase1Canvas = SecondaryPlayerQueueFactory.getInstance();
        this.features = Features.getInstance();
        this.soundGameFeature = GameFeatureFactory.getInstance().SOUND;
        this.gdResources.currentLayoutRequiredTotal = 0;
        this.abeClientInformation = abeClientInformation;
        this.musicManager = MusicManagerFactory.createMusicManager(GD0GameMusicFactory.getInstance().soundList);
        this.cleanupGame();
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance());
        final backgroundBasicColor : BasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, 99, 99, 99));
        final foregroundBasicColor : BasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, 255 - backgroundBasicColor.red, 255 - backgroundBasicColor.green, 255 - backgroundBasicColor.blue));
        this.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor);
        this.gameLayerManager.setForegroundBasicColor(foregroundBasicColor);
    }

    public override function getInGameMenuBehavior() : BaseMenuBehavior {
        return BaseMenuBehavior.getInstance();
    }

    private final initGameProcessor : InitGameProcessor;
    public override function setProcessGameProcessorInit() : Void {
        if (ProgressCanvasFactory.getInstance().isInGame()) {
            this.setProcessGameProcessor(new GameProcessor(this));
            if (this.getMainStateProcessor() == this.initGameProcessor) {
                if (this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
                    this.setMainStateProcessor(this.getProcessGameProcessor());
                }
            }
        } else {
            this.setProcessGameProcessor(this.initGameProcessor);
        }
    }

    public function setPlayingGameState() : Void {
        this.setWait(this.WAIT);
        this.setGameSpecificPaintableP(new GDGP1C_Anon_setPlayingGameState__0rd419o());
    }

    public override function open() : Void {
        super.open();
        this.specialAnimation.open();
    }

    public override function close() : Void {
        super.close();
        this.specialAnimation.close();
    }

    public override function initSpecialPaint() : Void {
        super.initSpecialPaint();
        GameNotificationEventHandler.getInstance().enabled = false;
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance());
    }

    // throws Exception
    public override function mediaInit() : Void {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance());
    }

    // throws Exception
    public override function updateTouch() : Void {
        var gameInfo : GameInfo = this.gameLayerManager.getGameInfo();
    }

    // throws Exception
    // synchronized
    public override function initConfigurable(abeClientInformation : AbeClientInformationInterface) : Void {
        try {
            final progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation);
                AllBinaryVibration.init();
                super.initConfigurablePortion(this.portion);
                ChangedGameFeatureListener.getInstance().setChanged(false);
                if (!this.isRunning()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable");
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
        }
    }

    // throws Exception
    public override function threadInit() : Void {
        try {
            final portion : Int = 60;
            super.initApp(this.abeClientInformation);
            if (!this.isRunning()) {
                return;
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return;
                }
                var progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.addNormalPortion(this.portion, "Main Processors");
                this.setWait(this.WAIT);
                this.loadState();
                var list : BasicArrayList = new BasicArrayListD();
                var features : Features = Features.getInstance();
                var gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance();
                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add(new OptimizedGameInputLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(new OptimizedTickableLayerProcessor());
                }
                this.gameLayerManager.setLayerProcessorList(list);
                progressCanvas.addNormalPortion(this.portion, "Initializing Game");
            }
            this.addPlayerGameInput(this.gdGameInputProcessor.getPlayerGameInput());
            this.buildGame_boolean(false);
            FullScreenUtil.getInstance().initOnRun(this, this.getCustomCommandListener());
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
        }
    }

    // throws Exception
    public function buildGame_boolean(isProgress : Bool) : Void {
        this.specialAnimation = GD0SpecialAnimation.getInstance(this, this.gameLayerManager);
        this.setPlayingGameState();
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel());
        final progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
        var portion : Int = 30;
        if (isProgress &amp;&amp; this.isMainCanvas()) {
            progressCanvas.start();
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        PrimaryPlayerQueueFactory.getInstance().clear();
        SecondaryPlayerQueueFactory.getInstance().clear();
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion, "Building Game Level");
        final layerManager : AllBinaryGameLayerManager = this.getLayerManager();
        new GDGamePhase1LevelBuilder(layerManager).build();
        progressCanvas.addNormalPortion(this.portion, "Set Background");
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion, "Ending Custom Build");
        if (this.gameLayerManager.getGameInfo().getGameType() != GameTypeFactory.getInstance().BOT) {
        }
        super.buildGame(this.portion);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE);
    }

    // throws Exception
    public override function setGameState(gameState : GameState) : Void {
        super.setGameState(gameState);
        var intermissionFactory : IntermissionFactory = IntermissionFactory.getInstance();
        if (this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        } else if (this.getGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }

    private final gamePerformanceInitUpdatePaintable : InitUpdatePaintable;
    private final gyroOrientationSensor : AllBinaryOrientationSensor;
    private final accelerometerOrientationSensor : AllBinaryOrientationSensor;
    public override function draw(graphics : Graphics) : Void {
        this.clear(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor());
        this.tileLayerPaintable.paint(graphics);
        this.gameLayerManager.paint(graphics, 0, 0);
        this.nonBotPaintable.paint(graphics);
        this.gameSpecificPaintable.paint(graphics);
        this.touchPaintable.paint(graphics);
        this.screenCapture.saveFrame();
        this.getTouchPaintableP().paint(graphics);
    }

    private var playerTimeDelayHelper : TimeDelayHelper;
    private final primaryPlayerQueue_GDGamePhase1Canvas : PlayerQueue;
    private final secondaryPlayerQueue_GDGamePhase1Canvas : PlayerQueue;
    private final features : Features;
    private final soundGameFeature : GameFeature;
    // throws Exception
    public override function processGame() : Void {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        super.processGame();
        this.gamePerformanceInitUpdatePaintable.update();
    }

    // throws Exception
    public override function processPlayingGame() : Void {
        this.gdNodeStatsFactory.reset();
        this.musicManager.process();
        this.gdGameInputProcessor.process(this.gameLayerManager, this.specialAnimation);
        super.processPlayingGame();
        this.specialAnimation.process();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
    }

    public override function nextSong(nextSongSound : Sound, leftVolume : Int, rightVolume : Int) : Void {
        this.musicManager.nextSong(nextSongSound, leftVolume, rightVolume);
    }

    // throws Exception
    public override function endGameThread() : Void {
        super.endGameThread();
        this.musicManager.stop();
    }

    public override function addCommands() : Void {
        final gdGameCommandFactory : GDGameCommandFactory = GDGameCommandFactory.getInstance();
        final gameCommandsFactory : GameCommandsFactory = GameCommandsFactory.getInstance();
        final myCommandsFactory : MyCommandsFactory = MyCommandsFactory.getInstance();
        if (DebugFactory.getInstance() != NoDebug.getInstance()) {
            this.addCommand(gameCommandsFactory.START_TRACE);
        }
        this.addCommand(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand(gameCommandsFactory.QUIT_COMMAND);
    }

    // throws Exception
    public override function handleRawKey(keyCode : Int, deviceId : Int, repeated : Bool) : Void {
    }

    public override function addKeyInputListener(playerGameInput : PlayerGameInput) : Void {
        super.addKeyInputListener(playerGameInput);
        this.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
        this.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
    }

    public override function removeAllGameKeyInputListenersOnBuild() : Void {
    }

    public override function removeKeyInputListener(playerGameInput : PlayerGameInput) : Void {
        super.removeKeyInputListener(playerGameInput);
        this.downKeyEventHandler.removeListener(playerGameInput);
        this.upKeyEventHandler.removeListener(playerGameInput);
    }

    public override function setRunning(running : Bool) : Void {
        super.setRunning(running);
        try {
            final features : Features = Features.getInstance();
            if ((features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) || J2MEUtil.isHTML()) &amp;&amp; !running) {
                final currentDisplayableFactory : CurrentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.clearRunnable();
                this.end();
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, SET_RUNNING, e);
        }
    }

    public override function end2() : Void {
    }

    public override function end() : Void {
        try {
            super.end();
            this.musicManager.stop();
            this.cleanupManager();
            this.specialAnimation.reset();
            GDGameGlobals.getInstance().reset();
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e);
        }
    }

}
// GD_MODULE GDGP1C_Anon_setPlayingGameState__0rd419o
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>
import javax.microedition.lcdui.CommandListener;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.J2MEUtil;
import org.allbinary.game.init.GDGameStaticInitializerFactory;
import org.allbinary.game.level.GDGamePhase1LevelBuilder;
import org.allbinary.input.accelerometer.AccelerometerSensorFactory;
import org.allbinary.input.gyro.AllBinaryOrientationSensor;
import org.allbinary.input.gyro.GyroSensorFactory;
import org.allbinary.media.audio.GDGameSoundsFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.GameInfo;
import org.allbinary.game.GameTypeFactory;
import org.allbinary.game.IntermissionFactory;
import org.allbinary.canvas.FullScreenUtil;
import org.allbinary.debug.DebugFactory;
import org.allbinary.debug.NoDebug;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
import org.allbinary.game.configuration.GameSpeed;
import org.allbinary.game.configuration.event.ChangedGameFeatureListener;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeature;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.combat.canvas.CombatGameCanvas;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.displayable.canvas.BaseMenuBehavior;
import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable;
import org.allbinary.game.displayable.canvas.StartIntermissionPaintable;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.PlayerGameInput;
import org.allbinary.game.input.event.DownKeyEventHandler;
import org.allbinary.game.input.event.UpKeyEventHandler;
import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.PaintableLayerComposite;
import org.allbinary.game.layer.PlayerGameInputGameLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.map.GDGeographicMap;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.game.gd.resource.GDLazyResources;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.NoHighScoresFactory;
import org.allbinary.game.state.GameState;
import org.allbinary.game.tick.OptimizedTickableLayerProcessor;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.media.audio.music.MusicManagerFactory;
import org.allbinary.game.layer.hud.event.GameNotificationEventHandler;
import org.allbinary.graphics.opengles.CurrentDisplayableFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.graphics.paint.NullPaintable;
import org.allbinary.graphics.paint.InitUpdatePaintable;
import org.allbinary.graphics.paint.NullInitUpdatePaintable;
import org.allbinary.graphics.paint.Paintable;
import org.allbinary.graphics.paint.PaintableInterface;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.media.AllBinaryVibration;
import org.allbinary.media.audio.AllBinaryMediaManager;
import org.allbinary.game.displayable.canvas.GameProcessor;
import org.allbinary.game.displayable.canvas.InitGameProcessor;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.media.audio.GD0GameMusicFactory;
import org.allbinary.media.audio.PlayerQueue;
import org.allbinary.media.audio.PrimaryPlayerQueueFactory;
import org.allbinary.media.audio.SecondaryPlayerQueueFactory;
import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.music.MusicManager;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

@:allow(org.allbinary.game.canvas) class GDGP1C_Anon_setPlayingGameState__0rd419o extends Paintable {
    public function new() {
        super();
        this.specialAnimation = GD0SpecialAnimation.getInstance();
    }

    public final specialAnimation : SpecialAnimation;
    public override function paint(graphics : Graphics) : Void {
        this.specialAnimation.paintXY(graphics, 0, 0);
    }

    public override function paintThreed(graphics : Graphics) : Void {
        this.specialAnimation.paintThreedXYZ(graphics, 0, 0, 0);
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.CommandListener;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.J2MEUtil;
import org.allbinary.game.init.GDGameStaticInitializerFactory;
import org.allbinary.game.level.GDGameTitleLevelBuilder;
import org.allbinary.input.accelerometer.AccelerometerSensorFactory;
import org.allbinary.input.gyro.AllBinaryOrientationSensor;
import org.allbinary.input.gyro.GyroSensorFactory;
import org.allbinary.media.audio.GDGameSoundsFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.GameInfo;
import org.allbinary.game.GameTypeFactory;
import org.allbinary.game.IntermissionFactory;
import org.allbinary.canvas.FullScreenUtil;
import org.allbinary.debug.DebugFactory;
import org.allbinary.debug.NoDebug;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
import org.allbinary.game.configuration.GameSpeed;
import org.allbinary.game.configuration.event.ChangedGameFeatureListener;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeature;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.combat.canvas.CombatGameCanvas;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.displayable.canvas.BaseMenuBehavior;
import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable;
import org.allbinary.game.displayable.canvas.StartIntermissionPaintable;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.PlayerGameInput;
import org.allbinary.game.input.event.DownKeyEventHandler;
import org.allbinary.game.input.event.UpKeyEventHandler;
import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.PaintableLayerComposite;
import org.allbinary.game.layer.PlayerGameInputGameLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.map.GDGeographicMap;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.game.gd.resource.GDLazyResources;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.NoHighScoresFactory;
import org.allbinary.game.state.GameState;
import org.allbinary.game.tick.OptimizedTickableLayerProcessor;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.media.audio.music.MusicManagerFactory;
import org.allbinary.game.layer.hud.event.GameNotificationEventHandler;
import org.allbinary.graphics.opengles.CurrentDisplayableFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.graphics.paint.NullPaintable;
import org.allbinary.graphics.paint.InitUpdatePaintable;
import org.allbinary.graphics.paint.NullInitUpdatePaintable;
import org.allbinary.graphics.paint.Paintable;
import org.allbinary.graphics.paint.PaintableInterface;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.media.AllBinaryVibration;
import org.allbinary.media.audio.AllBinaryMediaManager;
import org.allbinary.game.displayable.canvas.GameProcessor;
import org.allbinary.game.displayable.canvas.InitGameProcessor;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.media.audio.GD1GameMusicFactory;
import org.allbinary.media.audio.PlayerQueue;
import org.allbinary.media.audio.PrimaryPlayerQueueFactory;
import org.allbinary.media.audio.SecondaryPlayerQueueFactory;
import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.music.MusicManager;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

@:allow(org.allbinary.game.canvas) class GDGameTitleCanvas extends CombatGameCanvas {
    private final basicColorUtil : BasicColorUtil;
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory;
    private final imageCache : ImageCache;
    private final GD_LAYOUT_COLOR : String = "GDLayout2Color";
    private final WAIT : Int;
    private final portion : Int = 4;
    private final gdResources : GDResources;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    private final stringBuilder : StringMaker;
    private var specialAnimation : SpecialAnimation;
    private var tileLayerPaintable : PaintableInterface;
    private final gdGameInputProcessor : GDGameInputProcessor;
    private final downKeyEventHandler : DownKeyEventHandler;
    private final upKeyEventHandler : UpKeyEventHandler;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final musicManager : MusicManager;
    private final abeClientInformation : AbeClientInformationInterface;
    public function new(abeClientInformation : AbeClientInformationInterface, commandListener : CommandListener, allBinaryGameLayerManager : AllBinaryGameLayerManager) {
        super(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), new GDGameStaticInitializerFactory(), false);
        this.basicColorUtil = BasicColorUtil.getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
        this.imageCache = ImageCacheFactory.getInstance();
        this.WAIT = GameSpeed.getInstance().getDelay();
        this.gdResources = GDResources.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        this.stringBuilder = new StringMaker();
        this.specialAnimation = SpecialAnimation.getInstance();
        this.tileLayerPaintable = NullPaintable.getInstance();
        this.gdGameInputProcessor = new GDGameInputProcessor();
        this.downKeyEventHandler = DownKeyEventHandler.getInstance();
        this.upKeyEventHandler = UpKeyEventHandler.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.initGameProcessor = new InitGameProcessor(this);
        this.gamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable();
        this.gyroOrientationSensor = GyroSensorFactory.getInstance();
        this.accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();
        this.playerTimeDelayHelper = new TimeDelayHelper(2000);
        this.primaryPlayerQueue_GDGameTitleCanvas = PrimaryPlayerQueueFactory.getInstance();
        this.secondaryPlayerQueue_GDGameTitleCanvas = SecondaryPlayerQueueFactory.getInstance();
        this.features = Features.getInstance();
        this.soundGameFeature = GameFeatureFactory.getInstance().SOUND;
        this.imageCache.initProgress();
        final resourceStringArray : haxe.ds.Vector&lt;String&gt; = this.gdResources.resourceStringArray;
        this.gdResources.currentLayoutRequiredTotal = resourceStringArray.length;
        this.abeClientInformation = abeClientInformation;
        this.musicManager = MusicManagerFactory.createMusicManager(GD1GameMusicFactory.getInstance().soundList);
        this.cleanupGame();
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance());
        final backgroundBasicColor : BasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, 209, 209, 209));
        final foregroundBasicColor : BasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, 255 - backgroundBasicColor.red, 255 - backgroundBasicColor.green, 255 - backgroundBasicColor.blue));
        this.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor);
        this.gameLayerManager.setForegroundBasicColor(foregroundBasicColor);
    }

    public override function getInGameMenuBehavior() : BaseMenuBehavior {
        return BaseMenuBehavior.getInstance();
    }

    private final initGameProcessor : InitGameProcessor;
    public override function setProcessGameProcessorInit() : Void {
        if (ProgressCanvasFactory.getInstance().isInGame()) {
            this.setProcessGameProcessor(new GameProcessor(this));
            if (this.getMainStateProcessor() == this.initGameProcessor) {
                if (this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
                    this.setMainStateProcessor(this.getProcessGameProcessor());
                }
            }
        } else {
            this.setProcessGameProcessor(this.initGameProcessor);
        }
    }

    public function setPlayingGameState() : Void {
        this.setWait(this.WAIT);
        this.setGameSpecificPaintableP(new GDGTC_Anon_setPlayingGameState_1_02twwbi());
    }

    public override function open() : Void {
        super.open();
        this.specialAnimation.open();
    }

    public override function close() : Void {
        super.close();
        this.specialAnimation.close();
    }

    public override function initSpecialPaint() : Void {
        super.initSpecialPaint();
        GameNotificationEventHandler.getInstance().enabled = false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance());
    }

    // throws Exception
    public override function mediaInit() : Void {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance());
    }

    // throws Exception
    public override function updateTouch() : Void {
        var gameInfo : GameInfo = this.gameLayerManager.getGameInfo();
    }

    // throws Exception
    // synchronized
    public override function initConfigurable(abeClientInformation : AbeClientInformationInterface) : Void {
        try {
            final progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation);
                AllBinaryVibration.init();
                super.initConfigurablePortion(this.portion);
                ChangedGameFeatureListener.getInstance().setChanged(false);
                if (!this.isRunning()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable");
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
        }
    }

    // throws Exception
    public override function threadInit() : Void {
        try {
            final portion : Int = 60;
            super.initApp(this.abeClientInformation);
            if (!this.isRunning()) {
                return;
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return;
                }
                var progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.addNormalPortion(this.portion, "Main Processors");
                this.setWait(this.WAIT);
                this.loadState();
                var list : BasicArrayList = new BasicArrayListD();
                var features : Features = Features.getInstance();
                var gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance();
                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add(new OptimizedGameInputLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(new OptimizedTickableLayerProcessor());
                }
                this.gameLayerManager.setLayerProcessorList(list);
                progressCanvas.addNormalPortion(this.portion, "Initializing Game");
            }
            this.addPlayerGameInput(this.gdGameInputProcessor.getPlayerGameInput());
            this.buildGame_boolean(false);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
        }
    }

    // throws Exception
    public function buildGame_boolean(isProgress : Bool) : Void {
        this.specialAnimation = GD1SpecialAnimation.getInstance(this, this.gameLayerManager);
        this.setPlayingGameState();
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel());
        final progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
        var portion : Int = 30;
        if (isProgress &amp;&amp; this.isMainCanvas()) {
            progressCanvas.start();
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        PrimaryPlayerQueueFactory.getInstance().clear();
        SecondaryPlayerQueueFactory.getInstance().clear();
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion, "Building Game Level");
        final layerManager : AllBinaryGameLayerManager = this.getLayerManager();
        new GDGameTitleLevelBuilder(layerManager).build();
        progressCanvas.addNormalPortion(this.portion, "Set Background");
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion, "Ending Custom Build");
        if (this.gameLayerManager.getGameInfo().getGameType() != GameTypeFactory.getInstance().BOT) {
        }
        super.buildGame(this.portion);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE);
    }

    // throws Exception
    public override function setGameState(gameState : GameState) : Void {
        super.setGameState(gameState);
        var intermissionFactory : IntermissionFactory = IntermissionFactory.getInstance();
        if (this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        } else if (this.getGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }

    private final gamePerformanceInitUpdatePaintable : InitUpdatePaintable;
    private final gyroOrientationSensor : AllBinaryOrientationSensor;
    private final accelerometerOrientationSensor : AllBinaryOrientationSensor;
    public override function draw(graphics : Graphics) : Void {
        this.clear(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor());
        this.tileLayerPaintable.paint(graphics);
        this.gameLayerManager.paint(graphics, 0, 0);
        this.nonBotPaintable.paint(graphics);
        this.gameSpecificPaintable.paint(graphics);
        this.touchPaintable.paint(graphics);
        this.screenCapture.saveFrame();
        this.getTouchPaintableP().paint(graphics);
    }

    private var playerTimeDelayHelper : TimeDelayHelper;
    private final primaryPlayerQueue_GDGameTitleCanvas : PlayerQueue;
    private final secondaryPlayerQueue_GDGameTitleCanvas : PlayerQueue;
    private final features : Features;
    private final soundGameFeature : GameFeature;
    // throws Exception
    public override function processGame() : Void {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        super.processGame();
        this.gamePerformanceInitUpdatePaintable.update();
    }

    // throws Exception
    public override function processPlayingGame() : Void {
        this.gdNodeStatsFactory.reset();
        this.musicManager.process();
        this.gdGameInputProcessor.process(this.gameLayerManager, this.specialAnimation);
        super.processPlayingGame();
        this.specialAnimation.process();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
    }

    public override function nextSong(nextSongSound : Sound, leftVolume : Int, rightVolume : Int) : Void {
        this.musicManager.nextSong(nextSongSound, leftVolume, rightVolume);
    }

    // throws Exception
    public override function endGameThread() : Void {
        super.endGameThread();
        this.musicManager.stop();
    }

    public override function addCommands() : Void {
        final gdGameCommandFactory : GDGameCommandFactory = GDGameCommandFactory.getInstance();
        final gameCommandsFactory : GameCommandsFactory = GameCommandsFactory.getInstance();
        final myCommandsFactory : MyCommandsFactory = MyCommandsFactory.getInstance();
        if (DebugFactory.getInstance() != NoDebug.getInstance()) {
            this.addCommand(gameCommandsFactory.START_TRACE);
        }
        this.addCommand(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand(gameCommandsFactory.QUIT_COMMAND);
    }

    // throws Exception
    public override function handleRawKey(keyCode : Int, deviceId : Int, repeated : Bool) : Void {
    }

    public override function addKeyInputListener(playerGameInput : PlayerGameInput) : Void {
        super.addKeyInputListener(playerGameInput);
        this.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
        this.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
    }

    public override function removeKeyInputListener(playerGameInput : PlayerGameInput) : Void {
        super.removeKeyInputListener(playerGameInput);
        this.downKeyEventHandler.removeListener(playerGameInput);
        this.upKeyEventHandler.removeListener(playerGameInput);
    }

    public override function setRunning(running : Bool) : Void {
        super.setRunning(running);
        try {
            final features : Features = Features.getInstance();
            if ((features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) || J2MEUtil.isHTML()) &amp;&amp; !running) {
                final currentDisplayableFactory : CurrentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.clearRunnable();
                this.end();
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, SET_RUNNING, e);
        }
    }

    public override function end2() : Void {
    }

    public override function end() : Void {
        try {
            super.end();
            this.musicManager.stop();
            this.cleanupManager();
            this.specialAnimation.reset();
            GDGameGlobals.getInstance().reset();
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e);
        }
    }

}
// GD_MODULE GDGTC_Anon_setPlayingGameState_1_02twwbi
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>
import javax.microedition.lcdui.CommandListener;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.J2MEUtil;
import org.allbinary.game.init.GDGameStaticInitializerFactory;
import org.allbinary.game.level.GDGameTitleLevelBuilder;
import org.allbinary.input.accelerometer.AccelerometerSensorFactory;
import org.allbinary.input.gyro.AllBinaryOrientationSensor;
import org.allbinary.input.gyro.GyroSensorFactory;
import org.allbinary.media.audio.GDGameSoundsFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.GameInfo;
import org.allbinary.game.GameTypeFactory;
import org.allbinary.game.IntermissionFactory;
import org.allbinary.canvas.FullScreenUtil;
import org.allbinary.debug.DebugFactory;
import org.allbinary.debug.NoDebug;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
import org.allbinary.game.configuration.GameSpeed;
import org.allbinary.game.configuration.event.ChangedGameFeatureListener;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeature;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.combat.canvas.CombatGameCanvas;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.displayable.canvas.BaseMenuBehavior;
import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable;
import org.allbinary.game.displayable.canvas.StartIntermissionPaintable;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.PlayerGameInput;
import org.allbinary.game.input.event.DownKeyEventHandler;
import org.allbinary.game.input.event.UpKeyEventHandler;
import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.PaintableLayerComposite;
import org.allbinary.game.layer.PlayerGameInputGameLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.map.GDGeographicMap;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.game.gd.resource.GDLazyResources;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.NoHighScoresFactory;
import org.allbinary.game.state.GameState;
import org.allbinary.game.tick.OptimizedTickableLayerProcessor;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.media.audio.music.MusicManagerFactory;
import org.allbinary.game.layer.hud.event.GameNotificationEventHandler;
import org.allbinary.graphics.opengles.CurrentDisplayableFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.graphics.paint.NullPaintable;
import org.allbinary.graphics.paint.InitUpdatePaintable;
import org.allbinary.graphics.paint.NullInitUpdatePaintable;
import org.allbinary.graphics.paint.Paintable;
import org.allbinary.graphics.paint.PaintableInterface;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.media.AllBinaryVibration;
import org.allbinary.media.audio.AllBinaryMediaManager;
import org.allbinary.game.displayable.canvas.GameProcessor;
import org.allbinary.game.displayable.canvas.InitGameProcessor;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.media.audio.GD1GameMusicFactory;
import org.allbinary.media.audio.PlayerQueue;
import org.allbinary.media.audio.PrimaryPlayerQueueFactory;
import org.allbinary.media.audio.SecondaryPlayerQueueFactory;
import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.music.MusicManager;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

@:allow(org.allbinary.game.canvas) class GDGTC_Anon_setPlayingGameState_1_02twwbi extends Paintable {
    public function new() {
        super();
        this.specialAnimation = GD1SpecialAnimation.getInstance();
    }

    public final specialAnimation : SpecialAnimation;
    public override function paint(graphics : Graphics) : Void {
        this.specialAnimation.paintXY(graphics, 0, 0);
    }

    public override function paintThreed(graphics : Graphics) : Void {
        this.specialAnimation.paintThreedXYZ(graphics, 0, 0, 0);
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
