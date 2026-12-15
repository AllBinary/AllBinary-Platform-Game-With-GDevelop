<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:output method="text" />

    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite']">
                <xsl:message terminate="yes">Direct C# canvas generation requires tile-map and tiled-sprite rendering support for this layout.</xsl:message>
            </xsl:if>
            <xsl:variable name="layoutIndex" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="layoutName">
                <xsl:call-template name="camelcase">
                    <xsl:with-param name="text" select="translate(name, '_', ' ')" />
                </xsl:call-template>
            </xsl:variable>
            <xsl:variable name="classPrefix" select="concat('GDGame', translate($layoutName, ' ', ''))" />
            <xsl:variable name="lowerName">
                <xsl:call-template name="lower-case">
                    <xsl:with-param name="text" select="name" />
                </xsl:call-template>
            </xsl:variable>
            <xsl:variable name="menuScene" select="$layoutIndex = 0 or not(following-sibling::layouts) or contains($lowerName, 'game_options') or contains($lowerName, 'score') or contains($lowerName, 'over')" />
            <xsl:variable name="sceneBackground" select="events/events/events/actions[type/value = 'SceneBackground'][1]" />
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

using System;
using System.Linq;
using System.Runtime.CompilerServices;
using CommandListener = javax.microedition.lcdui.CommandListener;
using Graphics = javax.microedition.lcdui.Graphics;
using J2MEUtil = org.allbinary.J2MEUtil;
using GDGameStaticInitializerFactory = org.allbinary.game.init.GDGameStaticInitializerFactory;
using </xsl:text><xsl:value-of select="$classPrefix" /><xsl:text>LevelBuilder = org.allbinary.game.level.</xsl:text><xsl:value-of select="$classPrefix" /><xsl:text>LevelBuilder;
using AccelerometerSensorFactory = org.allbinary.input.accelerometer.AccelerometerSensorFactory;
using AllBinaryOrientationSensor = org.allbinary.input.gyro.AllBinaryOrientationSensor;
using GyroSensorFactory = org.allbinary.input.gyro.GyroSensorFactory;
using GDGameSoundsFactory = org.allbinary.media.audio.GDGameSoundsFactory;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
using SpecialAnimation = org.allbinary.animation.special.SpecialAnimation;
using GameInfo = org.allbinary.game.GameInfo;
using GameTypeFactory = org.allbinary.game.GameTypeFactory;
using IntermissionFactory = org.allbinary.game.IntermissionFactory;
using FullScreenUtil = org.allbinary.canvas.FullScreenUtil;
using DebugFactory = org.allbinary.debug.DebugFactory;
using NoDebug = org.allbinary.debug.NoDebug;
using GDGameCommandFactory = org.allbinary.game.GDGameCommandFactory;
using GameSpeed = org.allbinary.game.configuration.GameSpeed;
using ChangedGameFeatureListener = org.allbinary.game.configuration.@event.ChangedGameFeatureListener;
using Features = org.allbinary.game.configuration.feature.Features;
using GameFeature = org.allbinary.game.configuration.feature.GameFeature;
using GameFeatureFactory = org.allbinary.game.configuration.feature.GameFeatureFactory;
using CombatGameCanvas = org.allbinary.game.combat.canvas.CombatGameCanvas;
using GameCommandsFactory = org.allbinary.game.commands.GameCommandsFactory;
using BaseMenuBehavior = org.allbinary.game.displayable.canvas.BaseMenuBehavior;
using GamePerformanceInitUpdatePaintable = org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable;
using PlayerGameInput = org.allbinary.game.input.PlayerGameInput;
using DownKeyEventHandler = org.allbinary.game.input.@event.DownKeyEventHandler;
using UpKeyEventHandler = org.allbinary.game.input.@event.UpKeyEventHandler;
using OptimizedGameInputLayerProcessorForCollidableLayer = org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer;
using AllBinaryGameLayerManager = org.allbinary.game.layer.AllBinaryGameLayerManager;
using GroupLayerManagerListener = org.allbinary.game.layer.identification.GroupLayerManagerListener;
using BaseGDNodeStats = org.allbinary.game.layout.BaseGDNodeStats;
using GDNodeStatsFactory = org.allbinary.game.layout.GDNodeStatsFactory;
using GDResources = org.allbinary.game.gd.resource.GDResources;
using NoHighScoresFactory = org.allbinary.game.score.NoHighScoresFactory;
using GameState = org.allbinary.game.state.GameState;
using OptimizedTickableLayerProcessor = org.allbinary.game.tick.OptimizedTickableLayerProcessor;
using ProgressCanvas = org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
using ProgressCanvasFactory = org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using SmallBasicColorCacheFactory = org.allbinary.graphics.color.SmallBasicColorCacheFactory;
using BasicColorUtil = org.allbinary.graphics.color.BasicColorUtil;
using MyCommandsFactory = org.allbinary.graphics.displayable.command.MyCommandsFactory;
using MusicManagerFactory = org.allbinary.media.audio.music.MusicManagerFactory;
using GameNotificationEventHandler = org.allbinary.game.layer.hud.@event.GameNotificationEventHandler;
using CurrentDisplayableFactory = org.allbinary.graphics.opengles.CurrentDisplayableFactory;
using OpenGLFeatureFactory = org.allbinary.graphics.opengles.OpenGLFeatureFactory;
using NullPaintable = org.allbinary.graphics.paint.NullPaintable;
using InitUpdatePaintable = org.allbinary.graphics.paint.InitUpdatePaintable;
using NullInitUpdatePaintable = org.allbinary.graphics.paint.NullInitUpdatePaintable;
using Paintable = org.allbinary.graphics.paint.Paintable;
using PaintableInterface = org.allbinary.graphics.paint.PaintableInterface;
using ImageCache = org.allbinary.image.ImageCache;
using ImageCacheFactory = org.allbinary.image.ImageCacheFactory;
using LayerManagerEventHandler = org.allbinary.layer.@event.LayerManagerEventHandler;
using SmallIntegerSingletonFactory = org.allbinary.logic.math.SmallIntegerSingletonFactory;
using AllBinaryVibration = org.allbinary.media.AllBinaryVibration;
using AllBinaryMediaManager = org.allbinary.media.audio.AllBinaryMediaManager;
using GameProcessor = org.allbinary.game.displayable.canvas.GameProcessor;
using InitGameProcessor = org.allbinary.game.displayable.canvas.InitGameProcessor;
using GD</xsl:text><xsl:value-of select="$layoutIndex" /><xsl:text>GameMusicFactory = org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="$layoutIndex" /><xsl:text>GameMusicFactory;
using PlayerQueue = org.allbinary.media.audio.PlayerQueue;
using PrimaryPlayerQueueFactory = org.allbinary.media.audio.PrimaryPlayerQueueFactory;
using SecondaryPlayerQueueFactory = org.allbinary.media.audio.SecondaryPlayerQueueFactory;
using Sound = org.allbinary.media.audio.Sound;
using MusicManager = org.allbinary.media.audio.music.MusicManager;
using TimeDelayHelper = org.allbinary.time.TimeDelayHelper;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using AbeClientInformationInterface = org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

</xsl:text>
            <xsl:if test="not($menuScene)">
<xsl:text>using Font = javax.microedition.lcdui.Font;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using StartIntermissionPaintable = org.allbinary.game.displayable.canvas.StartIntermissionPaintable;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
</xsl:text>
            </xsl:if>
<xsl:text>namespace org.allbinary.game.canvas;

public class </xsl:text><xsl:value-of select="$classPrefix" /><xsl:text>Canvas : CombatGameCanvas
{
    private readonly BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
    private readonly SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    private readonly ImageCache imageCache = ImageCacheFactory.getInstance();
    private readonly string GD_LAYOUT_COLOR = "GDLayout</xsl:text><xsl:value-of select="$layoutIndex + 1" /><xsl:text>Color";
    private readonly int WAIT = GameSpeed.getInstance().getDelay();
    private readonly int portion = 4;
    private readonly GDResources gdResources = GDResources.getInstance();
    private readonly BaseGDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    private readonly StringMaker stringBuilder = new StringMaker();
    private SpecialAnimation specialAnimation = SpecialAnimation.getInstance();
    private PaintableInterface tileLayerPaintable = NullPaintable.getInstance();
    private readonly GDGameInputProcessor gdGameInputProcessor = new GDGameInputProcessor();
    private readonly DownKeyEventHandler downKeyEventHandler = DownKeyEventHandler.getInstance();
    private readonly UpKeyEventHandler upKeyEventHandler = UpKeyEventHandler.getInstance();
    private readonly SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private readonly MusicManager musicManager;
    private readonly AbeClientInformationInterface abeClientInformation;
    public </xsl:text><xsl:value-of select="$classPrefix" /><xsl:text>Canvas(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager) : base(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), new GDGameStaticInitializerFactory(), false)
    {
        this.initGameProcessor = new InitGameProcessor(this);
</xsl:text>
            <xsl:choose>
              <xsl:when test="$layoutIndex = 1"><xsl:text>        this.imageCache.initProgress();
        string[] resourceStringArray = this.gdResources.resourceStringArray;
        this.gdResources.currentLayoutRequiredTotal = resourceStringArray.Length;
</xsl:text></xsl:when>
              <xsl:otherwise><xsl:text>        this.gdResources.currentLayoutRequiredTotal = 0;
</xsl:text></xsl:otherwise>
            </xsl:choose>
<xsl:text>        this.abeClientInformation = abeClientInformation;
        this.musicManager = MusicManagerFactory.createMusicManager(GD</xsl:text><xsl:value-of select="$layoutIndex" /><xsl:text>GameMusicFactory.getInstance().soundList);
        this.cleanupGame();
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance());
        BasicColor backgroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, </xsl:text>
            <xsl:choose>
                <xsl:when test="$sceneBackground">
                    <xsl:for-each select="$sceneBackground[1]/parameters">
                        <xsl:value-of select="translate(translate(text(), '\&quot;', ''), ';', ',')" />
                    </xsl:for-each>
                </xsl:when>
                <xsl:otherwise><xsl:value-of select="concat(r, ', ', v, ', ', b)" /></xsl:otherwise>
            </xsl:choose>
<xsl:text>));
        BasicColor foregroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, 255 - backgroundBasicColor.red, 255 - backgroundBasicColor.green, 255 - backgroundBasicColor.blue));
        this.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor);
        this.gameLayerManager.setForegroundBasicColor(foregroundBasicColor);
    }

</xsl:text>
            <xsl:if test="$menuScene">
<xsl:text>    public override BaseMenuBehavior getInGameMenuBehavior()
    {
        return BaseMenuBehavior.getInstance();
    }

</xsl:text>
            </xsl:if>
<xsl:text>    private readonly InitGameProcessor initGameProcessor;
    public override void setProcessGameProcessorInit()
    {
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

    public virtual void setPlayingGameState()
    {
        this.setWait(this.WAIT);
        this.setGameSpecificPaintableP(new ScenePaintable());
    }

    private sealed class ScenePaintable : Paintable
    {
        public override void paint(Graphics graphics)
        {
            GD</xsl:text><xsl:value-of select="$layoutIndex" /><xsl:text>SpecialAnimation.getInstance().paintXY(graphics, 0, 0);
        }

        public override void paintThreed(Graphics graphics)
        {
            GD</xsl:text><xsl:value-of select="$layoutIndex" /><xsl:text>SpecialAnimation.getInstance().paintThreedXYZ(graphics, 0, 0, 0);
        }
    }



    public override void open()
    {
        base.open();
        this.specialAnimation.open();
    }

    public override void close()
    {
        base.close();
        this.specialAnimation.close();
    }

    public override void initSpecialPaint()
    {
        base.initSpecialPaint();
</xsl:text>
            <xsl:choose>
              <xsl:when test="$menuScene"><xsl:text>        GameNotificationEventHandler.getInstance().enabled = false;
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance());
</xsl:text></xsl:when>
              <xsl:otherwise><xsl:text>        GameNotificationEventHandler.getInstance().enabled = true;
        var intermission = new StartIntermissionPaintable(this, new string[] { StringUtil.getInstance().EMPTY_STRING }, BasicColorFactory.getInstance().RED, Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 24));
        intermission.lineYOffsetArray = new int[] { 0 };
        this.setStartIntermissionPaintable(intermission);
</xsl:text></xsl:otherwise>
            </xsl:choose>
<xsl:text>    }

    public override void mediaInit()
    {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance());
    }

    public override void updateTouch()
    {
        GameInfo gameInfo = this.gameLayerManager.getGameInfo();
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public override void initConfigurable(AbeClientInformationInterface abeClientInformation)
    {
        try {
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                base.initConfigurable(abeClientInformation);
                AllBinaryVibration.init();
                base.initConfigurablePortion(this.portion);
                ChangedGameFeatureListener.getInstance().setChanged(false);
                if (!this.isRunning()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable");
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
        }
    }

    public override void threadInit()
    {
        try {
            int portion = 60;
            base.initApp(this.abeClientInformation);
            if (!this.isRunning()) {
                return;
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return;
                }
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.addNormalPortion(this.portion, "Main Processors");
                this.setWait(this.WAIT);
                this.loadState();
                BasicArrayList list = new BasicArrayListD();
                Features features = Features.getInstance();
                GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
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
            this.buildGame(false);
</xsl:text>
            <xsl:if test="$layoutIndex = 0">
<xsl:text>            FullScreenUtil.getInstance().initOnRun(this, this.getCustomCommandListener());
</xsl:text>
            </xsl:if>
<xsl:text>        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
        }
    }

    public virtual void buildGame(bool isProgress)
    {
        this.specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex" /><xsl:text>SpecialAnimation.getInstance(this, this.gameLayerManager);
        this.setPlayingGameState();
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel());
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        int portion = 30;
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
        AllBinaryGameLayerManager layerManager = this.getLayerManager();
        new </xsl:text><xsl:value-of select="$classPrefix" /><xsl:text>LevelBuilder(layerManager).build();
        progressCanvas.addNormalPortion(this.portion, "Set Background");
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion, "Ending Custom Build");
        if (this.gameLayerManager.getGameInfo().getGameType() != GameTypeFactory.getInstance().BOT) {
        }
        base.buildGame(this.portion);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE);
    }

    public override void setGameState(GameState gameState)
    {
        base.setGameState(gameState);
        IntermissionFactory intermissionFactory = IntermissionFactory.getInstance();
        if (this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        } else if (this.getGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }

    private readonly InitUpdatePaintable gamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable();
    private readonly AllBinaryOrientationSensor gyroOrientationSensor = GyroSensorFactory.getInstance();
    private readonly AllBinaryOrientationSensor accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();
    public override void draw(Graphics graphics)
    {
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

    private TimeDelayHelper playerTimeDelayHelper = new TimeDelayHelper(2000);
    private readonly PlayerQueue primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance();
    private readonly PlayerQueue secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();
    private readonly Features features = Features.getInstance();
    private readonly GameFeature soundGameFeature = GameFeatureFactory.getInstance().SOUND;
    public override void processGame()
    {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        base.processGame();
        this.gamePerformanceInitUpdatePaintable.update();
    }

    public override void processPlayingGame()
    {
        this.gdNodeStatsFactory.reset();
        this.musicManager.process();
        this.gdGameInputProcessor.process(this.gameLayerManager, this.specialAnimation);
        base.processPlayingGame();
        this.specialAnimation.process();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
    }

    public override void nextSong(Sound nextSongSound, int leftVolume, int rightVolume)
    {
        this.musicManager.nextSong(nextSongSound, leftVolume, rightVolume);
    }

    public override void endGameThread()
    {
        base.endGameThread();
        this.musicManager.stop();
    }

    public override void addCommands()
    {
        GDGameCommandFactory gdGameCommandFactory = GDGameCommandFactory.getInstance();
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        MyCommandsFactory myCommandsFactory = MyCommandsFactory.getInstance();
        if (DebugFactory.getInstance() != NoDebug.getInstance()) {
            this.addCommand(gameCommandsFactory.START_TRACE);
        }
        this.addCommand(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand(gameCommandsFactory.QUIT_COMMAND);
</xsl:text>
            <xsl:for-each select="../layouts[contains(name, 'in_game_options')]">
                <xsl:text>        this.addCommand(gdGameCommandFactory.</xsl:text>
                <xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(name, ' ', '_')" /></xsl:call-template>
                <xsl:text>_GD_LAYOUT);
</xsl:text>
            </xsl:for-each>
<xsl:text>    }

    public override void handleRawKey(int keyCode, int deviceId, bool repeated)
    {
    }

    public override void addKeyInputListener(PlayerGameInput playerGameInput)
    {
        base.addKeyInputListener(playerGameInput);
        this.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
        this.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
    }

</xsl:text>
            <xsl:if test="$layoutIndex != 1">
<xsl:text>    public override void removeAllGameKeyInputListenersOnBuild()
    {
    }

</xsl:text>
            </xsl:if>
<xsl:text>    public override void removeKeyInputListener(PlayerGameInput playerGameInput)
    {
        base.removeKeyInputListener(playerGameInput);
        this.downKeyEventHandler.removeListener(playerGameInput);
        this.upKeyEventHandler.removeListener(playerGameInput);
    }

    public override void setRunning(bool running)
    {
        base.setRunning(running);
        try {
            Features features = Features.getInstance();
            if ((features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) || J2MEUtil.isHTML()) &amp;&amp; !running) {
                CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.clearRunnable();
                this.end();
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, SET_RUNNING, e);
        }
    }

    public override void end2()
    {
    }

    public override void end()
    {
        try {
            base.end();
            this.musicManager.stop();
            this.cleanupManager();
            this.specialAnimation.reset();
            GDGameGlobals.getInstance().reset();
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END);
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e);
        }
    }

}

</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
