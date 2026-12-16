<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">Dart desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/CommandListener.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/J2MEUtil.dart';
import 'package:allbinary/org/allbinary/game/init/GDGameStaticInitializerFactory.dart';
import 'package:allbinary/org/allbinary/game/level/GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.dart';
import 'package:allbinary/org/allbinary/input/accelerometer/AccelerometerSensorFactory.dart';
import 'package:allbinary/org/allbinary/input/gyro/AllBinaryOrientationSensor.dart';
import 'package:allbinary/org/allbinary/input/gyro/GyroSensorFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/GDGameSoundsFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.dart';
import 'package:allbinary/org/allbinary/animation/special/SpecialAnimation.dart';
import 'package:allbinary/org/allbinary/game/GameInfo.dart';
import 'package:allbinary/org/allbinary/game/GameTypeFactory.dart';
import 'package:allbinary/org/allbinary/game/IntermissionFactory.dart';
</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>import 'package:allbinary/org/allbinary/canvas/FullScreenUtil.dart';
</xsl:text></xsl:if>
<xsl:text>import 'package:allbinary/org/allbinary/debug/DebugFactory.dart';
import 'package:allbinary/org/allbinary/debug/NoDebug.dart';
import 'package:allbinary/org/allbinary/game/GDGameCommandFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/GameSpeed.dart';
import 'package:allbinary/org/allbinary/game/configuration/event/ChangedGameFeatureListener.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GameFeature.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GameFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/combat/canvas/CombatGameCanvas.dart';
import 'package:allbinary/org/allbinary/game/commands/GameCommandsFactory.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/BaseMenuBehavior.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.dart';
import 'package:allbinary/org/allbinary/game/input/PlayerGameInput.dart';
import 'package:allbinary/org/allbinary/game/input/event/DownKeyEventHandler.dart';
import 'package:allbinary/org/allbinary/game/input/event/UpKeyEventHandler.dart';
import 'package:allbinary/org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/identification/GroupLayerManagerListener.dart';
import 'package:allbinary/org/allbinary/game/layout/BaseGDNodeStats.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNodeStatsFactory.dart';
import 'package:allbinary/org/allbinary/game/gd/resource/GDResources.dart';
import 'package:allbinary/org/allbinary/game/score/NoHighScoresFactory.dart';
import 'package:allbinary/org/allbinary/game/state/GameState.dart';
import 'package:allbinary/org/allbinary/game/tick/OptimizedTickableLayerProcessor.dart';
import 'package:allbinary/org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.dart';
import 'package:allbinary/org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/SmallBasicColorCacheFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorUtil.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/command/MyCommandsFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/music/MusicManagerFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/hud/event/GameNotificationEventHandler.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/CurrentDisplayableFactory.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/graphics/paint/NullPaintable.dart';
import 'package:allbinary/org/allbinary/graphics/paint/InitUpdatePaintable.dart';
import 'package:allbinary/org/allbinary/graphics/paint/NullInitUpdatePaintable.dart';
import 'package:allbinary/org/allbinary/graphics/paint/Paintable.dart';
import 'package:allbinary/org/allbinary/graphics/paint/PaintableInterface.dart';
import 'package:allbinary/org/allbinary/image/ImageCache.dart';
import 'package:allbinary/org/allbinary/image/ImageCacheFactory.dart';
import 'package:allbinary/org/allbinary/layer/event/LayerManagerEventHandler.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/media/AllBinaryVibration.dart';
import 'package:allbinary/org/allbinary/media/audio/AllBinaryMediaManager.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/GameProcessor.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/InitGameProcessor.dart';
import 'package:allbinary/org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/PlayerQueue.dart';
import 'package:allbinary/org/allbinary/media/audio/PrimaryPlayerQueueFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/SecondaryPlayerQueueFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/Sound.dart';
import 'package:allbinary/org/allbinary/media/audio/music/MusicManager.dart';
import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameGlobals.dart';
import 'package:allbinary/org/allbinary/canvas/RunnableCanvas.dart';

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas extends CombatGameCanvas {
    late BasicColorUtil basicColorUtil;
    late SmallBasicColorCacheFactory smallBasicColorCacheFactory;
    late ImageCache imageCache;
    late String GD_LAYOUT_COLOR;
    int WAIT = 0;
    int portion = 0;
    late GDResources gdResources;
    late BaseGDNodeStats gdNodeStatsFactory;
    late StringMaker stringBuilder;
    late SpecialAnimation specialAnimation;
    late PaintableInterface tileLayerPaintable;
    late GDGameInputProcessor gdGameInputProcessor;
    late DownKeyEventHandler downKeyEventHandler;
    late UpKeyEventHandler upKeyEventHandler;
    late SmallIntegerSingletonFactory smallIntegerSingletonFactory;
    late MusicManager musicManager;
    late AbeClientInformationInterface abeClientInformation;
    dynamic initGameProcessor;
    late InitUpdatePaintable gamePerformanceInitUpdatePaintable;
    late AllBinaryOrientationSensor gyroOrientationSensor;
    late AllBinaryOrientationSensor accelerometerOrientationSensor;
    late TimeDelayHelper playerTimeDelayHelper;
    late PlayerQueue primaryPlayerQueue_jfield;
    late PlayerQueue secondaryPlayerQueue_jfield;
    late Features features;
    late GameFeature soundGameFeature;

    // Java field initializers run after the base constructor
    void initFieldsGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas() {
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.imageCache = ImageCacheFactory.getInstance();
    this.GD_LAYOUT_COLOR = "GDLayout</xsl:text><xsl:value-of select="position()"/><xsl:text>Color";
    this.WAIT = GameSpeed.getInstance().getDelay();
    this.portion = 4;
    this.gdResources = GDResources.getInstance();
    this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    this.stringBuilder = StringMaker();
    this.specialAnimation = SpecialAnimation.getInstance();
    this.tileLayerPaintable = NullPaintable.getInstance();
    this.gdGameInputProcessor = GDGameInputProcessor();
    this.downKeyEventHandler = DownKeyEventHandler.getInstance();
    this.upKeyEventHandler = UpKeyEventHandler.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    
    
    this.initGameProcessor = InitGameProcessor(this);
    this.gamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable();
    this.gyroOrientationSensor = GyroSensorFactory.getInstance();
    this.accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();
    this.playerTimeDelayHelper = TimeDelayHelper(2000);
    this.primaryPlayerQueue_jfield = PrimaryPlayerQueueFactory.getInstance();
    this.secondaryPlayerQueue_jfield = SecondaryPlayerQueueFactory.getInstance();
    this.features = Features.getInstance();
    this.soundGameFeature = GameFeatureFactory.getInstance().SOUND;
    }
    

    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager) : super(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), GDGameStaticInitializerFactory(), false) {
        this.initFieldsGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas();
        
</xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>        this.imageCache.initProgress();
        final List&lt;String?&gt; resourceStringArray = this.gdResources.resourceStringArray;
        this.gdResources.currentLayoutRequiredTotal = resourceStringArray.length;
</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>        this.gdResources.currentLayoutRequiredTotal = 0;
</xsl:text></xsl:if>
<xsl:text>        this.abeClientInformation = abeClientInformation;
        this.musicManager = MusicManagerFactory.createMusicManager(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.getInstance().soundList);
        this.cleanupGame();
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance());
        final BasicColor backgroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, </xsl:text><xsl:choose>
    <xsl:when test="events/events/events/actions[type/value = 'SceneBackground']">
        <xsl:for-each select="(events/events/events/actions[type/value = 'SceneBackground'])[1]/parameters">
            <xsl:value-of select="translate(translate(text(), '\&quot;', ''), ';', ',')"/>
        </xsl:for-each>
    </xsl:when>
    <xsl:otherwise><xsl:value-of select="concat(r, ', ', v, ', ', b)"/></xsl:otherwise>
</xsl:choose><xsl:text>));
        final BasicColor foregroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(this.basicColorUtil.getARGB(255, (255 - (backgroundBasicColor.red as int)).toInt(), (255 - (backgroundBasicColor.green as int)).toInt(), (255 - (backgroundBasicColor.blue as int)).toInt()));
        this.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor);
        this.gameLayerManager.setForegroundBasicColor(foregroundBasicColor);
    }
    

    @override
    BaseMenuBehavior getInGameMenuBehavior() {
        return BaseMenuBehavior.getInstance();
    }
    

    @override
    void setProcessGameProcessorInit() {
        if (ProgressCanvasFactory.getInstance().isInGame()) {
            this.setProcessGameProcessor(GameProcessor(this));
            if (this.getMainStateProcessor() == this.initGameProcessor) {
                if (this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
                    this.setMainStateProcessor(this.getProcessGameProcessor());
                }
            }
        } else {
            this.setProcessGameProcessor(this.initGameProcessor);
        }
    }
    

    void setPlayingGameState() {
        this.setWait(this.WAIT);
        this.setGameSpecificPaintableP((() {
                final SpecialAnimation specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance();
            return JGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasAnon1((JGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasAnon1 jthis, dynamic graphics) {
                specialAnimation.paintXY(graphics, 0, 0);
            }, (JGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasAnon1 jthis, dynamic graphics) {
                specialAnimation.paintThreedXYZ(graphics, 0, 0, 0);
            });
        })());
    }
    

    @override
    void open() {
        super.open();
        this.specialAnimation.open();
    }
    

    @override
    void close() {
        super.close();
        this.specialAnimation.close();
    }
    

    @override
    void initSpecialPaint() {
        super.initSpecialPaint();
        GameNotificationEventHandler.getInstance().enabled = false;
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance());
    }
    

    @override
    void mediaInit() {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance());
    }
    

    @override
    void updateTouch() {
        GameInfo gameInfo = this.gameLayerManager.getGameInfo();
    }
    

    @override
    void initConfigurable(covariant AbeClientInformationInterface abeClientInformation) {
        try {
            final ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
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
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
            }
        }
    }
    

    @override
    void threadInit() {
        try {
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
                progressCanvas.addNormalPortion(this.portion, "Main Processors");
                this.setWait(this.WAIT);
                this.loadState();
                BasicArrayList list = BasicArrayListD();
                Features features = Features.getInstance();
                GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add(OptimizedGameInputLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(OptimizedTickableLayerProcessor());
                }
                this.gameLayerManager.setLayerProcessorList(list);
                progressCanvas.addNormalPortion(this.portion, "Initializing Game");
            }
            this.addPlayerGameInput(this.gdGameInputProcessor.getPlayerGameInput());
            this.buildGame(false);
</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>            FullScreenUtil.getInstance().initOnRun(this, this.getCustomCommandListener());
</xsl:text></xsl:if>
<xsl:text>        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
            }
        }
    }
    

    @override
    void buildGame([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) &amp;&amp; p0 is bool) {
            this.buildGame$1$B(p0);
            return;
        }
        if (!identical(p0, jnone) &amp;&amp; p0 is int) {
            this.buildGame$1$I(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'buildGame');
    }

    dynamic buildGame$1$I(covariant dynamic p0) {
        return super.buildGame(p0);
    }

    void buildGame$1$B(bool isProgress) {
        this.specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance2(this, this.gameLayerManager);
        this.setPlayingGameState();
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel());
        final ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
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
        final dynamic layerManager = this.getLayerManager();
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(layerManager).build();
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
    

    @override
    void setGameState(covariant GameState gameState) {
        super.setGameState(gameState);
        IntermissionFactory intermissionFactory = IntermissionFactory.getInstance();
        if (this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        } else if (this.getGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }
    

    @override
    void draw([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) &amp;&amp; jMatchesJavaReference&lt;Graphics&gt;(p0)) {
            this.draw$1$Graphics(p0);
            return;
        }
        if (!identical(p0, jnone)) {
            this.draw$1$GL(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'draw');
    }

    void draw$1$Graphics(dynamic graphics) {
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
    

    @override
    void processGame() {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        super.processGame();
        this.gamePerformanceInitUpdatePaintable.update();
    }
    

    @override
    void processPlayingGame() {
        this.gdNodeStatsFactory.reset();
        this.musicManager.process();
        this.gdGameInputProcessor.process(this.gameLayerManager, this.specialAnimation);
        super.processPlayingGame();
        this.specialAnimation.process();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
    }
    

    @override
    void nextSong(covariant Sound nextSongSound, int leftVolume, int rightVolume) {
        this.musicManager.nextSong(nextSongSound, leftVolume, rightVolume);
    }
    

    @override
    void endGameThread() {
        super.endGameThread();
        this.musicManager.stop();
    }
    

    @override
    void addCommands() {
        final GDGameCommandFactory gdGameCommandFactory = GDGameCommandFactory.getInstance();
        final GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        final MyCommandsFactory myCommandsFactory = MyCommandsFactory.getInstance();
        if (DebugFactory.getInstance() != NoDebug.getInstance()) {
            this.addCommand(gameCommandsFactory.START_TRACE);
        }
        this.addCommand(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand(gameCommandsFactory.QUIT_COMMAND);
</xsl:text>
<xsl:for-each select="../layouts[contains(name, 'in_game_options')]"><xsl:text>        this.addCommand(gdGameCommandFactory.</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT);
</xsl:text></xsl:for-each>
<xsl:text>    }
    

    @override
    void handleRawKey(int keyCode, int deviceId, bool repeated) {
    }
    

    @override
    void addKeyInputListener(covariant PlayerGameInput playerGameInput) {
        super.addKeyInputListener(playerGameInput);
        this.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
        this.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
    }
    

</xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>    @override
    void removeAllGameKeyInputListenersOnBuild() {
    }
</xsl:text></xsl:if>
<xsl:text>    

    @override
    void removeKeyInputListener(covariant PlayerGameInput playerGameInput) {
        super.removeKeyInputListener(playerGameInput);
        this.downKeyEventHandler.removeListener(playerGameInput);
        this.upKeyEventHandler.removeListener(playerGameInput);
    }
    

    @override
    void setRunning(bool running) {
        super.setRunning(running);
        try {
            final Features features = Features.getInstance();
            if ((features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) || J2MEUtil.isHTML()) &amp;&amp; !running) {
                final CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.clearRunnable();
                this.end();
            }
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
            }
        }
    }
    

    @override
    void end2() {
    }
    

    @override
    void end() {
        try {
            super.end();
            this.musicManager.stop();
            this.cleanupManager();
            this.specialAnimation.reset();
            GDGameGlobals.getInstance().reset();
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END);
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e);
            }
        }
    }
}

// The Java anonymous class of Paintable: its methods call the closures of the creation site
class JGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasAnon1 extends Paintable {
    final Function jf_paint_1;
    final Function jf_paintThreed_2;

    JGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasAnon1(this.jf_paint_1, this.jf_paintThreed_2) : super();

    @override
    void paint(dynamic graphics) {
        this.jf_paint_1(this, graphics);
    }

    @override
    void paintThreed(dynamic graphics) {
        this.jf_paintThreed_2(this, graphics);
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
