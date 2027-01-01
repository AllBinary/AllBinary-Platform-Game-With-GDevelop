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

class GDGameGameCanvas : AllBinaryGameCanvas
{
    int WAIT_GDGameGameCanvas;
    int portion_GDGameGameCanvas;
    AbeClientInformationInterface@ abeClientInformation_GDGameGameCanvas;
    GamePerformanceInitUpdatePaintable@ gamePerformanceInitUpdatePaintable_GDGameGameCanvas;
    AllBinaryOrientationSensor@ gyroOrientationSensor_GDGameGameCanvas;
    AllBinaryOrientationSensor@ accelerometerOrientationSensor_GDGameGameCanvas;
    TimeDelayHelper@ playerTimeDelayHelper_GDGameGameCanvas;
    PlayerQueue@ primaryPlayerQueue_GDGameGameCanvas;
    PlayerQueue@ secondaryPlayerQueue_GDGameGameCanvas;
    Features@ features_GDGameGameCanvas;
    GameFeature@ soundGameFeature_GDGameGameCanvas;

    // Java field initializers run after the super constructor
    void jfields_GDGameGameCanvas()
    {
    this.WAIT_GDGameGameCanvas = GameSpeed::getInstance().getDelay();
    this.portion_GDGameGameCanvas = 4;
    
    @this.gamePerformanceInitUpdatePaintable_GDGameGameCanvas = GamePerformanceInitUpdatePaintable().jinit_GamePerformanceInitUpdatePaintable();
    @this.gyroOrientationSensor_GDGameGameCanvas = GyroSensorFactory::getInstance();
    @this.accelerometerOrientationSensor_GDGameGameCanvas = AccelerometerSensorFactory::getInstance();
    @this.playerTimeDelayHelper_GDGameGameCanvas = TimeDelayHelper().jinit_TimeDelayHelper(2000);
    @this.primaryPlayerQueue_GDGameGameCanvas = PrimaryPlayerQueueFactory::getInstance();
    @this.secondaryPlayerQueue_GDGameGameCanvas = SecondaryPlayerQueueFactory::getInstance();
    @this.features_GDGameGameCanvas = Features::getInstance();
    @this.soundGameFeature_GDGameGameCanvas = GameFeatureFactory::getInstance().SOUND;
    }
    

    GDGameGameCanvas@ jinit_GDGameGameCanvas(AbeClientInformationInterface@ abeClientInformation, CommandListener@ commandListener, AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        this.jinit_AllBinaryGameCanvas(commandListener, allBinaryGameLayerManager, BasicHighScoresFactory().jinit_BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo::getInstance()), GDGameStaticInitializerFactory().jinit_GDGameStaticInitializerFactory(), false);
        this.jfields_GDGameGameCanvas();
        @this.abeClientInformation_GDGameGameCanvas = abeClientInformation;
        return this;
    }
    

    void initSpecialPaint()
    {
        AllBinaryGameCanvas::initSpecialPaint();
        /* Java local class GDStartIntermissionPaintable is not converted */
        this.setStartIntermissionPaintable(GDGameGameCanvas_GDStartIntermissionPaintable().jinit_GDGameGameCanvas_GDStartIntermissionPaintable(this, this));
    }
    

    void mediaInit()
    {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager::init(GDGameSoundsFactory::getInstance());
    }
    

    void updateTouch()
    {
        GameInfo@ gameInfo = this.gameLayerManager.getGameInfo();
        if (gameInfo.getGameType() !is GameTypeFactory::getInstance().BOT) {
            BaseTouchInput@ nextTouchInputFactory = GDGameTouchButtonsBuilder::getInstance(this.getSensorGameUpdateProcessor());
            if (Features::getInstance().isFeature(TouchFeatureFactory::getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
                if (gameInfo.getCurrentLevel() - this.getStartLevel() >= 1) {
                    @nextTouchInputFactory = GDGameNeededTouchButtonsBuilder::getInstance(this.getSensorGameUpdateProcessor());
                }
            }
            this.updateCurrentTouchInputFactory(nextTouchInputFactory);
        }
    }
    

    void initConfigurable(AbeClientInformationInterface@ abeClientInformation)
    {
        try {
            ProgressCanvas@ progressCanvas = ProgressCanvasFactory::getInstance();
            if (ChangedGameFeatureListener::getInstance().isChanged()) {
                AllBinaryGameCanvas::initConfigurable(abeClientInformation);
                progressCanvas.addNormalPortion(this.portion_GDGameGameCanvas, "Group Manager");
                GroupLayerManagerListener::getInstance().init(3);
                AllBinaryVibration::init();
                ChangedGameFeatureListener::getInstance().setChanged(false);
                if (!this.isRunning()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable");
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void threadInit()
    {
        try {
            int portion = 60;
            AllBinaryGameCanvas::initApp(this.abeClientInformation_GDGameGameCanvas);
            if (!this.isRunning()) {
                return;
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return;
                }
                ProgressCanvas@ progressCanvas = ProgressCanvasFactory::getInstance();
                progressCanvas.addNormalPortion(this.portion_GDGameGameCanvas, "Main Processors");
                this.setWait(this.WAIT_GDGameGameCanvas);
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
                if (features.isFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)) {
                    list.add(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer().jinit_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(OptimizedTickableLayerProcessor().jinit_OptimizedTickableLayerProcessor());
                }
                this.gameLayerManager.setLayerProcessorList(list);
                progressCanvas.addNormalPortion(this.portion_GDGameGameCanvas, "Initializing Game");
            }
            this.buildGameInit(false);
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<Exception>(jex1) !is null) {
                Exception@ e = cast<Exception>(jex1);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
            }
            else { jthrow(jex1); }
        }
    }
    

    void buildGameInit(bool isProgress)
    {
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel());
        ProgressCanvas@ progressCanvas = ProgressCanvasFactory::getInstance();
        int portion = 30;
        if (isProgress && this.isMainCanvas()) {
            progressCanvas.start();
            this.getCustomCommandListener().commandAction(MyCommandsFactory::getInstance().SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        PrimaryPlayerQueueFactory::getInstance().clear();
        SecondaryPlayerQueueFactory::getInstance().clear();
        this.gameLayerManager.cleanup();
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion_GDGameGameCanvas, "Building Game Level");
        progressCanvas.addNormalPortion(this.portion_GDGameGameCanvas, "Set Background");
        if (!this.isRunning()) {
            return;
        }
        auto jo1 = this.gameLayerManager; jo1.append(PlayerGameInputGameLayer().jinit_PlayerGameInputGameLayer(0));
        progressCanvas.addNormalPortion(this.portion_GDGameGameCanvas, "Ending Custom Build");
        if (this.gameLayerManager.getGameInfo().getGameType() !is GameTypeFactory::getInstance().BOT) {
        }
        AllBinaryGameCanvas::buildGame(this.portion_GDGameGameCanvas);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE);
    }
    

    void setGameState(GameState@ gameState)
    {
        AllBinaryGameCanvas::setGameState(gameState);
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
        this.gameLayerManager.paint(graphics, 0, 0);
        this.nonBotPaintable.paint(graphics);
        this.gameSpecificPaintable.paint(graphics);
        this.gamePerformanceInitUpdatePaintable_GDGameGameCanvas.paint(graphics);
        this.touchPaintable.paint(graphics);
        this.screenCapture.saveFrame();
        int halfHeight = GameTickDisplayInfoSingleton::getInstance().getLastHalfHeight();
        graphics.drawString(this.gyroOrientationSensor_GDGameGameCanvas.toString(), 0, halfHeight + 30 + 60, 0);
        graphics.drawString(this.accelerometerOrientationSensor_GDGameGameCanvas.toString(), 0, halfHeight + 30 + 75, 0);
        this.getTouchPaintableP().paint(graphics);
    }
    

    void processGame()
    {
        if (this.playerTimeDelayHelper_GDGameGameCanvas.isTimeTNT()) {
            if (this.features_GDGameGameCanvas.isFeature(this.soundGameFeature_GDGameGameCanvas)) {
            }
        }
        AllBinaryGameCanvas::processGame();
        this.gamePerformanceInitUpdatePaintable_GDGameGameCanvas.update();
    }
}

class GDGameGameCanvas_GDStartIntermissionPaintable : StartIntermissionPaintable
{
    GDGameGameCanvas@ jouter_GDGameGameCanvas_GDStartIntermissionPaintable;
            

            GDGameGameCanvas_GDStartIntermissionPaintable@ jinit_GDGameGameCanvas_GDStartIntermissionPaintable(GDGameGameCanvas@ jouter, AllBinaryGameCanvas@ combatGameCanvas)
            {
                @this.jouter_GDGameGameCanvas_GDStartIntermissionPaintable = jouter;
                this.jinit_StartIntermissionPaintable(combatGameCanvas, array<string> = {StringUtil::getInstance().EMPTY_STRING}, BasicColorFactory::getInstance().RED, Font::getDefaultFont());
                @this.lineYOffsetArray = array<int> = {0};
                return this;
            }
}

