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
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.CommandListener
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.allbinary.J2MEUtil
// import org.allbinary.game.init.GDGameStaticInitializerFactory
// import org.allbinary.game.level.GDGamePhase1LevelBuilder
// import org.allbinary.input.accelerometer.AccelerometerSensorFactory
// import org.allbinary.input.gyro.AllBinaryOrientationSensor
// import org.allbinary.input.gyro.GyroSensorFactory
// import org.allbinary.media.audio.GDGameSoundsFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.GameInfo
// import org.allbinary.game.GameTypeFactory
// import org.allbinary.game.IntermissionFactory
// import org.allbinary.canvas.FullScreenUtil
// import org.allbinary.debug.DebugFactory
// import org.allbinary.debug.NoDebug
// import org.allbinary.game.GDGameCommandFactory
// import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
// import org.allbinary.game.configuration.GameSpeed
// import org.allbinary.game.configuration.event.ChangedGameFeatureListener
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.GameFeature
// import org.allbinary.game.configuration.feature.GameFeatureFactory
// import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// import org.allbinary.game.combat.canvas.CombatGameCanvas
// import org.allbinary.game.commands.GameCommandsFactory
// import org.allbinary.game.displayable.canvas.BaseMenuBehavior
// import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
// import org.allbinary.game.displayable.canvas.StartIntermissionPaintable
// import org.allbinary.game.identification.GroupFactory
// import org.allbinary.game.input.PlayerGameInput
// import org.allbinary.game.input.event.DownKeyEventHandler
// import org.allbinary.game.input.event.UpKeyEventHandler
// import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.PaintableLayerComposite
// import org.allbinary.game.layer.PlayerGameInputGameLayer
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.map.GDGeographicMap
// import org.allbinary.game.gd.resource.GDResources
// import org.allbinary.game.gd.resource.GDLazyResources
// import org.allbinary.game.score.BasicHighScoresFactory
// import org.allbinary.game.score.NoHighScoresFactory
// import org.allbinary.game.state.GameState
// import org.allbinary.game.tick.OptimizedTickableLayerProcessor
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.displayable.command.MyCommandsFactory
// import org.allbinary.media.audio.music.MusicManagerFactory
// import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
// import org.allbinary.graphics.opengles.CurrentDisplayableFactory
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.graphics.paint.NullPaintable
// import org.allbinary.graphics.paint.InitUpdatePaintable
// import org.allbinary.graphics.paint.NullInitUpdatePaintable
// import org.allbinary.graphics.paint.Paintable
// import org.allbinary.graphics.paint.PaintableInterface
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.layer.event.LayerManagerEventHandler
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.media.AllBinaryVibration
// import org.allbinary.media.audio.AllBinaryMediaManager
// import org.allbinary.game.displayable.canvas.GameProcessor
// import org.allbinary.game.displayable.canvas.InitGameProcessor
// import org.allbinary.game.canvas.GD0LayoutUtil
// import org.allbinary.media.audio.GD0GameMusicFactory
// import org.allbinary.media.audio.PlayerQueue
// import org.allbinary.media.audio.PrimaryPlayerQueueFactory
// import org.allbinary.media.audio.SecondaryPlayerQueueFactory
// import org.allbinary.media.audio.Sound
// import org.allbinary.media.audio.music.MusicManager
// import org.allbinary.media.graphics.geography.map.BasicGeographicMap
// import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
// import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

@global export class GDGamePhase1Canvas extends CombatGameCanvas {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGamePhase1Canvas";
    }
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    imageCache: ImageCache | null = null;
    GD_LAYOUT_COLOR: string | null = null;
    WAIT: i32 = 0;
    portion: i32 = 0;
    gdResources: GDResources | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    stringBuilder: StringMaker | null = null;
    specialAnimation: SpecialAnimation | null = null;
    tileLayerPaintable: PaintableInterface | null = null;
    gdGameInputProcessor: GDGameInputProcessor | null = null;
    downKeyEventHandler: DownKeyEventHandler | null = null;
    upKeyEventHandler: UpKeyEventHandler | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    musicManager: MusicManager | null = null;
    abeClientInformation: AbeClientInformationInterface | null = null;
    initGameProcessor: InitGameProcessor | null = null;
    gamePerformanceInitUpdatePaintable: InitUpdatePaintable | null = null;
    gyroOrientationSensor: AllBinaryOrientationSensor | null = null;
    accelerometerOrientationSensor: AllBinaryOrientationSensor | null = null;
    playerTimeDelayHelper: TimeDelayHelper | null = null;
    primaryPlayerQueue: PlayerQueue | null = null;
    secondaryPlayerQueue: PlayerQueue | null = null;
    features: Features | null = null;
    soundGameFeature: GameFeature | null = null;

    jfields_GDGamePhase1Canvas(): void {
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.imageCache = ImageCacheFactory.getInstance();
    this.GD_LAYOUT_COLOR = "GDLayout1Color";
    this.WAIT = jnp(GameSpeed.getInstance()).getDelay();
    this.portion = 4;
    this.gdResources = GDResources.getInstance();
    this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.stringBuilder = new StringMaker().jinit_StringMaker_0();
    this.specialAnimation = SpecialAnimation.getInstance();
    this.tileLayerPaintable = NullPaintable.getInstance();
    this.gdGameInputProcessor = new GDGameInputProcessor().jinit_GDGameInputProcessor_0();
    this.downKeyEventHandler = DownKeyEventHandler.getInstance();
    this.upKeyEventHandler = UpKeyEventHandler.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    
    
    this.initGameProcessor = new InitGameProcessor().jinit_InitGameProcessor_1(this);
    this.gamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable().jinit_GamePerformanceInitUpdatePaintable_0();
    this.gyroOrientationSensor = GyroSensorFactory.getInstance();
    this.accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();
    this.playerTimeDelayHelper = new TimeDelayHelper().jinit_TimeDelayHelper_1(2000);
    this.primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance();
    this.secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();
    this.features = Features.getInstance();
    this.soundGameFeature = jnp(GameFeatureFactory.getInstance()).SOUND;
    }
    

    jinit_GDGamePhase1Canvas_3(abeClientInformation: AbeClientInformationInterface | null, commandListener: CommandListener | null, allBinaryGameLayerManager: AllBinaryGameLayerManager | null): GDGamePhase1Canvas {
        if (JThrowable.pending !== null) return this;
        super.jinit_CombatGameCanvas_5(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), new GDGameStaticInitializerFactory().jinit_GDGameStaticInitializerFactory_0(), false);
        this.jfields_GDGamePhase1Canvas(); if (JThrowable.pending !== null) return this;
        this.gdResources!.currentLayoutRequiredTotal = 0;
        this.abeClientInformation = abeClientInformation;
        { const jt = MusicManagerFactory.createMusicManager(jnp&lt;GD0GameMusicFactory | null&gt;(GD0GameMusicFactory.getInstance()).soundList); if (JThrowable.pending !== null) return this; this.musicManager = jt; }; if (JThrowable.pending !== null) return this;
        this.cleanupGame(); if (JThrowable.pending !== null) return this;
        jnp(LayerManagerEventHandler.getInstance()).addListener(GroupLayerManagerListener.getInstance()); if (JThrowable.pending !== null) return this;
        let backgroundBasicColor: BasicColor | null = this.smallBasicColorCacheFactory!.getAndOrCreate(this.basicColorUtil!.getARGB(255, 99, 99, 99)); if (JThrowable.pending !== null) return this;
        let foregroundBasicColor: BasicColor | null = this.smallBasicColorCacheFactory!.getAndOrCreate(this.basicColorUtil!.getARGB(255, 255 - backgroundBasicColor!.red, 255 - backgroundBasicColor!.green, 255 - backgroundBasicColor!.blue)); if (JThrowable.pending !== null) return this;
        this.gameLayerManager!.setBackgroundBasicColor(backgroundBasicColor); if (JThrowable.pending !== null) return this;
        this.gameLayerManager!.setForegroundBasicColor(foregroundBasicColor); if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        return this;
    }
    

    getInGameMenuBehavior(): BaseMenuBehavior | null {
        if (JThrowable.pending !== null) return null;
        return BaseMenuBehavior.getInstance();
    }
    

    setProcessGameProcessorInit(): void {
        if (JThrowable.pending !== null) return;
        if (jnp(ProgressCanvasFactory.getInstance()).isInGame()) { if (JThrowable.pending !== null) return;
            this.setProcessGameProcessor(new GameProcessor().jinit_GameProcessor_1(this)); if (JThrowable.pending !== null) return;
            if (this.getMainStateProcessor() == this.initGameProcessor) { if (JThrowable.pending !== null) return;
                if (this.getGameState() == this.gameStateFactory!.PLAYING_GAME_STATE) { if (JThrowable.pending !== null) return;
                    this.setMainStateProcessor(this.getProcessGameProcessor()); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            this.setProcessGameProcessor(this.initGameProcessor); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setPlayingGameState(): void {
        if (JThrowable.pending !== null) return;
        this.setWait(this.WAIT); if (JThrowable.pending !== null) return;
        this.setGameSpecificPaintableP(new GDGamePhase1Canvas_Anon_setPlayingGameState_1().jinit_GDGamePhase1Canvas_Anon_setPlayingGameState_1_0()); if (JThrowable.pending !== null) return;
    }
    

    open(): void {
        if (JThrowable.pending !== null) return;
        super.open(); if (JThrowable.pending !== null) return;
        this.specialAnimation!.open(); if (JThrowable.pending !== null) return;
    }
    

    close(): void {
        if (JThrowable.pending !== null) return;
        super.close(); if (JThrowable.pending !== null) return;
        this.specialAnimation!.close(); if (JThrowable.pending !== null) return;
    }
    

    initSpecialPaint(): void {
        if (JThrowable.pending !== null) return;
        super.initSpecialPaint(); if (JThrowable.pending !== null) return;
        { const jo = GameNotificationEventHandler.getInstance(); if (JThrowable.pending !== null) return; jnp(jo).enabled = false; }; if (JThrowable.pending !== null) return;
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance()); if (JThrowable.pending !== null) return;
    }
    

    mediaInit(): void {
        if (JThrowable.pending !== null) return;
        this.logUtil!.putF(this.commonStrings!.START, this, "mediaInit"); if (JThrowable.pending !== null) return;
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance()); if (JThrowable.pending !== null) return;
    }
    

    updateTouch(): void {
        if (JThrowable.pending !== null) return;
        let gameInfo: GameInfo | null = this.gameLayerManager!.getGameInfo(); if (JThrowable.pending !== null) return;
    }
    

    initConfigurable(abeClientInformation: AbeClientInformationInterface | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let progressCanvas: ProgressCanvas | null = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) break;
            if (jnn(ChangedGameFeatureListener.getInstance()).isChanged()) { if (JThrowable.pending !== null) break;
                super.initConfigurable(abeClientInformation); if (JThrowable.pending !== null) break;
                AllBinaryVibration.init(); if (JThrowable.pending !== null) break;
                super.initConfigurablePortion(this.portion); if (JThrowable.pending !== null) break;
                jnn(ChangedGameFeatureListener.getInstance()).setChanged(false); if (JThrowable.pending !== null) break;
                if (!this.isRunning()) { if (JThrowable.pending !== null) break;
                    return;
                } if (JThrowable.pending !== null) break;
            } else { if (JThrowable.pending !== null) break;
                jnn(progressCanvas).addNormalPortion(4, "Skipping Configurable"); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "initConfigurable", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    threadInit(): void {
        if (JThrowable.pending !== null) return;
        do {
            let portion: i32 = 60;
            super.initApp(this.abeClientInformation); if (JThrowable.pending !== null) break;
            if (!this.isRunning()) { if (JThrowable.pending !== null) break;
                return;
            } if (JThrowable.pending !== null) break;
            if (!this.isInitialized()) { if (JThrowable.pending !== null) break;
                if (!this.isRunning()) { if (JThrowable.pending !== null) break;
                    return;
                } if (JThrowable.pending !== null) break;
                let progressCanvas: ProgressCanvas | null = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) break;
                jnn(progressCanvas).addNormalPortion(this.portion, "Main Processors"); if (JThrowable.pending !== null) break;
                this.setWait(this.WAIT); if (JThrowable.pending !== null) break;
                this.loadState(); if (JThrowable.pending !== null) break;
                let list: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
                let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) break;
                let gameFeatureFactory: GameFeatureFactory | null = GameFeatureFactory.getInstance(); if (JThrowable.pending !== null) break;
                if (jnn(features).isFeature(jnn(gameFeatureFactory).ARTIFICIAL_INTELLEGENCE_PROCESSOR)) { if (JThrowable.pending !== null) break;
                    { const jarg1 = new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer().jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0(); if (JThrowable.pending !== null) break; jnn(list).add(jarg1); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (jnn(features).isFeature(jnn(gameFeatureFactory).GAME_INPUT_LAYER_PROCESSOR)) { if (JThrowable.pending !== null) break;
                    { const jarg1 = new OptimizedGameInputLayerProcessorForCollidableLayer().jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0(); if (JThrowable.pending !== null) break; jnn(list).add(jarg1); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (jnn(features).isFeature(jnn(gameFeatureFactory).TICKABLE_LAYER_PROCESSOR)) { if (JThrowable.pending !== null) break;
                    { const jarg1 = new OptimizedTickableLayerProcessor().jinit_OptimizedTickableLayerProcessor_0(); if (JThrowable.pending !== null) break; jnn(list).add(jarg1); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                jnn(this.gameLayerManager).setLayerProcessorList(list); if (JThrowable.pending !== null) break;
                jnn(progressCanvas).addNormalPortion(this.portion, "Initializing Game"); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            this.addPlayerGameInput(jnn(this.gdGameInputProcessor).getPlayerGameInput()); if (JThrowable.pending !== null) break;
            this.buildGame_1_boolean(false); if (JThrowable.pending !== null) break;
            jnn(FullScreenUtil.getInstance()).initOnRun(this, this.getCustomCommandListener()); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "_init", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    buildGame_1_boolean(isProgress: bool): void {
        if (JThrowable.pending !== null) return;
        { const jt = GD0SpecialAnimation.getInstance2(this, this.gameLayerManager); if (JThrowable.pending !== null) return; this.specialAnimation = jt; }; if (JThrowable.pending !== null) return;
        this.setPlayingGameState(); if (JThrowable.pending !== null) return;
        this.loadResources(jnp(this.gameLayerManager!.getGameInfo()).getCurrentLevel()); if (JThrowable.pending !== null) return;
        let progressCanvas: ProgressCanvas | null = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) return;
        let portion: i32 = 30;
        if (isProgress &amp;&amp; this.isMainCanvas()) { if (JThrowable.pending !== null) return;
            progressCanvas!.start(); if (JThrowable.pending !== null) return;
            jnp(this.getCustomCommandListener()).commandAction(jnp(MyCommandsFactory.getInstance()).SET_DISPLAYABLE, progressCanvas); if (JThrowable.pending !== null) return;
            portion = 4;
        } if (JThrowable.pending !== null) return;
        jnp(PrimaryPlayerQueueFactory.getInstance()).clear(); if (JThrowable.pending !== null) return;
        jnp(SecondaryPlayerQueueFactory.getInstance()).clear(); if (JThrowable.pending !== null) return;
        if (!this.isRunning()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        progressCanvas!.addNormalPortion(this.portion, "Building Game Level"); if (JThrowable.pending !== null) return;
        let layerManager: AllBinaryGameLayerManager | null = this.getLayerManager(); if (JThrowable.pending !== null) return;
        new GDGamePhase1LevelBuilder().jinit_GDGamePhase1LevelBuilder_1(layerManager)!.build(); if (JThrowable.pending !== null) return;
        progressCanvas!.addNormalPortion(this.portion, "Set Background"); if (JThrowable.pending !== null) return;
        if (!this.isRunning()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        progressCanvas!.addNormalPortion(this.portion, "Ending Custom Build"); if (JThrowable.pending !== null) return;
        if (jnp(this.gameLayerManager!.getGameInfo()).getGameType() != jnp(GameTypeFactory.getInstance()).BOT) { if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        super.buildGame(this.portion); if (JThrowable.pending !== null) return;
        jnp(this.getStartIntermissionInterface()).setEnabled(true); if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        jnp(this.getEndLevelIntermissionInterface()).setEnabled(false); if (JThrowable.pending !== null) return;
        this.setGameState(this.gameStateFactory!.PLAYING_GAME_STATE); if (JThrowable.pending !== null) return;
    }
    

    setGameState(gameState: GameState | null): void {
        if (JThrowable.pending !== null) return;
        super.setGameState(gameState); if (JThrowable.pending !== null) return;
        let intermissionFactory: IntermissionFactory | null = IntermissionFactory.getInstance(); if (JThrowable.pending !== null) return;
        if (this.getGameState() == this.gameStateFactory!.PLAYING_GAME_STATE) { if (JThrowable.pending !== null) return;
            this.setMainStateProcessor(this.getProcessGameProcessor()); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (this.getGameState() == intermissionFactory!.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory!.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory!.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) { if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            this.setMainStateProcessor(this.getProcessGameProcessor()); if (JThrowable.pending !== null) return;
        } } if (JThrowable.pending !== null) return;
    }
    

    draw(graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        this.clear(graphics); if (JThrowable.pending !== null) return;
        this.basicSetColorUtil!.setBasicColorP(graphics, this.gameLayerManager!.getForegroundBasicColor()); if (JThrowable.pending !== null) return;
        this.tileLayerPaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.gameLayerManager!.paint(graphics, 0, 0); if (JThrowable.pending !== null) return;
        this.nonBotPaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.gameSpecificPaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.touchPaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.screenCapture!.saveFrame(); if (JThrowable.pending !== null) return;
        jnp(this.getTouchPaintableP()).paint(graphics); if (JThrowable.pending !== null) return;
    }
    

    processGame(): void {
        if (JThrowable.pending !== null) return;
        if (this.playerTimeDelayHelper!.isTimeTNT()) { if (JThrowable.pending !== null) return;
            if (this.features!.isFeature(this.soundGameFeature)) { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        super.processGame(); if (JThrowable.pending !== null) return;
        this.gamePerformanceInitUpdatePaintable!.update(); if (JThrowable.pending !== null) return;
    }
    

    processPlayingGame(): void {
        if (JThrowable.pending !== null) return;
        this.gdNodeStatsFactory!.reset(); if (JThrowable.pending !== null) return;
        this.musicManager!.process(); if (JThrowable.pending !== null) return;
        this.gdGameInputProcessor!.process(this.gameLayerManager, this.specialAnimation); if (JThrowable.pending !== null) return;
        super.processPlayingGame(); if (JThrowable.pending !== null) return;
        this.specialAnimation!.process(); if (JThrowable.pending !== null) return;
        this.gdNodeStatsFactory!.log(this.stringBuilder, this); if (JThrowable.pending !== null) return;
    }
    

    nextSong(nextSongSound: Sound | null, leftVolume: i32, rightVolume: i32): void {
        if (JThrowable.pending !== null) return;
        this.musicManager!.nextSong(nextSongSound, leftVolume, rightVolume); if (JThrowable.pending !== null) return;
    }
    

    endGameThread(): void {
        if (JThrowable.pending !== null) return;
        super.endGameThread(); if (JThrowable.pending !== null) return;
        this.musicManager!.stop(); if (JThrowable.pending !== null) return;
    }
    

    addCommands(): void {
        if (JThrowable.pending !== null) return;
        let gdGameCommandFactory: GDGameCommandFactory | null = GDGameCommandFactory.getInstance(); if (JThrowable.pending !== null) return;
        let gameCommandsFactory: GameCommandsFactory | null = GameCommandsFactory.getInstance(); if (JThrowable.pending !== null) return;
        let myCommandsFactory: MyCommandsFactory | null = MyCommandsFactory.getInstance(); if (JThrowable.pending !== null) return;
        if (DebugFactory.getInstance() != NoDebug.getInstance()) { if (JThrowable.pending !== null) return;
            this.addCommand(gameCommandsFactory!.START_TRACE); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addCommand(gameCommandsFactory!.RESTART_COMMAND); if (JThrowable.pending !== null) return;
        this.addCommand(myCommandsFactory!.PAUSE_COMMAND); if (JThrowable.pending !== null) return;
        this.addCommand(gameCommandsFactory!.QUIT_COMMAND); if (JThrowable.pending !== null) return;
    }
    

    handleRawKey(keyCode: i32, deviceId: i32, repeated: bool): void {
    }
    

    addKeyInputListener(playerGameInput: PlayerGameInput | null): void {
        if (JThrowable.pending !== null) return;
        super.addKeyInputListener(playerGameInput); if (JThrowable.pending !== null) return;
        jnp(this.downKeyEventHandler!.getInstanceForPlayer(playerGameInput!.getPlayerInputId())).addListenerSingleThreaded(playerGameInput); if (JThrowable.pending !== null) return;
        jnp(this.upKeyEventHandler!.getInstanceForPlayer(playerGameInput!.getPlayerInputId())).addListenerSingleThreaded(playerGameInput); if (JThrowable.pending !== null) return;
    }
    

    removeAllGameKeyInputListenersOnBuild(): void {
    }
    

    removeKeyInputListener(playerGameInput: PlayerGameInput | null): void {
        if (JThrowable.pending !== null) return;
        super.removeKeyInputListener(playerGameInput); if (JThrowable.pending !== null) return;
        this.downKeyEventHandler!.removeListener(playerGameInput); if (JThrowable.pending !== null) return;
        this.upKeyEventHandler!.removeListener(playerGameInput); if (JThrowable.pending !== null) return;
    }
    

    setRunning(running: bool): void {
        if (JThrowable.pending !== null) return;
        super.setRunning(running); if (JThrowable.pending !== null) return;
        do {
            let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) break;
            if ((jnn(features).isDefault(jnn(OpenGLFeatureFactory.getInstance()).OPENGL) || J2MEUtil.isHTML()) &amp;&amp; !running) { if (JThrowable.pending !== null) break;
                let currentDisplayableFactory: CurrentDisplayableFactory | null = CurrentDisplayableFactory.getInstance(); if (JThrowable.pending !== null) break;
                jnn(currentDisplayableFactory).clearRunnable(); if (JThrowable.pending !== null) break;
                this.end(); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.SET_RUNNING, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    end2(): void {
    }
    

    end(): void {
        if (JThrowable.pending !== null) return;
        do {
            super.end(); if (JThrowable.pending !== null) break;
            jnn(this.musicManager).stop(); if (JThrowable.pending !== null) break;
            this.cleanupManager(); if (JThrowable.pending !== null) break;
            jnn(this.specialAnimation).reset(); if (JThrowable.pending !== null) break;
            jnn(GDGameGlobals.getInstance()).reset(); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).END); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.END, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

@global export class GDGamePhase1Canvas_Anon_setPlayingGameState_1 extends Paintable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGamePhase1Canvas_Anon_setPlayingGameState_1";
    }
    specialAnimation: SpecialAnimation | null = null;

    jfields_GDGamePhase1Canvas_Anon_setPlayingGameState_1(): void {
        
    }
        

        jinit_GDGamePhase1Canvas_Anon_setPlayingGameState_1_0(): GDGamePhase1Canvas_Anon_setPlayingGameState_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_Paintable_0();
            this.jfields_GDGamePhase1Canvas_Anon_setPlayingGameState_1();
            { const jt = GD0SpecialAnimation.getInstance(); if (JThrowable.pending !== null) return this; this.specialAnimation = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        paint(graphics: Graphics | null): void {
            if (JThrowable.pending !== null) return;
            this.specialAnimation!.paintXY(graphics, 0, 0); if (JThrowable.pending !== null) return;
        }
        

        paintThreed(graphics: Graphics | null): void {
            if (JThrowable.pending !== null) return;
            this.specialAnimation!.paintThreedXYZ(graphics, 0, 0, 0); if (JThrowable.pending !== null) return;
        }
}

</xsl:text>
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
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.CommandListener
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.allbinary.J2MEUtil
// import org.allbinary.game.init.GDGameStaticInitializerFactory
// import org.allbinary.game.level.GDGameTitleLevelBuilder
// import org.allbinary.input.accelerometer.AccelerometerSensorFactory
// import org.allbinary.input.gyro.AllBinaryOrientationSensor
// import org.allbinary.input.gyro.GyroSensorFactory
// import org.allbinary.media.audio.GDGameSoundsFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.GameInfo
// import org.allbinary.game.GameTypeFactory
// import org.allbinary.game.IntermissionFactory
// import org.allbinary.canvas.FullScreenUtil
// import org.allbinary.debug.DebugFactory
// import org.allbinary.debug.NoDebug
// import org.allbinary.game.GDGameCommandFactory
// import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
// import org.allbinary.game.configuration.GameSpeed
// import org.allbinary.game.configuration.event.ChangedGameFeatureListener
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.GameFeature
// import org.allbinary.game.configuration.feature.GameFeatureFactory
// import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// import org.allbinary.game.combat.canvas.CombatGameCanvas
// import org.allbinary.game.commands.GameCommandsFactory
// import org.allbinary.game.displayable.canvas.BaseMenuBehavior
// import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
// import org.allbinary.game.displayable.canvas.StartIntermissionPaintable
// import org.allbinary.game.identification.GroupFactory
// import org.allbinary.game.input.PlayerGameInput
// import org.allbinary.game.input.event.DownKeyEventHandler
// import org.allbinary.game.input.event.UpKeyEventHandler
// import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.PaintableLayerComposite
// import org.allbinary.game.layer.PlayerGameInputGameLayer
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.map.GDGeographicMap
// import org.allbinary.game.gd.resource.GDResources
// import org.allbinary.game.gd.resource.GDLazyResources
// import org.allbinary.game.score.BasicHighScoresFactory
// import org.allbinary.game.score.NoHighScoresFactory
// import org.allbinary.game.state.GameState
// import org.allbinary.game.tick.OptimizedTickableLayerProcessor
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.displayable.command.MyCommandsFactory
// import org.allbinary.media.audio.music.MusicManagerFactory
// import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
// import org.allbinary.graphics.opengles.CurrentDisplayableFactory
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.graphics.paint.NullPaintable
// import org.allbinary.graphics.paint.InitUpdatePaintable
// import org.allbinary.graphics.paint.NullInitUpdatePaintable
// import org.allbinary.graphics.paint.Paintable
// import org.allbinary.graphics.paint.PaintableInterface
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.layer.event.LayerManagerEventHandler
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.media.AllBinaryVibration
// import org.allbinary.media.audio.AllBinaryMediaManager
// import org.allbinary.game.displayable.canvas.GameProcessor
// import org.allbinary.game.displayable.canvas.InitGameProcessor
// import org.allbinary.game.canvas.GD1LayoutUtil
// import org.allbinary.media.audio.GD1GameMusicFactory
// import org.allbinary.media.audio.PlayerQueue
// import org.allbinary.media.audio.PrimaryPlayerQueueFactory
// import org.allbinary.media.audio.SecondaryPlayerQueueFactory
// import org.allbinary.media.audio.Sound
// import org.allbinary.media.audio.music.MusicManager
// import org.allbinary.media.graphics.geography.map.BasicGeographicMap
// import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
// import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

@global export class GDGameTitleCanvas extends CombatGameCanvas {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGameTitleCanvas";
    }
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    imageCache: ImageCache | null = null;
    GD_LAYOUT_COLOR: string | null = null;
    WAIT: i32 = 0;
    portion: i32 = 0;
    gdResources: GDResources | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;
    stringBuilder: StringMaker | null = null;
    specialAnimation: SpecialAnimation | null = null;
    tileLayerPaintable: PaintableInterface | null = null;
    gdGameInputProcessor: GDGameInputProcessor | null = null;
    downKeyEventHandler: DownKeyEventHandler | null = null;
    upKeyEventHandler: UpKeyEventHandler | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    musicManager: MusicManager | null = null;
    abeClientInformation: AbeClientInformationInterface | null = null;
    initGameProcessor: InitGameProcessor | null = null;
    gamePerformanceInitUpdatePaintable: InitUpdatePaintable | null = null;
    gyroOrientationSensor: AllBinaryOrientationSensor | null = null;
    accelerometerOrientationSensor: AllBinaryOrientationSensor | null = null;
    playerTimeDelayHelper: TimeDelayHelper | null = null;
    primaryPlayerQueue: PlayerQueue | null = null;
    secondaryPlayerQueue: PlayerQueue | null = null;
    features: Features | null = null;
    soundGameFeature: GameFeature | null = null;

    jfields_GDGameTitleCanvas(): void {
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.imageCache = ImageCacheFactory.getInstance();
    this.GD_LAYOUT_COLOR = "GDLayout2Color";
    this.WAIT = jnp(GameSpeed.getInstance()).getDelay();
    this.portion = 4;
    this.gdResources = GDResources.getInstance();
    this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.stringBuilder = new StringMaker().jinit_StringMaker_0();
    this.specialAnimation = SpecialAnimation.getInstance();
    this.tileLayerPaintable = NullPaintable.getInstance();
    this.gdGameInputProcessor = new GDGameInputProcessor().jinit_GDGameInputProcessor_0();
    this.downKeyEventHandler = DownKeyEventHandler.getInstance();
    this.upKeyEventHandler = UpKeyEventHandler.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    
    
    this.initGameProcessor = new InitGameProcessor().jinit_InitGameProcessor_1(this);
    this.gamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable().jinit_GamePerformanceInitUpdatePaintable_0();
    this.gyroOrientationSensor = GyroSensorFactory.getInstance();
    this.accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();
    this.playerTimeDelayHelper = new TimeDelayHelper().jinit_TimeDelayHelper_1(2000);
    this.primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance();
    this.secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();
    this.features = Features.getInstance();
    this.soundGameFeature = jnp(GameFeatureFactory.getInstance()).SOUND;
    }
    

    jinit_GDGameTitleCanvas_3(abeClientInformation: AbeClientInformationInterface | null, commandListener: CommandListener | null, allBinaryGameLayerManager: AllBinaryGameLayerManager | null): GDGameTitleCanvas {
        if (JThrowable.pending !== null) return this;
        super.jinit_CombatGameCanvas_5(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), new GDGameStaticInitializerFactory().jinit_GDGameStaticInitializerFactory_0(), false);
        this.jfields_GDGameTitleCanvas(); if (JThrowable.pending !== null) return this;
        this.imageCache!.initProgress(); if (JThrowable.pending !== null) return this;
        let resourceStringArray: StaticArray&lt;string | null&gt; | null = this.gdResources!.resourceStringArray;
        this.gdResources!.currentLayoutRequiredTotal = resourceStringArray!.length;
        this.abeClientInformation = abeClientInformation;
        { const jt = MusicManagerFactory.createMusicManager(jnp&lt;GD1GameMusicFactory | null&gt;(GD1GameMusicFactory.getInstance()).soundList); if (JThrowable.pending !== null) return this; this.musicManager = jt; }; if (JThrowable.pending !== null) return this;
        this.cleanupGame(); if (JThrowable.pending !== null) return this;
        jnp(LayerManagerEventHandler.getInstance()).addListener(GroupLayerManagerListener.getInstance()); if (JThrowable.pending !== null) return this;
        let backgroundBasicColor: BasicColor | null = this.smallBasicColorCacheFactory!.getAndOrCreate(this.basicColorUtil!.getARGB(255, 209, 209, 209)); if (JThrowable.pending !== null) return this;
        let foregroundBasicColor: BasicColor | null = this.smallBasicColorCacheFactory!.getAndOrCreate(this.basicColorUtil!.getARGB(255, 255 - backgroundBasicColor!.red, 255 - backgroundBasicColor!.green, 255 - backgroundBasicColor!.blue)); if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        this.gameLayerManager!.setBackgroundBasicColor(backgroundBasicColor); if (JThrowable.pending !== null) return this;
        this.gameLayerManager!.setForegroundBasicColor(foregroundBasicColor); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    getInGameMenuBehavior(): BaseMenuBehavior | null {
        if (JThrowable.pending !== null) return null;
        return BaseMenuBehavior.getInstance();
    }
    

    setProcessGameProcessorInit(): void {
        if (JThrowable.pending !== null) return;
        if (jnp(ProgressCanvasFactory.getInstance()).isInGame()) { if (JThrowable.pending !== null) return;
            this.setProcessGameProcessor(new GameProcessor().jinit_GameProcessor_1(this)); if (JThrowable.pending !== null) return;
            if (this.getMainStateProcessor() == this.initGameProcessor) { if (JThrowable.pending !== null) return;
                if (this.getGameState() == this.gameStateFactory!.PLAYING_GAME_STATE) { if (JThrowable.pending !== null) return;
                    this.setMainStateProcessor(this.getProcessGameProcessor()); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            this.setProcessGameProcessor(this.initGameProcessor); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setPlayingGameState(): void {
        if (JThrowable.pending !== null) return;
        this.setWait(this.WAIT); if (JThrowable.pending !== null) return;
        this.setGameSpecificPaintableP(new GDGameTitleCanvas_Anon_setPlayingGameState_1().jinit_GDGameTitleCanvas_Anon_setPlayingGameState_1_0()); if (JThrowable.pending !== null) return;
    }
    

    open(): void {
        if (JThrowable.pending !== null) return;
        super.open(); if (JThrowable.pending !== null) return;
        this.specialAnimation!.open(); if (JThrowable.pending !== null) return;
    }
    

    close(): void {
        if (JThrowable.pending !== null) return;
        super.close(); if (JThrowable.pending !== null) return;
        this.specialAnimation!.close(); if (JThrowable.pending !== null) return;
    }
    

    initSpecialPaint(): void {
        if (JThrowable.pending !== null) return;
        super.initSpecialPaint(); if (JThrowable.pending !== null) return;
        { const jo = GameNotificationEventHandler.getInstance(); if (JThrowable.pending !== null) return; jnp(jo).enabled = false; }; if (JThrowable.pending !== null) return;
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance()); if (JThrowable.pending !== null) return;
    }
    

    mediaInit(): void {
        if (JThrowable.pending !== null) return;
        this.logUtil!.putF(this.commonStrings!.START, this, "mediaInit"); if (JThrowable.pending !== null) return;
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance()); if (JThrowable.pending !== null) return;
    }
    

    updateTouch(): void {
        if (JThrowable.pending !== null) return;
        let gameInfo: GameInfo | null = this.gameLayerManager!.getGameInfo(); if (JThrowable.pending !== null) return;
    }
    

    initConfigurable(abeClientInformation: AbeClientInformationInterface | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let progressCanvas: ProgressCanvas | null = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) break;
            if (jnn(ChangedGameFeatureListener.getInstance()).isChanged()) { if (JThrowable.pending !== null) break;
                super.initConfigurable(abeClientInformation); if (JThrowable.pending !== null) break;
                AllBinaryVibration.init(); if (JThrowable.pending !== null) break;
                super.initConfigurablePortion(this.portion); if (JThrowable.pending !== null) break;
                jnn(ChangedGameFeatureListener.getInstance()).setChanged(false); if (JThrowable.pending !== null) break;
                if (!this.isRunning()) { if (JThrowable.pending !== null) break;
                    return;
                } if (JThrowable.pending !== null) break;
            } else { if (JThrowable.pending !== null) break;
                jnn(progressCanvas).addNormalPortion(4, "Skipping Configurable"); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "initConfigurable", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    threadInit(): void {
        if (JThrowable.pending !== null) return;
        do {
            let portion: i32 = 60;
            super.initApp(this.abeClientInformation); if (JThrowable.pending !== null) break;
            if (!this.isRunning()) { if (JThrowable.pending !== null) break;
                return;
            } if (JThrowable.pending !== null) break;
            if (!this.isInitialized()) { if (JThrowable.pending !== null) break;
                if (!this.isRunning()) { if (JThrowable.pending !== null) break;
                    return;
                } if (JThrowable.pending !== null) break;
                let progressCanvas: ProgressCanvas | null = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) break;
                jnn(progressCanvas).addNormalPortion(this.portion, "Main Processors"); if (JThrowable.pending !== null) break;
                this.setWait(this.WAIT); if (JThrowable.pending !== null) break;
                this.loadState(); if (JThrowable.pending !== null) break;
                let list: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
                let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) break;
                let gameFeatureFactory: GameFeatureFactory | null = GameFeatureFactory.getInstance(); if (JThrowable.pending !== null) break;
                if (jnn(features).isFeature(jnn(gameFeatureFactory).ARTIFICIAL_INTELLEGENCE_PROCESSOR)) { if (JThrowable.pending !== null) break;
                    { const jarg1 = new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer().jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0(); if (JThrowable.pending !== null) break; jnn(list).add(jarg1); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (jnn(features).isFeature(jnn(gameFeatureFactory).GAME_INPUT_LAYER_PROCESSOR)) { if (JThrowable.pending !== null) break;
                    { const jarg1 = new OptimizedGameInputLayerProcessorForCollidableLayer().jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0(); if (JThrowable.pending !== null) break; jnn(list).add(jarg1); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (jnn(features).isFeature(jnn(gameFeatureFactory).TICKABLE_LAYER_PROCESSOR)) { if (JThrowable.pending !== null) break;
                    { const jarg1 = new OptimizedTickableLayerProcessor().jinit_OptimizedTickableLayerProcessor_0(); if (JThrowable.pending !== null) break; jnn(list).add(jarg1); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                jnn(this.gameLayerManager).setLayerProcessorList(list); if (JThrowable.pending !== null) break;
                jnn(progressCanvas).addNormalPortion(this.portion, "Initializing Game"); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            this.addPlayerGameInput(jnn(this.gdGameInputProcessor).getPlayerGameInput()); if (JThrowable.pending !== null) break;
            this.buildGame_1_boolean(false); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "_init", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    buildGame_1_boolean(isProgress: bool): void {
        if (JThrowable.pending !== null) return;
        { const jt = GD1SpecialAnimation.getInstance2(this, this.gameLayerManager); if (JThrowable.pending !== null) return; this.specialAnimation = jt; }; if (JThrowable.pending !== null) return;
        this.setPlayingGameState(); if (JThrowable.pending !== null) return;
        this.loadResources(jnp(this.gameLayerManager!.getGameInfo()).getCurrentLevel()); if (JThrowable.pending !== null) return;
        let progressCanvas: ProgressCanvas | null = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) return;
        let portion: i32 = 30;
        if (isProgress &amp;&amp; this.isMainCanvas()) { if (JThrowable.pending !== null) return;
            progressCanvas!.start(); if (JThrowable.pending !== null) return;
            jnp(this.getCustomCommandListener()).commandAction(jnp(MyCommandsFactory.getInstance()).SET_DISPLAYABLE, progressCanvas); if (JThrowable.pending !== null) return;
            portion = 4;
        } if (JThrowable.pending !== null) return;
        jnp(PrimaryPlayerQueueFactory.getInstance()).clear(); if (JThrowable.pending !== null) return;
        jnp(SecondaryPlayerQueueFactory.getInstance()).clear(); if (JThrowable.pending !== null) return;
        if (!this.isRunning()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        progressCanvas!.addNormalPortion(this.portion, "Building Game Level"); if (JThrowable.pending !== null) return;
        let layerManager: AllBinaryGameLayerManager | null = this.getLayerManager(); if (JThrowable.pending !== null) return;
        new GDGameTitleLevelBuilder().jinit_GDGameTitleLevelBuilder_1(layerManager)!.build(); if (JThrowable.pending !== null) return;
        progressCanvas!.addNormalPortion(this.portion, "Set Background"); if (JThrowable.pending !== null) return;
        if (!this.isRunning()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        progressCanvas!.addNormalPortion(this.portion, "Ending Custom Build"); if (JThrowable.pending !== null) return;
        if (jnp(this.gameLayerManager!.getGameInfo()).getGameType() != jnp(GameTypeFactory.getInstance()).BOT) { if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        super.buildGame(this.portion); if (JThrowable.pending !== null) return;
        jnp(this.getStartIntermissionInterface()).setEnabled(true); if (JThrowable.pending !== null) return;
        jnp(this.getEndLevelIntermissionInterface()).setEnabled(false); if (JThrowable.pending !== null) return;
        this.setGameState(this.gameStateFactory!.PLAYING_GAME_STATE); if (JThrowable.pending !== null) return;
    }
    

    setGameState(gameState: GameState | null): void {
        if (JThrowable.pending !== null) return;
        super.setGameState(gameState); if (JThrowable.pending !== null) return;
        let intermissionFactory: IntermissionFactory | null = IntermissionFactory.getInstance(); if (JThrowable.pending !== null) return;
        if (this.getGameState() == this.gameStateFactory!.PLAYING_GAME_STATE) { if (JThrowable.pending !== null) return;
            this.setMainStateProcessor(this.getProcessGameProcessor()); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (this.getGameState() == intermissionFactory!.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory!.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory!.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) { if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            this.setMainStateProcessor(this.getProcessGameProcessor()); if (JThrowable.pending !== null) return;
        } } if (JThrowable.pending !== null) return;
    }
    

    draw(graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        this.clear(graphics); if (JThrowable.pending !== null) return;
        this.basicSetColorUtil!.setBasicColorP(graphics, this.gameLayerManager!.getForegroundBasicColor()); if (JThrowable.pending !== null) return;
        this.tileLayerPaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.gameLayerManager!.paint(graphics, 0, 0); if (JThrowable.pending !== null) return;
        this.nonBotPaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.gameSpecificPaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.touchPaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.screenCapture!.saveFrame(); if (JThrowable.pending !== null) return;
        jnp(this.getTouchPaintableP()).paint(graphics); if (JThrowable.pending !== null) return;
    }
    

    processGame(): void {
        if (JThrowable.pending !== null) return;
        if (this.playerTimeDelayHelper!.isTimeTNT()) { if (JThrowable.pending !== null) return;
            if (this.features!.isFeature(this.soundGameFeature)) { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        super.processGame(); if (JThrowable.pending !== null) return;
        this.gamePerformanceInitUpdatePaintable!.update(); if (JThrowable.pending !== null) return;
    }
    

    processPlayingGame(): void {
        if (JThrowable.pending !== null) return;
        this.gdNodeStatsFactory!.reset(); if (JThrowable.pending !== null) return;
        this.musicManager!.process(); if (JThrowable.pending !== null) return;
        this.gdGameInputProcessor!.process(this.gameLayerManager, this.specialAnimation); if (JThrowable.pending !== null) return;
        super.processPlayingGame(); if (JThrowable.pending !== null) return;
        this.specialAnimation!.process(); if (JThrowable.pending !== null) return;
        this.gdNodeStatsFactory!.log(this.stringBuilder, this); if (JThrowable.pending !== null) return;
    }
    

    nextSong(nextSongSound: Sound | null, leftVolume: i32, rightVolume: i32): void {
        if (JThrowable.pending !== null) return;
        this.musicManager!.nextSong(nextSongSound, leftVolume, rightVolume); if (JThrowable.pending !== null) return;
    }
    

    endGameThread(): void {
        if (JThrowable.pending !== null) return;
        super.endGameThread(); if (JThrowable.pending !== null) return;
        this.musicManager!.stop(); if (JThrowable.pending !== null) return;
    }
    

    addCommands(): void {
        if (JThrowable.pending !== null) return;
        let gdGameCommandFactory: GDGameCommandFactory | null = GDGameCommandFactory.getInstance(); if (JThrowable.pending !== null) return;
        let gameCommandsFactory: GameCommandsFactory | null = GameCommandsFactory.getInstance(); if (JThrowable.pending !== null) return;
        let myCommandsFactory: MyCommandsFactory | null = MyCommandsFactory.getInstance(); if (JThrowable.pending !== null) return;
        if (DebugFactory.getInstance() != NoDebug.getInstance()) { if (JThrowable.pending !== null) return;
            this.addCommand(gameCommandsFactory!.START_TRACE); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.addCommand(gameCommandsFactory!.RESTART_COMMAND); if (JThrowable.pending !== null) return;
        this.addCommand(myCommandsFactory!.PAUSE_COMMAND); if (JThrowable.pending !== null) return;
        this.addCommand(gameCommandsFactory!.QUIT_COMMAND); if (JThrowable.pending !== null) return;
    }
    

    handleRawKey(keyCode: i32, deviceId: i32, repeated: bool): void {
    }
    

    addKeyInputListener(playerGameInput: PlayerGameInput | null): void {
        if (JThrowable.pending !== null) return;
        super.addKeyInputListener(playerGameInput); if (JThrowable.pending !== null) return;
        jnp(this.downKeyEventHandler!.getInstanceForPlayer(playerGameInput!.getPlayerInputId())).addListenerSingleThreaded(playerGameInput); if (JThrowable.pending !== null) return;
        jnp(this.upKeyEventHandler!.getInstanceForPlayer(playerGameInput!.getPlayerInputId())).addListenerSingleThreaded(playerGameInput); if (JThrowable.pending !== null) return;
    }
    

    removeKeyInputListener(playerGameInput: PlayerGameInput | null): void {
        if (JThrowable.pending !== null) return;
        super.removeKeyInputListener(playerGameInput); if (JThrowable.pending !== null) return;
        this.downKeyEventHandler!.removeListener(playerGameInput); if (JThrowable.pending !== null) return;
        this.upKeyEventHandler!.removeListener(playerGameInput); if (JThrowable.pending !== null) return;
    }
    

    setRunning(running: bool): void {
        if (JThrowable.pending !== null) return;
        super.setRunning(running); if (JThrowable.pending !== null) return;
        do {
            let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) break;
            if ((jnn(features).isDefault(jnn(OpenGLFeatureFactory.getInstance()).OPENGL) || J2MEUtil.isHTML()) &amp;&amp; !running) { if (JThrowable.pending !== null) break;
                let currentDisplayableFactory: CurrentDisplayableFactory | null = CurrentDisplayableFactory.getInstance(); if (JThrowable.pending !== null) break;
                jnn(currentDisplayableFactory).clearRunnable(); if (JThrowable.pending !== null) break;
                this.end(); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.SET_RUNNING, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    end2(): void {
    }
    

    end(): void {
        if (JThrowable.pending !== null) return;
        do {
            super.end(); if (JThrowable.pending !== null) break;
            jnn(this.musicManager).stop(); if (JThrowable.pending !== null) break;
            this.cleanupManager(); if (JThrowable.pending !== null) break;
            jnn(this.specialAnimation).reset(); if (JThrowable.pending !== null) break;
            jnn(GDGameGlobals.getInstance()).reset(); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).END); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.END, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

@global export class GDGameTitleCanvas_Anon_setPlayingGameState_1 extends Paintable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGameTitleCanvas_Anon_setPlayingGameState_1";
    }
    specialAnimation: SpecialAnimation | null = null;

    jfields_GDGameTitleCanvas_Anon_setPlayingGameState_1(): void {
        
    }
        

        jinit_GDGameTitleCanvas_Anon_setPlayingGameState_1_0(): GDGameTitleCanvas_Anon_setPlayingGameState_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_Paintable_0();
            this.jfields_GDGameTitleCanvas_Anon_setPlayingGameState_1();
            { const jt = GD1SpecialAnimation.getInstance(); if (JThrowable.pending !== null) return this; this.specialAnimation = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        paint(graphics: Graphics | null): void {
            if (JThrowable.pending !== null) return;
            this.specialAnimation!.paintXY(graphics, 0, 0); if (JThrowable.pending !== null) return;
        }
        

        paintThreed(graphics: Graphics | null): void {
            if (JThrowable.pending !== null) return;
            this.specialAnimation!.paintThreedXYZ(graphics, 0, 0, 0); if (JThrowable.pending !== null) return;
        }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
