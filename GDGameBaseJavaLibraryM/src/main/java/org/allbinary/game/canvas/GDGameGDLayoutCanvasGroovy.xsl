<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolBackground" select="(//objects)[8]/name"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary * * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. * * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. * * Created By: Travis Berthelot * */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.CommandListener;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.J2MEUtil;
import org.allbinary.game.init.GDGameStaticInitializerFactory;
import org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>LevelBuilder;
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
import org.allbinary.game.displayable.canvas.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MenuBehavior;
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
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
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

@groovy.transform.CompileStatic
public class GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>Canvas extends CombatGameCanvas {
    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final ImageCache imageCache = ImageCacheFactory.getInstance();

    private final String GD_LAYOUT_COLOR = 'GDLayout1Color';

    private final int WAIT = GameSpeed.getInstance().getDelay();

    private final int portion = 4;

    private final GDResources gdResources = GDResources.getInstance();

    private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

    private final StringMaker stringBuilder = new StringMaker();

    private SpecialAnimation specialAnimation = SpecialAnimation.getInstance();

    private PaintableInterface tileLayerPaintable = NullPaintable.getInstance();

    private final GDGameInputProcessor gdGameInputProcessor = new GDGameInputProcessor();

    private final DownKeyEventHandler downKeyEventHandler = DownKeyEventHandler.getInstance();

    private final UpKeyEventHandler upKeyEventHandler = UpKeyEventHandler.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final MusicManager musicManager;

    private final AbeClientInformationInterface abeClientInformation;

    public GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>Canvas(final AbeClientInformationInterface abeClientInformation, final CommandListener commandListener, final AllBinaryGameLayerManager allBinaryGameLayerManager) throws Exception {
        super(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), new GDGameStaticInitializerFactory(), false);
        this.gdResources.@currentLayoutRequiredTotal = 0;
        this.@abeClientInformation = abeClientInformation;
        this.@musicManager = MusicManagerFactory.createMusicManager(GD0GameMusicFactory.getInstance().@soundList);
        this.cleanupGame();
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance());
        //Using Layout Color before any - //Scene</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> Action
        final BasicColor backgroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, 99, 99, 99));
        //GD_LAYOUT_COLOR
        final BasicColor foregroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, 255 - backgroundBasicColor.@red, 255 - backgroundBasicColor.@green, 255 - backgroundBasicColor.@blue));
        //GD_LAYOUT_COLOR
        this.@gameLayerManager.set</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>BasicColor(backgroundBasicColor);
        this.@gameLayerManager.setForegroundBasicColor(foregroundBasicColor);
    }

    @Override
    public </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MenuBehavior getInGameMenuBehavior() {
        return </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MenuBehavior.getInstance();
    }

    private final InitGameProcessor initGameProcessor = new InitGameProcessor(this);

    @Override
    protected void setProcessGameProcessorInit() {
        if (ProgressCanvasFactory.getInstance().isInGame()) {
            this.setProcessGameProcessor(new GameProcessor(this));
            if (this.getMainStateProcessor() === this.initGameProcessor) {
                if (this.getGameState() == this.@gameStateFactory.PLAYING_GAME_STATE) {
                    this.setMainStateProcessor(this.getProcessGameProcessor());
                }
            }
        } else {
            this.setProcessGameProcessor(this.initGameProcessor);
        }
    }

    public void setPlayingGameState() {
        this.setWait(this.WAIT);
        //super.setPlayingGameState();
        this.setGameSpecificPaintableP(new Paintable() {
                @groovy.transform.PackageScope final SpecialAnimation specialAnimation = GD0SpecialAnimation.getInstance();

                @Override
                public void paint(Graphics graphics) {
                    this.specialAnimation.paintXY(graphics, 0, 0);
                }

                @Override
                public void paintThreed(Graphics graphics) {
                    this.specialAnimation.paintThreedXYZ(graphics, 0, 0, 0);
                }

            });
    }

    @Override
    public void open() {
        super.open();
        this.specialAnimation.open();
    }

    @Override
    public void close() {
        super.close();
        this.specialAnimation.close();
    }

    @Override
    protected void initSpecialPaint() {
        super.initSpecialPaint();
        GameNotificationEventHandler.getInstance().@enabled = false;
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance());
    }

    @Override
    public void mediaInit() throws Exception {
        this.@logUtil.putF(this.@commonStrings.START, this, 'mediaInit');
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance());
    }

    //Don't Auto Hide instead update the list
    @Override
    protected void updateTouch() throws Exception {
        GameInfo gameInfo = this.@gameLayerManager.getGameInfo();
    }

    @Override
    protected synchronized void initConfigurable(final AbeClientInformationInterface abeClientInformation) throws Exception {
        try {
            final ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation);
                //GroupLayerManagerListener.getInstance().init(SIZE);
                AllBinaryVibration.init();
                super.initConfigurablePortion(this.portion);
                ChangedGameFeatureListener.getInstance().setChanged(false);
                if (!this.isRunning()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion(4, 'Skipping Configurable');
            }
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, 'initConfigurable', e);
        }
    }

    @Override
    protected void threadInit() throws Exception {
        try {
            //this.logUtil.putF(this.commonStrings.START, this, "threadInit");
            final int portion = 60;
            super.initApp(this.abeClientInformation);
            if (!this.isRunning()) {
                return;
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return;
                }
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.addNormalPortion(this.portion, 'Main Processors');
                this.setWait(this.WAIT);
                this.loadState();
                BasicArrayList list = new BasicArrayListD();
                Features features = Features.getInstance();
                GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
                if (features.isFeature(gameFeatureFactory.@ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.@GAME_INPUT_LAYER_PROCESSOR)) {
                    //list.add(new GDGameInputProcessor());
                    list.add(new OptimizedGameInputLayerProcessorForCollidableLayer());
                }
                //}
                if (features.isFeature(gameFeatureFactory.@TICKABLE_LAYER_PROCESSOR)) {
                    list.add(new OptimizedTickableLayerProcessor());
                }
                this.@gameLayerManager.setLayerProcessorList(list);
                progressCanvas.addNormalPortion(this.portion, 'Initializing Game');
            }
            this.addPlayerGameInput(this.gdGameInputProcessor.getPlayerGameInput());
            this.buildGame(false);
            FullScreenUtil.getInstance().initOnRun(this, this.getCustomCommandListener());
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, '_init', e);
        }
    }

    public void buildGame(boolean isProgress) throws Exception {
        //this.logUtil.putF(this.commonStrings.START, this, "buildGame");
        this.@specialAnimation = GD0SpecialAnimation.getInstance(this, this.@gameLayerManager);
        this.setPlayingGameState();
        this.loadResources(this.@gameLayerManager.getGameInfo().getCurrentLevel());
        final ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        int portion = 30;
        if (isProgress &amp;&amp; this.isMainCanvas()) {
            progressCanvas.start();
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().@SET_DISPLAYABLE, progressCanvas);
            //progressCanvas.waitUntilDisplayed();
            portion = 4;
        }
        //this.cleanupGame();
        PrimaryPlayerQueueFactory.getInstance().clear();
        SecondaryPlayerQueueFactory.getInstance().clear();
        if (!this.isRunning()) {
            return;
        }
        //Some games update intermission here
        progressCanvas.addNormalPortion(this.portion, 'Building Game Level');
        final AllBinaryGameLayerManager layerManager = this.getLayerManager();
        new GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>LevelBuilder(layerManager).build();
        progressCanvas.addNormalPortion(this.portion, 'Set </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>');
        //DestroyedEventHandler.getInstance().addListener((EventListenerInterface) playerLayer);
        if (!this.isRunning()) {
            return;
        }
        //this.gameLayerManager.append(new PlayerGameInputGameLayer(0));
        progressCanvas.addNormalPortion(this.portion, 'Ending Custom Build');
        if (this.@gameLayerManager.getGameInfo().getGameType() != GameTypeFactory.getInstance().@BOT) {
        }
        super.buildGame(this.portion);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        // democanvas
        this.setGameState(this.@gameStateFactory.PLAYING_GAME_STATE);
    }

    @Override
    public void setGameState(GameState gameState) throws Exception {
        super.setGameState(gameState);
        IntermissionFactory intermissionFactory = IntermissionFactory.getInstance();
        if (this.getGameState() == this.@gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        } else if (this.getGameState() == intermissionFactory.@WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.@SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.@SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            // Game plays in non intermission and after death
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }

    //    };
    private final InitUpdatePaintable gamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable();

    private final AllBinaryOrientationSensor gyroOrientationSensor = GyroSensorFactory.getInstance();

    private final AllBinaryOrientationSensor accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();

    //private final String DRAW = "draw";
    @Override
    public void draw(Graphics graphics) {
        //}
        this.clear(graphics);
        this.@basicSetColorUtil.setBasicColorP(graphics, this.@gameLayerManager.getForegroundBasicColor());
        //graphics.drawString(soundQueue, 0, halfHeight + 15, 0);
        this.tileLayerPaintable.paint(graphics);
        this.@gameLayerManager.paint(graphics, 0, 0);
        this.@nonBotPaintable.paint(graphics);
        this.@gameSpecificPaintable.paint(graphics);
        //this.paintable.paint(graphics);
        this.@touchPaintable.paint(graphics);
        this.@screenCapture.saveFrame();
        this.getTouchPaintableP().paint(graphics);
    }

    private TimeDelayHelper playerTimeDelayHelper = new TimeDelayHelper(2000);

    //890);
    private final PlayerQueue primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance();

    private final PlayerQueue secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();

    private final Features features = Features.getInstance();

    private final GameFeature soundGameFeature = GameFeatureFactory.getInstance().@SOUND;

    @Override
    protected void processGame() throws Exception {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        super.processGame();
        //soundQueue = this.primaryPlayerQueue.toString();
        this.gamePerformanceInitUpdatePaintable.update();
    }

    @Override
    protected void processPlayingGame() throws Exception {
        this.gdNodeStatsFactory.reset();
        this.musicManager.process();
        this.gdGameInputProcessor.process(this.@gameLayerManager, this.specialAnimation);
        super.processPlayingGame();
        this.specialAnimation.process();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
    }

    @Override
    public void nextSong(final Sound nextSongSound, final int leftVolume, final int rightVolume) {
        this.musicManager.nextSong(nextSongSound, leftVolume, rightVolume);
    }

    @Override
    public void endGameThread() throws Exception {
        super.endGameThread();
        this.musicManager.stop();
    }

    @Override
    public void addCommands() {
        final GDGameCommandFactory gdGameCommandFactory = GDGameCommandFactory.getInstance();
        final GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        final MyCommandsFactory myCommandsFactory = MyCommandsFactory.getInstance();
        if (DebugFactory.getInstance() != NoDebug.getInstance()) {
            this.addCommand(gameCommandsFactory.@START_TRACE);
        }
        this.addCommand(gameCommandsFactory.@RESTART_COMMAND);
        this.addCommand(myCommandsFactory.@PAUSE_COMMAND);
        this.addCommand(gameCommandsFactory.@QUIT_COMMAND);
    }

    @Override
    public void handleRawKey(final int keyCode, final int deviceId, final boolean repeated) throws Exception {
    }

    @Override
    public void addKeyInputListener(final PlayerGameInput playerGameInput) {
        super.addKeyInputListener(playerGameInput);
        this.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
        this.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
    }

    //Do not remove on build for this layout
    @Override
    protected void removeAllGameKeyInputListenersOnBuild() {
    }

    @Override
    public void removeKeyInputListener(final PlayerGameInput playerGameInput) {
        super.removeKeyInputListener(playerGameInput);
        this.downKeyEventHandler.removeListener(playerGameInput);
        this.upKeyEventHandler.removeListener(playerGameInput);
    }

    @Override
    public void setRunning(final boolean running) {
        super.setRunning(running);
        try {
            final Features features = Features.getInstance();
            //If game thread is not actually running
            if ((features.isDefault(OpenGLFeatureFactory.getInstance().@OPENGL) || J2MEUtil.isHTML()) &amp;&amp; !running) {
                final CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.clearRunnable();
                this.end();
            }
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, SET_RUNNING, e);
        }
    }

    //Special end2 case for GDevelop
    @Override
    public void end2() {
    }

    //Special end case for GDevelop
    @Override
    public void end() {
        try {
            super.end();
            this.musicManager.stop();
            this.cleanupManager();
            this.specialAnimation.reset();
            //GD0SpecialAnimation.getInstance().clear();
            GDGameGlobals.getInstance().reset();
            this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.END);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.END, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary * * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. * * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. * * Created By: Travis Berthelot * */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.CommandListener;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.J2MEUtil;
import org.allbinary.game.init.GDGameStaticInitializerFactory;
import org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>LevelBuilder;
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
import org.allbinary.game.displayable.canvas.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MenuBehavior;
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
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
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

@groovy.transform.CompileStatic
public class GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Canvas extends CombatGameCanvas {
    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final ImageCache imageCache = ImageCacheFactory.getInstance();

    private final String GD_LAYOUT_COLOR = 'GDLayout2Color';

    private final int WAIT = GameSpeed.getInstance().getDelay();

    private final int portion = 4;

    private final GDResources gdResources = GDResources.getInstance();

    private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

    private final StringMaker stringBuilder = new StringMaker();

    private SpecialAnimation specialAnimation = SpecialAnimation.getInstance();

    private PaintableInterface tileLayerPaintable = NullPaintable.getInstance();

    private final GDGameInputProcessor gdGameInputProcessor = new GDGameInputProcessor();

    private final DownKeyEventHandler downKeyEventHandler = DownKeyEventHandler.getInstance();

    private final UpKeyEventHandler upKeyEventHandler = UpKeyEventHandler.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final MusicManager musicManager;

    private final AbeClientInformationInterface abeClientInformation;

    public GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Canvas(final AbeClientInformationInterface abeClientInformation, final CommandListener commandListener, final AllBinaryGameLayerManager allBinaryGameLayerManager) throws Exception {
        super(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), new GDGameStaticInitializerFactory(), false);
        this.imageCache.initProgress();
        final String[] resourceStringArray = this.gdResources.@resourceStringArray;
        this.gdResources.@currentLayoutRequiredTotal = resourceStringArray.length;
        this.@abeClientInformation = abeClientInformation;
        this.@musicManager = MusicManagerFactory.createMusicManager(GD1GameMusicFactory.getInstance().@soundList);
        this.cleanupGame();
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance());
        //Using Layout Color before any - //Scene</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> Action
        final BasicColor backgroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, 209, 209, 209));
        //GD_LAYOUT_COLOR
        final BasicColor foregroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, 255 - backgroundBasicColor.@red, 255 - backgroundBasicColor.@green, 255 - backgroundBasicColor.@blue));
        //GD_LAYOUT_COLOR
        this.@gameLayerManager.set</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>BasicColor(backgroundBasicColor);
        this.@gameLayerManager.setForegroundBasicColor(foregroundBasicColor);
    }

    @Override
    public </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MenuBehavior getInGameMenuBehavior() {
        return </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MenuBehavior.getInstance();
    }

    private final InitGameProcessor initGameProcessor = new InitGameProcessor(this);

    @Override
    protected void setProcessGameProcessorInit() {
        if (ProgressCanvasFactory.getInstance().isInGame()) {
            this.setProcessGameProcessor(new GameProcessor(this));
            if (this.getMainStateProcessor() === this.initGameProcessor) {
                if (this.getGameState() == this.@gameStateFactory.PLAYING_GAME_STATE) {
                    this.setMainStateProcessor(this.getProcessGameProcessor());
                }
            }
        } else {
            this.setProcessGameProcessor(this.initGameProcessor);
        }
    }

    public void setPlayingGameState() {
        this.setWait(this.WAIT);
        //super.setPlayingGameState();
        this.setGameSpecificPaintableP(new Paintable() {
                @groovy.transform.PackageScope final SpecialAnimation specialAnimation = GD1SpecialAnimation.getInstance();

                @Override
                public void paint(Graphics graphics) {
                    this.specialAnimation.paintXY(graphics, 0, 0);
                }

                @Override
                public void paintThreed(Graphics graphics) {
                    this.specialAnimation.paintThreedXYZ(graphics, 0, 0, 0);
                }

            });
    }

    @Override
    public void open() {
        super.open();
        this.specialAnimation.open();
    }

    @Override
    public void close() {
        super.close();
        this.specialAnimation.close();
    }

    @Override
    protected void initSpecialPaint() {
        super.initSpecialPaint();
        GameNotificationEventHandler.getInstance().@enabled = false;
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance());
    }

    @Override
    public void mediaInit() throws Exception {
        this.@logUtil.putF(this.@commonStrings.START, this, 'mediaInit');
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance());
    }

    //Don't Auto Hide instead update the list
    @Override
    protected void updateTouch() throws Exception {
        GameInfo gameInfo = this.@gameLayerManager.getGameInfo();
    }

    @Override
    protected synchronized void initConfigurable(final AbeClientInformationInterface abeClientInformation) throws Exception {
        try {
            final ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation);
                //GroupLayerManagerListener.getInstance().init(SIZE);
                AllBinaryVibration.init();
                super.initConfigurablePortion(this.portion);
                ChangedGameFeatureListener.getInstance().setChanged(false);
                if (!this.isRunning()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion(4, 'Skipping Configurable');
            }
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, 'initConfigurable', e);
        }
    }

    @Override
    protected void threadInit() throws Exception {
        try {
            //this.logUtil.putF(this.commonStrings.START, this, "threadInit");
            final int portion = 60;
            super.initApp(this.abeClientInformation);
            if (!this.isRunning()) {
                return;
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return;
                }
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.addNormalPortion(this.portion, 'Main Processors');
                this.setWait(this.WAIT);
                this.loadState();
                BasicArrayList list = new BasicArrayListD();
                Features features = Features.getInstance();
                GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
                if (features.isFeature(gameFeatureFactory.@ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.@GAME_INPUT_LAYER_PROCESSOR)) {
                    //list.add(new GDGameInputProcessor());
                    list.add(new OptimizedGameInputLayerProcessorForCollidableLayer());
                }
                //}
                if (features.isFeature(gameFeatureFactory.@TICKABLE_LAYER_PROCESSOR)) {
                    list.add(new OptimizedTickableLayerProcessor());
                }
                this.@gameLayerManager.setLayerProcessorList(list);
                progressCanvas.addNormalPortion(this.portion, 'Initializing Game');
            }
            this.addPlayerGameInput(this.gdGameInputProcessor.getPlayerGameInput());
            this.buildGame(false);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, '_init', e);
        }
    }

    public void buildGame(boolean isProgress) throws Exception {
        //this.logUtil.putF(this.commonStrings.START, this, "buildGame");
        this.@specialAnimation = GD1SpecialAnimation.getInstance(this, this.@gameLayerManager);
        this.setPlayingGameState();
        this.loadResources(this.@gameLayerManager.getGameInfo().getCurrentLevel());
        final ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        int portion = 30;
        if (isProgress &amp;&amp; this.isMainCanvas()) {
            progressCanvas.start();
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().@SET_DISPLAYABLE, progressCanvas);
            //progressCanvas.waitUntilDisplayed();
            portion = 4;
        }
        //this.cleanupGame();
        PrimaryPlayerQueueFactory.getInstance().clear();
        SecondaryPlayerQueueFactory.getInstance().clear();
        if (!this.isRunning()) {
            return;
        }
        //Some games update intermission here
        progressCanvas.addNormalPortion(this.portion, 'Building Game Level');
        final AllBinaryGameLayerManager layerManager = this.getLayerManager();
        new GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>LevelBuilder(layerManager).build();
        progressCanvas.addNormalPortion(this.portion, 'Set </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>');
        //DestroyedEventHandler.getInstance().addListener((EventListenerInterface) playerLayer);
        if (!this.isRunning()) {
            return;
        }
        //this.gameLayerManager.append(new PlayerGameInputGameLayer(0));
        progressCanvas.addNormalPortion(this.portion, 'Ending Custom Build');
        if (this.@gameLayerManager.getGameInfo().getGameType() != GameTypeFactory.getInstance().@BOT) {
        }
        super.buildGame(this.portion);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        // democanvas
        this.setGameState(this.@gameStateFactory.PLAYING_GAME_STATE);
    }

    @Override
    public void setGameState(GameState gameState) throws Exception {
        super.setGameState(gameState);
        IntermissionFactory intermissionFactory = IntermissionFactory.getInstance();
        if (this.getGameState() == this.@gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        } else if (this.getGameState() == intermissionFactory.@WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.@SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.@SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            // Game plays in non intermission and after death
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }

    //    };
    private final InitUpdatePaintable gamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable();

    private final AllBinaryOrientationSensor gyroOrientationSensor = GyroSensorFactory.getInstance();

    private final AllBinaryOrientationSensor accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();

    //private final String DRAW = "draw";
    @Override
    public void draw(Graphics graphics) {
        //}
        this.clear(graphics);
        this.@basicSetColorUtil.setBasicColorP(graphics, this.@gameLayerManager.getForegroundBasicColor());
        //graphics.drawString(soundQueue, 0, halfHeight + 15, 0);
        this.tileLayerPaintable.paint(graphics);
        this.@gameLayerManager.paint(graphics, 0, 0);
        this.@nonBotPaintable.paint(graphics);
        this.@gameSpecificPaintable.paint(graphics);
        //this.paintable.paint(graphics);
        this.@touchPaintable.paint(graphics);
        this.@screenCapture.saveFrame();
        this.getTouchPaintableP().paint(graphics);
    }

    private TimeDelayHelper playerTimeDelayHelper = new TimeDelayHelper(2000);

    //890);
    private final PlayerQueue primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance();

    private final PlayerQueue secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();

    private final Features features = Features.getInstance();

    private final GameFeature soundGameFeature = GameFeatureFactory.getInstance().@SOUND;

    @Override
    protected void processGame() throws Exception {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        super.processGame();
        //soundQueue = this.primaryPlayerQueue.toString();
        this.gamePerformanceInitUpdatePaintable.update();
    }

    @Override
    protected void processPlayingGame() throws Exception {
        this.gdNodeStatsFactory.reset();
        this.musicManager.process();
        this.gdGameInputProcessor.process(this.@gameLayerManager, this.specialAnimation);
        super.processPlayingGame();
        this.specialAnimation.process();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
    }

    @Override
    public void nextSong(final Sound nextSongSound, final int leftVolume, final int rightVolume) {
        this.musicManager.nextSong(nextSongSound, leftVolume, rightVolume);
    }

    @Override
    public void endGameThread() throws Exception {
        super.endGameThread();
        this.musicManager.stop();
    }

    @Override
    public void addCommands() {
        final GDGameCommandFactory gdGameCommandFactory = GDGameCommandFactory.getInstance();
        final GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        final MyCommandsFactory myCommandsFactory = MyCommandsFactory.getInstance();
        if (DebugFactory.getInstance() != NoDebug.getInstance()) {
            this.addCommand(gameCommandsFactory.@START_TRACE);
        }
        this.addCommand(gameCommandsFactory.@RESTART_COMMAND);
        this.addCommand(myCommandsFactory.@PAUSE_COMMAND);
        this.addCommand(gameCommandsFactory.@QUIT_COMMAND);
    }

    @Override
    public void handleRawKey(final int keyCode, final int deviceId, final boolean repeated) throws Exception {
    }

    @Override
    public void addKeyInputListener(final PlayerGameInput playerGameInput) {
        super.addKeyInputListener(playerGameInput);
        this.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
        this.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
    }

    @Override
    public void removeKeyInputListener(final PlayerGameInput playerGameInput) {
        super.removeKeyInputListener(playerGameInput);
        this.downKeyEventHandler.removeListener(playerGameInput);
        this.upKeyEventHandler.removeListener(playerGameInput);
    }

    @Override
    public void setRunning(final boolean running) {
        super.setRunning(running);
        try {
            final Features features = Features.getInstance();
            //If game thread is not actually running
            if ((features.isDefault(OpenGLFeatureFactory.getInstance().@OPENGL) || J2MEUtil.isHTML()) &amp;&amp; !running) {
                final CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.clearRunnable();
                this.end();
            }
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, SET_RUNNING, e);
        }
    }

    //Special end2 case for GDevelop
    @Override
    public void end2() {
    }

    //Special end case for GDevelop
    @Override
    public void end() {
        try {
            super.end();
            this.musicManager.stop();
            this.cleanupManager();
            this.specialAnimation.reset();
            //GD1SpecialAnimation.getInstance().clear();
            GDGameGlobals.getInstance().reset();
            this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.END);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.END, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
