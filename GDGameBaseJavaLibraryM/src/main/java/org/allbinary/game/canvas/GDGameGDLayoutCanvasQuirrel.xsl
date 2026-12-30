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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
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

::GDGamePhase1Canvas &lt;- class(::CombatGameCanvas) {
    static jclassname = "GDGamePhase1Canvas";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    imageCache = null;
    GD_LAYOUT_COLOR = null;
    WAIT = 0;
    portion = 0;
    gdResources = null;
    gdNodeStatsFactory = null;
    stringBuilder = null;
    specialAnimation = null;
    tileLayerPaintable = null;
    gdGameInputProcessor = null;
    downKeyEventHandler = null;
    upKeyEventHandler = null;
    smallIntegerSingletonFactory = null;
    musicManager = null;
    abeClientInformation = null;
    initGameProcessor = null;
    gamePerformanceInitUpdatePaintable = null;
    gyroOrientationSensor = null;
    accelerometerOrientationSensor = null;
    playerTimeDelayHelper = null;
    primaryPlayerQueue_pGDGamePhase1Canvas = null;
    secondaryPlayerQueue_pGDGamePhase1Canvas = null;
    features = null;
    soundGameFeature = null;

    function initFields_GDGamePhase1Canvas() {
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.imageCache = ::ImageCacheFactory.getInstance_0();
        this.GD_LAYOUT_COLOR = "GDLayout1Color";
        this.WAIT = ::GameSpeed.getInstance_0().getDelay_0();
        this.portion = 4;
        this.gdResources = ::GDResources.getInstance_0();
        this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
        this.stringBuilder = ::StringMaker().jinit_StringMaker_0();
        this.specialAnimation = ::SpecialAnimation.getInstance_0();
        this.tileLayerPaintable = ::NullPaintable.getInstance_0();
        this.gdGameInputProcessor = ::GDGameInputProcessor().jinit_GDGameInputProcessor_0();
        this.downKeyEventHandler = ::DownKeyEventHandler.getInstance_0();
        this.upKeyEventHandler = ::UpKeyEventHandler.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        ;
        ;
        this.initGameProcessor = ::InitGameProcessor().jinit_InitGameProcessor_1(this);
        this.gamePerformanceInitUpdatePaintable = ::GamePerformanceInitUpdatePaintable().jinit_GamePerformanceInitUpdatePaintable_0();
        this.gyroOrientationSensor = ::GyroSensorFactory.getInstance_0();
        this.accelerometerOrientationSensor = ::AccelerometerSensorFactory.getInstance_0();
        this.playerTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(2000);
        this.primaryPlayerQueue_pGDGamePhase1Canvas = ::PrimaryPlayerQueueFactory.getInstance_0();
        this.secondaryPlayerQueue_pGDGamePhase1Canvas = ::SecondaryPlayerQueueFactory.getInstance_0();
        this.features = ::Features.getInstance_0();
        this.soundGameFeature = ::GameFeatureFactory.getInstance_0().SOUND;
    }
    

    function jinit_GDGamePhase1Canvas_3(abeClientInformation, commandListener, allBinaryGameLayerManager) {
        ::CombatGameCanvas.jinit_CombatGameCanvas_5.call(this, commandListener, allBinaryGameLayerManager, ::NoHighScoresFactory.getInstance_0(), ::GDGameStaticInitializerFactory().jinit_GDGameStaticInitializerFactory_0(), false);
        this.initFields_GDGamePhase1Canvas();
        this.gdResources.currentLayoutRequiredTotal = 0;
        this.abeClientInformation = abeClientInformation;
        this.musicManager = ::MusicManagerFactory.createMusicManager_1(::GD0GameMusicFactory.getInstance_0().soundList);
        this.cleanupGame_0();
        ::LayerManagerEventHandler.getInstance_0().addListener_1(::GroupLayerManagerListener.getInstance_0());
        local backgroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(this.basicColorUtil.getARGB_4(255, 99, 99, 99));
        local foregroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(this.basicColorUtil.getARGB_4(255, ::jint(255 - ::jint(backgroundBasicColor.red)), ::jint(255 - ::jint(backgroundBasicColor.green)), ::jint(255 - ::jint(backgroundBasicColor.blue))));
        this.gameLayerManager.setBackgroundBasicColor_1(backgroundBasicColor);
        this.gameLayerManager.setForegroundBasicColor_1(foregroundBasicColor);
        return this;
    }
    

    function getInGameMenuBehavior_0() {
        return ::BaseMenuBehavior.getInstance_0();
    }
    

    function setProcessGameProcessorInit_0() {
        if (::ProgressCanvasFactory.getInstance_0().isInGame_0()) {
            this.setProcessGameProcessor_1(::GameProcessor().jinit_GameProcessor_1(this));
            if ((this.getMainStateProcessor_0() == this.initGameProcessor)) {
                if ((this.getGameState_0() == this.gameStateFactory.PLAYING_GAME_STATE)) {
                    this.setMainStateProcessor_1(this.getProcessGameProcessor_0());
                }
            }
        } else {
            this.setProcessGameProcessor_1(this.initGameProcessor);
        }
    }
    

    function setPlayingGameState_0() {
        this.setWait_1(this.WAIT);
        this.setGameSpecificPaintableP_1(::GDGamePhase1Canvas_GDGamePhase1Canvas_Anon_setPlayingGameState_1().jinit_GDGamePhase1Canvas_GDGamePhase1Canvas_Anon_setPlayingGameState_1_0());
    }
    

    function open_0() {
        ::CombatGameCanvas.open_0.call(this);
        this.specialAnimation.open_0();
    }
    

    function close_0() {
        ::CombatGameCanvas.close_0.call(this);
        this.specialAnimation.close_0();
    }
    

    function initSpecialPaint_0() {
        ::CombatGameCanvas.initSpecialPaint_0.call(this);
        ::GameNotificationEventHandler.getInstance_0().enabled = false;
        this.setStartIntermissionPaintable_1(::NullInitUpdatePaintable.getInstance_0());
    }
    

    function mediaInit_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "mediaInit");
        ::AllBinaryMediaManager.init_1(::GDGameSoundsFactory.getInstance_0());
    }
    

    function updateTouch_0() {
        local gameInfo = this.gameLayerManager.getGameInfo_0();
    }
    

    function initConfigurable_1(abeClientInformation) {
        try {
            local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
            if (::ChangedGameFeatureListener.getInstance_0().isChanged_0()) {
                ::CombatGameCanvas.initConfigurable_1.call(this, abeClientInformation);
                ::AllBinaryVibration.init_0();
                ::CombatGameCanvas.initConfigurablePortion_1.call(this, this.portion);
                ::ChangedGameFeatureListener.getInstance_0().setChanged_1(false);
                if (!this.isRunning_0()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion_2(4, "Skipping Configurable");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function threadInit_0() {
        try {
            local portion = 60;
            ::CombatGameCanvas.initApp_1.call(this, this.abeClientInformation);
            if (!this.isRunning_0()) {
                return;
            }
            if (!this.isInitialized_0()) {
                if (!this.isRunning_0()) {
                    return;
                }
                local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
                progressCanvas.addNormalPortion_2(this.portion, "Main Processors");
                this.setWait_1(this.WAIT);
                this.loadState_0();
                local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
                local features = ::Features.getInstance_0();
                local gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
                if (features.isFeature_1(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add_1(::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer().jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0());
                }
                if (features.isFeature_1(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add_1(::OptimizedGameInputLayerProcessorForCollidableLayer().jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0());
                }
                if (features.isFeature_1(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add_1(::OptimizedTickableLayerProcessor().jinit_OptimizedTickableLayerProcessor_0());
                }
                this.gameLayerManager.setLayerProcessorList_1(list);
                progressCanvas.addNormalPortion_2(this.portion, "Initializing Game");
            }
            this.addPlayerGameInput_1(this.gdGameInputProcessor.getPlayerGameInput_0());
            this.buildGame_1_jboolean_(false);
            ::FullScreenUtil.getInstance_0().initOnRun_2(this, this.getCustomCommandListener_0());
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "_init", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function buildGame_1_jboolean_(isProgress) {
        this.specialAnimation = ::GD0SpecialAnimation.getInstance_2(this, this.gameLayerManager);
        this.setPlayingGameState_0();
        this.loadResources_1(this.gameLayerManager.getGameInfo_0().getCurrentLevel_0());
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        local portion = 30;
        if ((isProgress &amp;&amp; this.isMainCanvas_0())) {
            progressCanvas.start_0();
            this.getCustomCommandListener_0().commandAction_2(::MyCommandsFactory.getInstance_0().SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        ::PrimaryPlayerQueueFactory.getInstance_0().clear_0();
        ::SecondaryPlayerQueueFactory.getInstance_0().clear_0();
        if (!this.isRunning_0()) {
            return;
        }
        progressCanvas.addNormalPortion_2(this.portion, "Building Game Level");
        local layerManager = this.getLayerManager_0();
        ::GDGamePhase1LevelBuilder().jinit_GDGamePhase1LevelBuilder_1(layerManager).build_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        progressCanvas.addNormalPortion_2(this.portion, "Set Background");
        if (!this.isRunning_0()) {
            return;
        }
        progressCanvas.addNormalPortion_2(this.portion, "Ending Custom Build");
        if ((this.gameLayerManager.getGameInfo_0().getGameType_0() != ::GameTypeFactory.getInstance_0().BOT)) {
        }
        ::CombatGameCanvas.buildGame_1.call(this, this.portion);
        this.getStartIntermissionInterface_0().setEnabled_1(true);
        this.getEndLevelIntermissionInterface_0().setEnabled_1(false);
        this.setGameState_1(this.gameStateFactory.PLAYING_GAME_STATE);
    }
    

    function setGameState_1(gameState) {
        ::CombatGameCanvas.setGameState_1.call(this, gameState);
        local intermissionFactory = ::IntermissionFactory.getInstance_0();
        if ((this.getGameState_0() == this.gameStateFactory.PLAYING_GAME_STATE)) {
            this.setMainStateProcessor_1(this.getProcessGameProcessor_0());
        } else if ((((this.getGameState_0() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE) || (this.getGameState_0() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE)) || (this.getGameState_0() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE))) {
        } else {
            this.setMainStateProcessor_1(this.getProcessGameProcessor_0());
        }
    }
    

    function draw_1_jGraphics_(graphics) {
        this.clear_1(graphics);
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.gameLayerManager.getForegroundBasicColor_0());
        this.tileLayerPaintable.paint_1(graphics);
        this.gameLayerManager.paint_3(graphics, 0, 0);
        this.nonBotPaintable.paint_1(graphics);
        this.gameSpecificPaintable.paint_1(graphics);
        this.touchPaintable.paint_1(graphics);
        this.screenCapture.saveFrame_0();
        this.getTouchPaintableP_0().paint_1(graphics);
    }
    

    function processGame_0() {
        if (this.playerTimeDelayHelper.isTimeTNT_0()) {
            if (this.features.isFeature_1(this.soundGameFeature)) {
            }
        }
        ::CombatGameCanvas.processGame_0.call(this);
        this.gamePerformanceInitUpdatePaintable.update_0();
    }
    

    function processPlayingGame_0() {
        this.gdNodeStatsFactory.reset_0();
        this.musicManager.process_0();
        this.gdGameInputProcessor.process_2(this.gameLayerManager, this.specialAnimation);
        ::CombatGameCanvas.processPlayingGame_0.call(this);
        this.specialAnimation.process_0();
        this.gdNodeStatsFactory.log_2(this.stringBuilder, this);
    }
    

    function nextSong_3(nextSongSound, leftVolume, rightVolume) {
        this.musicManager.nextSong_3(nextSongSound, leftVolume, rightVolume);
    }
    

    function endGameThread_0() {
        ::CombatGameCanvas.endGameThread_0.call(this);
        this.musicManager.stop_0();
    }
    

    function addCommands_0() {
        local gdGameCommandFactory = ::GDGameCommandFactory.getInstance_0();
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        local myCommandsFactory = ::MyCommandsFactory.getInstance_0();
        if ((::DebugFactory.getInstance_0() != ::NoDebug.getInstance_0())) {
            this.addCommand_1(gameCommandsFactory.START_TRACE);
        }
        this.addCommand_1(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand_1(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand_1(gameCommandsFactory.QUIT_COMMAND);
    }
    

    function handleRawKey_3(keyCode, deviceId, repeated) {
    }
    

    function addKeyInputListener_1(playerGameInput) {
        ::CombatGameCanvas.addKeyInputListener_1.call(this, playerGameInput);
        this.downKeyEventHandler.getInstanceForPlayer_1(playerGameInput.getPlayerInputId_0()).addListenerSingleThreaded_1(playerGameInput);
        this.upKeyEventHandler.getInstanceForPlayer_1(playerGameInput.getPlayerInputId_0()).addListenerSingleThreaded_1(playerGameInput);
    }
    

    function removeAllGameKeyInputListenersOnBuild_0() {
    }
    

    function removeKeyInputListener_1(playerGameInput) {
        ::CombatGameCanvas.removeKeyInputListener_1.call(this, playerGameInput);
        this.downKeyEventHandler.removeListener_1(playerGameInput);
        this.upKeyEventHandler.removeListener_1(playerGameInput);
    }
    

    function setRunning_1(running) {
        ::CombatGameCanvas.setRunning_1.call(this, running);
        try {
            local features = ::Features.getInstance_0();
            if ((((features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL) || ::J2MEUtil.isHTML_0())) &amp;&amp; !running)) {
                local currentDisplayableFactory = ::CurrentDisplayableFactory.getInstance_0();
                currentDisplayableFactory.clearRunnable_0();
                this.end_0();
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function end2_0() {
    }
    

    function end_0() {
        try {
            ::CombatGameCanvas.end_0.call(this);
            this.musicManager.stop_0();
            this.cleanupManager_0();
            this.specialAnimation.reset_0();
            ::GDGameGlobals.getInstance_0().reset_0();
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.END);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e);
            } else {
                throw jcaught3;
            }
        }
    }
}

::GDGamePhase1Canvas_GDGamePhase1Canvas_Anon_setPlayingGameState_1 &lt;- class(::Paintable) {
    static jclassname = "GDGamePhase1Canvas_GDGamePhase1Canvas_Anon_setPlayingGameState_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    specialAnimation = null;

    function initFields_GDGamePhase1Canvas_GDGamePhase1Canvas_Anon_setPlayingGameState_1() {
            ;
    }
        

        function jinit_GDGamePhase1Canvas_GDGamePhase1Canvas_Anon_setPlayingGameState_1_0() {
            ::Paintable.jinit_Paintable_0.call(this);
            this.initFields_GDGamePhase1Canvas_GDGamePhase1Canvas_Anon_setPlayingGameState_1();
            this.specialAnimation = ::GD0SpecialAnimation.getInstance_0();
            return this;
        }
        

        function paint_1(graphics) {
            this.specialAnimation.paintXY_3(graphics, 0, 0);
        }
        

        function paintThreed_1(graphics) {
            this.specialAnimation.paintThreedXYZ_4(graphics, 0, 0, 0);
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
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

::GDGameTitleCanvas &lt;- class(::CombatGameCanvas) {
    static jclassname = "GDGameTitleCanvas";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    imageCache = null;
    GD_LAYOUT_COLOR = null;
    WAIT = 0;
    portion = 0;
    gdResources = null;
    gdNodeStatsFactory = null;
    stringBuilder = null;
    specialAnimation = null;
    tileLayerPaintable = null;
    gdGameInputProcessor = null;
    downKeyEventHandler = null;
    upKeyEventHandler = null;
    smallIntegerSingletonFactory = null;
    musicManager = null;
    abeClientInformation = null;
    initGameProcessor = null;
    gamePerformanceInitUpdatePaintable = null;
    gyroOrientationSensor = null;
    accelerometerOrientationSensor = null;
    playerTimeDelayHelper = null;
    primaryPlayerQueue_pGDGameTitleCanvas = null;
    secondaryPlayerQueue_pGDGameTitleCanvas = null;
    features = null;
    soundGameFeature = null;

    function initFields_GDGameTitleCanvas() {
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.imageCache = ::ImageCacheFactory.getInstance_0();
        this.GD_LAYOUT_COLOR = "GDLayout2Color";
        this.WAIT = ::GameSpeed.getInstance_0().getDelay_0();
        this.portion = 4;
        this.gdResources = ::GDResources.getInstance_0();
        this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
        this.stringBuilder = ::StringMaker().jinit_StringMaker_0();
        this.specialAnimation = ::SpecialAnimation.getInstance_0();
        this.tileLayerPaintable = ::NullPaintable.getInstance_0();
        this.gdGameInputProcessor = ::GDGameInputProcessor().jinit_GDGameInputProcessor_0();
        this.downKeyEventHandler = ::DownKeyEventHandler.getInstance_0();
        this.upKeyEventHandler = ::UpKeyEventHandler.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        ;
        ;
        this.initGameProcessor = ::InitGameProcessor().jinit_InitGameProcessor_1(this);
        this.gamePerformanceInitUpdatePaintable = ::GamePerformanceInitUpdatePaintable().jinit_GamePerformanceInitUpdatePaintable_0();
        this.gyroOrientationSensor = ::GyroSensorFactory.getInstance_0();
        this.accelerometerOrientationSensor = ::AccelerometerSensorFactory.getInstance_0();
        this.playerTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(2000);
        this.primaryPlayerQueue_pGDGameTitleCanvas = ::PrimaryPlayerQueueFactory.getInstance_0();
        this.secondaryPlayerQueue_pGDGameTitleCanvas = ::SecondaryPlayerQueueFactory.getInstance_0();
        this.features = ::Features.getInstance_0();
        this.soundGameFeature = ::GameFeatureFactory.getInstance_0().SOUND;
    }
    

    function jinit_GDGameTitleCanvas_3(abeClientInformation, commandListener, allBinaryGameLayerManager) {
        ::CombatGameCanvas.jinit_CombatGameCanvas_5.call(this, commandListener, allBinaryGameLayerManager, ::NoHighScoresFactory.getInstance_0(), ::GDGameStaticInitializerFactory().jinit_GDGameStaticInitializerFactory_0(), false);
        this.initFields_GDGameTitleCanvas();
        this.imageCache.initProgress_0();
        local resourceStringArray = this.gdResources.resourceStringArray;
        this.gdResources.currentLayoutRequiredTotal = resourceStringArray.len();
        this.abeClientInformation = abeClientInformation;
        this.musicManager = ::MusicManagerFactory.createMusicManager_1(::GD1GameMusicFactory.getInstance_0().soundList);
        this.cleanupGame_0();
        ::LayerManagerEventHandler.getInstance_0().addListener_1(::GroupLayerManagerListener.getInstance_0());
        local backgroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(this.basicColorUtil.getARGB_4(255, 209, 209, 209));
        local foregroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(this.basicColorUtil.getARGB_4(255, ::jint(255 - ::jint(backgroundBasicColor.red)), ::jint(255 - ::jint(backgroundBasicColor.green)), ::jint(255 - ::jint(backgroundBasicColor.blue))));
        this.gameLayerManager.setBackgroundBasicColor_1(backgroundBasicColor);
        this.gameLayerManager.setForegroundBasicColor_1(foregroundBasicColor);
        return this;
    }
    

    function getInGameMenuBehavior_0() {
        return ::BaseMenuBehavior.getInstance_0();
    }
    

    function setProcessGameProcessorInit_0() {
        if (::ProgressCanvasFactory.getInstance_0().isInGame_0()) {
            this.setProcessGameProcessor_1(::GameProcessor().jinit_GameProcessor_1(this));
            if ((this.getMainStateProcessor_0() == this.initGameProcessor)) {
                if ((this.getGameState_0() == this.gameStateFactory.PLAYING_GAME_STATE)) {
                    this.setMainStateProcessor_1(this.getProcessGameProcessor_0());
                }
            }
        } else {
            this.setProcessGameProcessor_1(this.initGameProcessor);
        }
    }
    

    function setPlayingGameState_0() {
        this.setWait_1(this.WAIT);
        this.setGameSpecificPaintableP_1(::GDGameTitleCanvas_GDGameTitleCanvas_Anon_setPlayingGameState_1().jinit_GDGameTitleCanvas_GDGameTitleCanvas_Anon_setPlayingGameState_1_0());
    }
    

    function open_0() {
        ::CombatGameCanvas.open_0.call(this);
        this.specialAnimation.open_0();
    }
    

    function close_0() {
        ::CombatGameCanvas.close_0.call(this);
        this.specialAnimation.close_0();
    }
    

    function initSpecialPaint_0() {
        ::CombatGameCanvas.initSpecialPaint_0.call(this);
        ::GameNotificationEventHandler.getInstance_0().enabled = false;
        this.setStartIntermissionPaintable_1(::NullInitUpdatePaintable.getInstance_0());
    }
    

    function mediaInit_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "mediaInit");
        ::AllBinaryMediaManager.init_1(::GDGameSoundsFactory.getInstance_0());
    }
    

    function updateTouch_0() {
        local gameInfo = this.gameLayerManager.getGameInfo_0();
    }
    

    function initConfigurable_1(abeClientInformation) {
        try {
            local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
            if (::ChangedGameFeatureListener.getInstance_0().isChanged_0()) {
                ::CombatGameCanvas.initConfigurable_1.call(this, abeClientInformation);
                ::AllBinaryVibration.init_0();
                ::CombatGameCanvas.initConfigurablePortion_1.call(this, this.portion);
                ::ChangedGameFeatureListener.getInstance_0().setChanged_1(false);
                if (!this.isRunning_0()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion_2(4, "Skipping Configurable");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function threadInit_0() {
        try {
            local portion = 60;
            ::CombatGameCanvas.initApp_1.call(this, this.abeClientInformation);
            if (!this.isRunning_0()) {
                return;
            }
            if (!this.isInitialized_0()) {
                if (!this.isRunning_0()) {
                    return;
                }
                local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
                progressCanvas.addNormalPortion_2(this.portion, "Main Processors");
                this.setWait_1(this.WAIT);
                this.loadState_0();
                local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
                local features = ::Features.getInstance_0();
                local gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
                if (features.isFeature_1(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add_1(::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer().jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0());
                }
                if (features.isFeature_1(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add_1(::OptimizedGameInputLayerProcessorForCollidableLayer().jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0());
                }
                if (features.isFeature_1(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add_1(::OptimizedTickableLayerProcessor().jinit_OptimizedTickableLayerProcessor_0());
                }
                this.gameLayerManager.setLayerProcessorList_1(list);
                progressCanvas.addNormalPortion_2(this.portion, "Initializing Game");
            }
            this.addPlayerGameInput_1(this.gdGameInputProcessor.getPlayerGameInput_0());
            this.buildGame_1_jboolean_(false);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "_init", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function buildGame_1_jboolean_(isProgress) {
        this.specialAnimation = ::GD1SpecialAnimation.getInstance_2(this, this.gameLayerManager);
        this.setPlayingGameState_0();
        this.loadResources_1(this.gameLayerManager.getGameInfo_0().getCurrentLevel_0());
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        local portion = 30;
        if ((isProgress &amp;&amp; this.isMainCanvas_0())) {
            progressCanvas.start_0();
            this.getCustomCommandListener_0().commandAction_2(::MyCommandsFactory.getInstance_0().SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        ::PrimaryPlayerQueueFactory.getInstance_0().clear_0();
        ::SecondaryPlayerQueueFactory.getInstance_0().clear_0();
        if (!this.isRunning_0()) {
            return;
        }
        progressCanvas.addNormalPortion_2(this.portion, "Building Game Level");
        local layerManager = this.getLayerManager_0();
        ::GDGameTitleLevelBuilder().jinit_GDGameTitleLevelBuilder_1(layerManager).build_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        progressCanvas.addNormalPortion_2(this.portion, "Set Background");
        if (!this.isRunning_0()) {
            return;
        }
        progressCanvas.addNormalPortion_2(this.portion, "Ending Custom Build");
        if ((this.gameLayerManager.getGameInfo_0().getGameType_0() != ::GameTypeFactory.getInstance_0().BOT)) {
        }
        ::CombatGameCanvas.buildGame_1.call(this, this.portion);
        this.getStartIntermissionInterface_0().setEnabled_1(true);
        this.getEndLevelIntermissionInterface_0().setEnabled_1(false);
        this.setGameState_1(this.gameStateFactory.PLAYING_GAME_STATE);
    }
    

    function setGameState_1(gameState) {
        ::CombatGameCanvas.setGameState_1.call(this, gameState);
        local intermissionFactory = ::IntermissionFactory.getInstance_0();
        if ((this.getGameState_0() == this.gameStateFactory.PLAYING_GAME_STATE)) {
            this.setMainStateProcessor_1(this.getProcessGameProcessor_0());
        } else if ((((this.getGameState_0() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE) || (this.getGameState_0() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE)) || (this.getGameState_0() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE))) {
        } else {
            this.setMainStateProcessor_1(this.getProcessGameProcessor_0());
        }
    }
    

    function draw_1_jGraphics_(graphics) {
        this.clear_1(graphics);
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.gameLayerManager.getForegroundBasicColor_0());
        this.tileLayerPaintable.paint_1(graphics);
        this.gameLayerManager.paint_3(graphics, 0, 0);
        this.nonBotPaintable.paint_1(graphics);
        this.gameSpecificPaintable.paint_1(graphics);
        this.touchPaintable.paint_1(graphics);
        this.screenCapture.saveFrame_0();
        this.getTouchPaintableP_0().paint_1(graphics);
    }
    

    function processGame_0() {
        if (this.playerTimeDelayHelper.isTimeTNT_0()) {
            if (this.features.isFeature_1(this.soundGameFeature)) {
            }
        }
        ::CombatGameCanvas.processGame_0.call(this);
        this.gamePerformanceInitUpdatePaintable.update_0();
    }
    

    function processPlayingGame_0() {
        this.gdNodeStatsFactory.reset_0();
        this.musicManager.process_0();
        this.gdGameInputProcessor.process_2(this.gameLayerManager, this.specialAnimation);
        ::CombatGameCanvas.processPlayingGame_0.call(this);
        this.specialAnimation.process_0();
        this.gdNodeStatsFactory.log_2(this.stringBuilder, this);
    }
    

    function nextSong_3(nextSongSound, leftVolume, rightVolume) {
        this.musicManager.nextSong_3(nextSongSound, leftVolume, rightVolume);
    }
    

    function endGameThread_0() {
        ::CombatGameCanvas.endGameThread_0.call(this);
        this.musicManager.stop_0();
    }
    

    function addCommands_0() {
        local gdGameCommandFactory = ::GDGameCommandFactory.getInstance_0();
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        local myCommandsFactory = ::MyCommandsFactory.getInstance_0();
        if ((::DebugFactory.getInstance_0() != ::NoDebug.getInstance_0())) {
            this.addCommand_1(gameCommandsFactory.START_TRACE);
        }
        this.addCommand_1(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand_1(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand_1(gameCommandsFactory.QUIT_COMMAND);
    }
    

    function handleRawKey_3(keyCode, deviceId, repeated) {
    }
    

    function addKeyInputListener_1(playerGameInput) {
        ::CombatGameCanvas.addKeyInputListener_1.call(this, playerGameInput);
        this.downKeyEventHandler.getInstanceForPlayer_1(playerGameInput.getPlayerInputId_0()).addListenerSingleThreaded_1(playerGameInput);
        this.upKeyEventHandler.getInstanceForPlayer_1(playerGameInput.getPlayerInputId_0()).addListenerSingleThreaded_1(playerGameInput);
    }
    

    function removeKeyInputListener_1(playerGameInput) {
        ::CombatGameCanvas.removeKeyInputListener_1.call(this, playerGameInput);
        this.downKeyEventHandler.removeListener_1(playerGameInput);
        this.upKeyEventHandler.removeListener_1(playerGameInput);
    }
    

    function setRunning_1(running) {
        ::CombatGameCanvas.setRunning_1.call(this, running);
        try {
            local features = ::Features.getInstance_0();
            if ((((features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL) || ::J2MEUtil.isHTML_0())) &amp;&amp; !running)) {
                local currentDisplayableFactory = ::CurrentDisplayableFactory.getInstance_0();
                currentDisplayableFactory.clearRunnable_0();
                this.end_0();
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function end2_0() {
    }
    

    function end_0() {
        try {
            ::CombatGameCanvas.end_0.call(this);
            this.musicManager.stop_0();
            this.cleanupManager_0();
            this.specialAnimation.reset_0();
            ::GDGameGlobals.getInstance_0().reset_0();
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.END);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e);
            } else {
                throw jcaught3;
            }
        }
    }
}

::GDGameTitleCanvas_GDGameTitleCanvas_Anon_setPlayingGameState_1 &lt;- class(::Paintable) {
    static jclassname = "GDGameTitleCanvas_GDGameTitleCanvas_Anon_setPlayingGameState_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    specialAnimation = null;

    function initFields_GDGameTitleCanvas_GDGameTitleCanvas_Anon_setPlayingGameState_1() {
            ;
    }
        

        function jinit_GDGameTitleCanvas_GDGameTitleCanvas_Anon_setPlayingGameState_1_0() {
            ::Paintable.jinit_Paintable_0.call(this);
            this.initFields_GDGameTitleCanvas_GDGameTitleCanvas_Anon_setPlayingGameState_1();
            this.specialAnimation = ::GD1SpecialAnimation.getInstance_0();
            return this;
        }
        

        function paint_1(graphics) {
            this.specialAnimation.paintXY_3(graphics, 0, 0);
        }
        

        function paintThreed_1(graphics) {
            this.specialAnimation.paintThreedXYZ_4(graphics, 0, 0, 0);
        }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
