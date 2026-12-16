<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">AngelScript desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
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
// package org.allbinary.game.canvas

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas : CombatGameCanvas
{
    BasicColorUtil@ basicColorUtil_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    SmallBasicColorCacheFactory@ smallBasicColorCacheFactory_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    ImageCache@ imageCache_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    string GD_LAYOUT_COLOR_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    int WAIT_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    int portion_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    GDResources@ gdResources_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    BaseGDNodeStats@ gdNodeStatsFactory_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    StringMaker@ stringBuilder_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    SpecialAnimation@ specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    PaintableInterface@ tileLayerPaintable_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    GDGameInputProcessor@ gdGameInputProcessor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    DownKeyEventHandler@ downKeyEventHandler_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    UpKeyEventHandler@ upKeyEventHandler_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    SmallIntegerSingletonFactory@ smallIntegerSingletonFactory_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    MusicManager@ musicManager_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    AbeClientInformationInterface@ abeClientInformation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    InitGameProcessor@ initGameProcessor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    InitUpdatePaintable@ gamePerformanceInitUpdatePaintable_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    AllBinaryOrientationSensor@ gyroOrientationSensor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    AllBinaryOrientationSensor@ accelerometerOrientationSensor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    TimeDelayHelper@ playerTimeDelayHelper_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    PlayerQueue@ primaryPlayerQueue_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    PlayerQueue@ secondaryPlayerQueue_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    Features@ features_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;
    GameFeature@ soundGameFeature_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;

    // Java field initializers run after the super constructor
    void jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas()
    {
    @this.basicColorUtil_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = BasicColorUtil::getInstance();
    @this.smallBasicColorCacheFactory_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = SmallBasicColorCacheFactory::getInstance();
    @this.imageCache_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = ImageCacheFactory::getInstance();
    this.GD_LAYOUT_COLOR_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = "GDLayout</xsl:text><xsl:value-of select="position()"/><xsl:text>Color";
    this.WAIT_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GameSpeed::getInstance().getDelay();
    this.portion_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = 4;
    @this.gdResources_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GDResources::getInstance();
    @this.gdNodeStatsFactory_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GDNodeStatsFactory::getInstance();
    @this.stringBuilder_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = StringMaker().jinit_StringMaker();
    @this.specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = SpecialAnimation::getInstance();
    @this.tileLayerPaintable_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = NullPaintable::getInstance();
    @this.gdGameInputProcessor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GDGameInputProcessor().jinit_GDGameInputProcessor();
    @this.downKeyEventHandler_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = DownKeyEventHandler::getInstance();
    @this.upKeyEventHandler_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = UpKeyEventHandler::getInstance();
    @this.smallIntegerSingletonFactory_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = SmallIntegerSingletonFactory::getInstance();
    
    
    @this.initGameProcessor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = InitGameProcessor().jinit_InitGameProcessor(this);
    @this.gamePerformanceInitUpdatePaintable_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GamePerformanceInitUpdatePaintable().jinit_GamePerformanceInitUpdatePaintable();
    @this.gyroOrientationSensor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GyroSensorFactory::getInstance();
    @this.accelerometerOrientationSensor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AccelerometerSensorFactory::getInstance();
    @this.playerTimeDelayHelper_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = TimeDelayHelper().jinit_TimeDelayHelper(2000);
    @this.primaryPlayerQueue_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = PrimaryPlayerQueueFactory::getInstance();
    @this.secondaryPlayerQueue_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = SecondaryPlayerQueueFactory::getInstance();
    @this.features_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = Features::getInstance();
    @this.soundGameFeature_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GameFeatureFactory::getInstance().SOUND;
    }
    

    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas@ jinit_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas(AbeClientInformationInterface@ abeClientInformation, CommandListener@ commandListener, AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        this.jinit_CombatGameCanvas(commandListener, allBinaryGameLayerManager, NoHighScoresFactory::getInstance(), GDGameStaticInitializerFactory().jinit_GDGameStaticInitializerFactory(), false);
        this.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas();
</xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>        this.imageCache_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.initProgress();
        string[]@ resourceStringArray = this.gdResources_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.resourceStringArray;
        this.gdResources_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.currentLayoutRequiredTotal = int(resourceStringArray.length());
</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>        this.gdResources_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.currentLayoutRequiredTotal = 0;
</xsl:text></xsl:if>
<xsl:text>        @this.abeClientInformation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = abeClientInformation;
        @this.musicManager_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = MusicManagerFactory::createMusicManager(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory::getInstance().soundList);
        this.cleanupGame();
        LayerManagerEventHandler::getInstance().addListener(GroupLayerManagerListener::getInstance());
        BasicColor@ backgroundBasicColor = this.smallBasicColorCacheFactory_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getAndOrCreate(this.basicColorUtil_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getARGB(255, </xsl:text><xsl:choose>
    <xsl:when test="events/events/events/actions[type/value = 'SceneBackground']">
        <xsl:for-each select="(events/events/events/actions[type/value = 'SceneBackground'])[1]/parameters">
            <xsl:value-of select="translate(translate(text(), '\&quot;', ''), ';', ',')"/>
        </xsl:for-each>
    </xsl:when>
    <xsl:otherwise><xsl:value-of select="concat(r, ', ', v, ', ', b)"/></xsl:otherwise>
</xsl:choose><xsl:text>));
        BasicColor@ foregroundBasicColor = this.smallBasicColorCacheFactory_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getAndOrCreate(this.basicColorUtil_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getARGB(255, 255 - backgroundBasicColor.red, 255 - backgroundBasicColor.green, 255 - backgroundBasicColor.blue));
        this.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor);
        this.gameLayerManager.setForegroundBasicColor(foregroundBasicColor);
        return this;
    }
    

    BaseMenuBehavior@ getInGameMenuBehavior()
    {
        return BaseMenuBehavior::getInstance();
    }
    

    void setProcessGameProcessorInit()
    {
        if (ProgressCanvasFactory::getInstance().isInGame()) {
            this.setProcessGameProcessor(GameProcessor().jinit_GameProcessor(this));
            if (this.getMainStateProcessor() is this.initGameProcessor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas) {
                if (this.getGameState() is this.gameStateFactory.PLAYING_GAME_STATE) {
                    this.setMainStateProcessor(this.getProcessGameProcessor());
                }
            }
        } else {
            this.setProcessGameProcessor(this.initGameProcessor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas);
        }
    }
    

    void setPlayingGameState()
    {
        this.setWait(this.WAIT_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas);
        this.setGameSpecificPaintableP(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_j1().jinit_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_j1(this));
    }
    

    void open()
    {
        CombatGameCanvas::open();
        this.specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.open();
    }
    

    void close()
    {
        CombatGameCanvas::close();
        this.specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.close();
    }
    

    void initSpecialPaint()
    {
        CombatGameCanvas::initSpecialPaint();
        GameNotificationEventHandler::getInstance().enabled = false;
        this.setStartIntermissionPaintable(NullInitUpdatePaintable::getInstance());
    }
    

    void mediaInit()
    {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager::init(GDGameSoundsFactory::getInstance());
    }
    

    void updateTouch()
    {
        GameInfo@ gameInfo = this.gameLayerManager.getGameInfo();
    }
    

    void initConfigurable(AbeClientInformationInterface@ abeClientInformation)
    {
        try {
            ProgressCanvas@ progressCanvas = ProgressCanvasFactory::getInstance();
            if (ChangedGameFeatureListener::getInstance().isChanged()) {
                CombatGameCanvas::initConfigurable(abeClientInformation);
                AllBinaryVibration::init();
                CombatGameCanvas::initConfigurablePortion(this.portion_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas);
                ChangedGameFeatureListener::getInstance().setChanged(false);
                if (!this.isRunning()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable");
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast&lt;Exception&gt;(jex0) !is null) {
                Exception@ e = cast&lt;Exception&gt;(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void threadInit()
    {
        try {
            int portion = 60;
            CombatGameCanvas::initApp(this.abeClientInformation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas);
            if (!this.isRunning()) {
                return;
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return;
                }
                ProgressCanvas@ progressCanvas = ProgressCanvasFactory::getInstance();
                progressCanvas.addNormalPortion(this.portion_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Main Processors");
                this.setWait(this.WAIT_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas);
                this.loadState();
                BasicArrayList@ list = BasicArrayListD().jinit_BasicArrayListD();
                Features@ features = Features::getInstance();
                GameFeatureFactory@ gameFeatureFactory = GameFeatureFactory::getInstance();
                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer().jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add(OptimizedGameInputLayerProcessorForCollidableLayer().jinit_OptimizedGameInputLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(OptimizedTickableLayerProcessor().jinit_OptimizedTickableLayerProcessor());
                }
                this.gameLayerManager.setLayerProcessorList(list);
                progressCanvas.addNormalPortion(this.portion_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Initializing Game");
            }
            this.addPlayerGameInput(this.gdGameInputProcessor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getPlayerGameInput());
            this.buildGame(false);
</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>            FullScreenUtil::getInstance().initOnRun(this, this.getCustomCommandListener());
</xsl:text></xsl:if>
<xsl:text>        } catch {
            Throwable@ jex1 = jcatch();
            if (cast&lt;Exception&gt;(jex1) !is null) {
                Exception@ e = cast&lt;Exception&gt;(jex1);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
            }
            else { jthrow(jex1); }
        }
    }
    

    void buildGame(bool isProgress)
    {
        @this.specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation::getInstance(this, this.gameLayerManager);
        this.setPlayingGameState();
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel());
        ProgressCanvas@ progressCanvas = ProgressCanvasFactory::getInstance();
        int portion = 30;
        if (isProgress &amp;&amp; this.isMainCanvas()) {
            progressCanvas.start();
            this.getCustomCommandListener().commandAction(MyCommandsFactory::getInstance().SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        PrimaryPlayerQueueFactory::getInstance().clear();
        SecondaryPlayerQueueFactory::getInstance().clear();
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Building Game Level");
        AllBinaryGameLayerManager@ layerManager = this.getLayerManager();
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder().jinit_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(layerManager).build();
        progressCanvas.addNormalPortion(this.portion_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Set Background");
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Ending Custom Build");
        if (this.gameLayerManager.getGameInfo().getGameType() !is GameTypeFactory::getInstance().BOT) {
        }
        CombatGameCanvas::buildGame(this.portion_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE);
    }
    

    void setGameState(GameState@ gameState)
    {
        CombatGameCanvas::setGameState(gameState);
        IntermissionFactory@ intermissionFactory = IntermissionFactory::getInstance();
        if (this.getGameState() is this.gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        } else if (this.getGameState() is intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() is intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() is intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }
    

    void draw(Graphics@ graphics)
    {
        this.clear(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor());
        this.tileLayerPaintable_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.paint(graphics);
        this.gameLayerManager.paint(graphics, 0, 0);
        this.nonBotPaintable.paint(graphics);
        this.gameSpecificPaintable.paint(graphics);
        this.touchPaintable.paint(graphics);
        this.screenCapture.saveFrame();
        this.getTouchPaintableP().paint(graphics);
    }
    

    void processGame()
    {
        if (this.playerTimeDelayHelper_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.isTimeTNT()) {
            if (this.features_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.isFeature(this.soundGameFeature_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)) {
            }
        }
        CombatGameCanvas::processGame();
        this.gamePerformanceInitUpdatePaintable_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.update();
    }
    

    void processPlayingGame()
    {
        this.gdNodeStatsFactory_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.reset();
        this.musicManager_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.process();
        this.gdGameInputProcessor_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.process(this.gameLayerManager, this.specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas);
        CombatGameCanvas::processPlayingGame();
        this.specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.process();
        this.gdNodeStatsFactory_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.log(this.stringBuilder_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, this);
    }
    

    void nextSong(Sound@ nextSongSound, int leftVolume, int rightVolume)
    {
        this.musicManager_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.nextSong(nextSongSound, leftVolume, rightVolume);
    }
    

    void endGameThread()
    {
        CombatGameCanvas::endGameThread();
        this.musicManager_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.stop();
    }
    

    void addCommands()
    {
        GDGameCommandFactory@ gdGameCommandFactory = GDGameCommandFactory::getInstance();
        GameCommandsFactory@ gameCommandsFactory = GameCommandsFactory::getInstance();
        MyCommandsFactory@ myCommandsFactory = MyCommandsFactory::getInstance();
        if (DebugFactory::getInstance() !is NoDebug::getInstance()) {
            this.addCommand(gameCommandsFactory.START_TRACE);
        }
        this.addCommand(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand(gameCommandsFactory.QUIT_COMMAND);
</xsl:text>
<xsl:for-each select="../layouts[contains(name, 'in_game_options')]"><xsl:text>        this.addCommand(gdGameCommandFactory.</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT);
</xsl:text></xsl:for-each>
<xsl:text>    }
    

    void handleRawKey(int keyCode, int deviceId, bool repeated)
    {
    }
    

    void addKeyInputListener(PlayerGameInput@ playerGameInput)
    {
        CombatGameCanvas::addKeyInputListener(playerGameInput);
        this.downKeyEventHandler_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
        this.upKeyEventHandler_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
    }
    

</xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>    void removeAllGameKeyInputListenersOnBuild()
    {
    }
</xsl:text></xsl:if>
<xsl:text>    

    void removeKeyInputListener(PlayerGameInput@ playerGameInput)
    {
        CombatGameCanvas::removeKeyInputListener(playerGameInput);
        this.downKeyEventHandler_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.removeListener(playerGameInput);
        this.upKeyEventHandler_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.removeListener(playerGameInput);
    }
    

    void setRunning(bool running)
    {
        CombatGameCanvas::setRunning(running);
        try {
            Features@ features = Features::getInstance();
            if ((features.isDefault(OpenGLFeatureFactory::getInstance().OPENGL) || J2MEUtil::isHTML()) &amp;&amp; !running) {
                CurrentDisplayableFactory@ currentDisplayableFactory = CurrentDisplayableFactory::getInstance();
                currentDisplayableFactory.clearRunnable();
                this.end();
            }
        } catch {
            Throwable@ jex2 = jcatch();
            if (cast&lt;Exception&gt;(jex2) !is null) {
                Exception@ e = cast&lt;Exception&gt;(jex2);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
            }
            else { jthrow(jex2); }
        }
    }
    

    void end2()
    {
    }
    

    void end()
    {
        try {
            CombatGameCanvas::end();
            this.musicManager_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.stop();
            this.cleanupManager();
            this.specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.reset();
            GDGameGlobals::getInstance().reset();
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END);
        } catch {
            Throwable@ jex3 = jcatch();
            if (cast&lt;Exception&gt;(jex3) !is null) {
                Exception@ e = cast&lt;Exception&gt;(jex3);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e);
            }
            else { jthrow(jex3); }
        }
    }
}

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_j1 : Paintable
{
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas@ jouter;
    SpecialAnimation@ specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas;

    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_j1@ jinit_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_j1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas@ jouter)
    {
        @this.jouter = jouter;
        this.jinit_Paintable();
            @this.specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation::getInstance();
        return this;
    }


            void paint(Graphics@ graphics)
            {
                this.specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.paintXY(graphics, 0, 0);
            }


            void paintThreed(Graphics@ graphics)
            {
                this.specialAnimation_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.paintThreedXYZ(graphics, 0, 0, 0);
            }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
