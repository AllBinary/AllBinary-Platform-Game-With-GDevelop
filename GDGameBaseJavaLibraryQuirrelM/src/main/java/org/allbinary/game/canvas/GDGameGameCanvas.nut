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
// package org.allbinary.game.canvas

::GDGameGameCanvas <- class(::AllBinaryGameCanvas) {
    static jclassname = "GDGameGameCanvas";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    WAIT = 0;
    portion = 0;
    abeClientInformation = null;
    gamePerformanceInitUpdatePaintable = null;
    gyroOrientationSensor = null;
    accelerometerOrientationSensor = null;
    playerTimeDelayHelper = null;
    primaryPlayerQueue_pGDGameGameCanvas = null;
    secondaryPlayerQueue_pGDGameGameCanvas = null;
    features = null;
    soundGameFeature = null;

    function initFields_GDGameGameCanvas() {
        this.WAIT = ::GameSpeed.getInstance_0().getDelay_0();
        this.portion = 4;
        ;
        this.gamePerformanceInitUpdatePaintable = ::GamePerformanceInitUpdatePaintable().jinit_GamePerformanceInitUpdatePaintable_0();
        this.gyroOrientationSensor = ::GyroSensorFactory.getInstance_0();
        this.accelerometerOrientationSensor = ::AccelerometerSensorFactory.getInstance_0();
        this.playerTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(2000);
        this.primaryPlayerQueue_pGDGameGameCanvas = ::PrimaryPlayerQueueFactory.getInstance_0();
        this.secondaryPlayerQueue_pGDGameGameCanvas = ::SecondaryPlayerQueueFactory.getInstance_0();
        this.features = ::Features.getInstance_0();
        this.soundGameFeature = ::GameFeatureFactory.getInstance_0().SOUND;
    }
    

    function jinit_GDGameGameCanvas_3(abeClientInformation, commandListener, allBinaryGameLayerManager) {
        ::AllBinaryGameCanvas.jinit_AllBinaryGameCanvas_5.call(this, commandListener, allBinaryGameLayerManager, ::BasicHighScoresFactory().jinit_BasicHighScoresFactory_2(abeClientInformation, ::GDGameSoftwareInfo.getInstance_0()), ::GDGameStaticInitializerFactory().jinit_GDGameStaticInitializerFactory_0(), false);
        this.initFields_GDGameGameCanvas();
        this.abeClientInformation = abeClientInformation;
        return this;
    }
    

    function initSpecialPaint_0() {
        ::AllBinaryGameCanvas.initSpecialPaint_0.call(this);
        local jlocalouter_GDGameGameCanvas_GDStartIntermissionPaintable = this; ::GDGameGameCanvas_GDStartIntermissionPaintable <- class(::StartIntermissionPaintable) {
    static jclassname = "GDGameGameCanvas_GDStartIntermissionPaintable";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDGameGameCanvas_GDStartIntermissionPaintable() {
    }
            

            function jinit_GDGameGameCanvas_GDStartIntermissionPaintable_1(combatGameCanvas) {
                ::StartIntermissionPaintable.jinit_StartIntermissionPaintable_4.call(this, combatGameCanvas, [::StringUtil.getInstance_0().EMPTY_STRING], ::BasicColorFactory.getInstance_0().RED, ::Font.getDefaultFont_0());
                this.initFields_GDGameGameCanvas_GDStartIntermissionPaintable();
                this.lineYOffsetArray = [0];
                return this;
            }
};

        this.setStartIntermissionPaintable_1(::GDGameGameCanvas_GDStartIntermissionPaintable().jinit_GDGameGameCanvas_GDStartIntermissionPaintable_1(this));
    }
    

    function mediaInit_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "mediaInit");
        ::AllBinaryMediaManager.init_1(::GDGameSoundsFactory.getInstance_0());
    }
    

    function updateTouch_0() {
        local gameInfo = this.gameLayerManager.getGameInfo_0();
        if ((gameInfo.getGameType_0() != ::GameTypeFactory.getInstance_0().BOT)) {
            local nextTouchInputFactory = ::GDGameTouchButtonsBuilder.getInstance_1(this.getSensorGameUpdateProcessor_0());
            if (::Features.getInstance_0().isFeature_1(::TouchFeatureFactory.getInstance_0().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
                if ((::jint(gameInfo.getCurrentLevel_0() - this.getStartLevel_0()) >= 1)) {
                    nextTouchInputFactory = ::GDGameNeededTouchButtonsBuilder.getInstance_1(this.getSensorGameUpdateProcessor_0());
                }
            }
            this.updateCurrentTouchInputFactory_1(nextTouchInputFactory);
        }
    }
    

    function initConfigurable_1(abeClientInformation) {
        try {
            local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
            if (::ChangedGameFeatureListener.getInstance_0().isChanged_0()) {
                ::AllBinaryGameCanvas.initConfigurable_1.call(this, abeClientInformation);
                progressCanvas.addNormalPortion_2(this.portion, "Group Manager");
                ::GroupLayerManagerListener.getInstance_0().init_1(3);
                ::AllBinaryVibration.init_0();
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
            ::AllBinaryGameCanvas.initApp_1.call(this, this.abeClientInformation);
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
                if (features.isFeature_1(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)) {
                    list.add_1(::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer().jinit_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_0());
                }
                if (features.isFeature_1(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add_1(::OptimizedTickableLayerProcessor().jinit_OptimizedTickableLayerProcessor_0());
                }
                this.gameLayerManager.setLayerProcessorList_1(list);
                progressCanvas.addNormalPortion_2(this.portion, "Initializing Game");
            }
            this.buildGameInit_1(false);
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
    

    function buildGameInit_1(isProgress) {
        this.loadResources_1(this.gameLayerManager.getGameInfo_0().getCurrentLevel_0());
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        local portion = 30;
        if ((isProgress && this.isMainCanvas_0())) {
            progressCanvas.start_0();
            this.getCustomCommandListener_0().commandAction_2(::MyCommandsFactory.getInstance_0().SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        ::PrimaryPlayerQueueFactory.getInstance_0().clear_0();
        ::SecondaryPlayerQueueFactory.getInstance_0().clear_0();
        this.gameLayerManager.cleanup_0();
        if (!this.isRunning_0()) {
            return;
        }
        progressCanvas.addNormalPortion_2(this.portion, "Building Game Level");
        progressCanvas.addNormalPortion_2(this.portion, "Set Background");
        if (!this.isRunning_0()) {
            return;
        }
        this.gameLayerManager.append_1(::PlayerGameInputGameLayer().jinit_PlayerGameInputGameLayer_1(0));
        progressCanvas.addNormalPortion_2(this.portion, "Ending Custom Build");
        if ((this.gameLayerManager.getGameInfo_0().getGameType_0() != ::GameTypeFactory.getInstance_0().BOT)) {
        }
        ::AllBinaryGameCanvas.buildGame_1.call(this, this.portion);
        this.getStartIntermissionInterface_0().setEnabled_1(true);
        this.getEndLevelIntermissionInterface_0().setEnabled_1(false);
        this.setGameState_1(this.gameStateFactory.PLAYING_GAME_STATE);
    }
    

    function setGameState_1(gameState) {
        ::AllBinaryGameCanvas.setGameState_1.call(this, gameState);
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
        this.gameLayerManager.paint_3(graphics, 0, 0);
        this.nonBotPaintable.paint_1(graphics);
        this.gameSpecificPaintable.paint_1(graphics);
        this.gamePerformanceInitUpdatePaintable.paint_1(graphics);
        this.touchPaintable.paint_1(graphics);
        this.screenCapture.saveFrame_0();
        local halfHeight = ::GameTickDisplayInfoSingleton.getInstance_0().getLastHalfHeight_0();
        graphics.drawString_4(::jcall(this.gyroOrientationSensor, "toString_0"), 0, ::jint(::jint(halfHeight + 30) + 60), 0);
        graphics.drawString_4(::jcall(this.accelerometerOrientationSensor, "toString_0"), 0, ::jint(::jint(halfHeight + 30) + 75), 0);
        this.getTouchPaintableP_0().paint_1(graphics);
    }
    

    function processGame_0() {
        if (this.playerTimeDelayHelper.isTimeTNT_0()) {
            if (this.features.isFeature_1(this.soundGameFeature)) {
            }
        }
        ::AllBinaryGameCanvas.processGame_0.call(this);
        this.gamePerformanceInitUpdatePaintable.update_0();
    }
}


