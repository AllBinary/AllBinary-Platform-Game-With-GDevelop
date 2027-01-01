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
module org_allbinary_game_canvas_GDGameGameCanvas;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_init_GDGameStaticInitializerFactory;
static import org_allbinary_input_accelerometer_AccelerometerSensorFactory;
static import org_allbinary_input_gyro_AllBinaryOrientationSensor;
static import org_allbinary_input_gyro_GyroSensorFactory;
static import org_allbinary_media_audio_GDGameSoundsFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_ai_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_GameTypeFactory;
static import org_allbinary_game_IntermissionFactory;
static import org_allbinary_game_collision_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
static import org_allbinary_game_configuration_GameSpeed;
static import org_allbinary_game_configuration_event_ChangedGameFeatureListener;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeature;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_game_configuration_feature_TouchFeatureFactory;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_displayable_canvas_GamePerformanceInitUpdatePaintable;
static import org_allbinary_game_displayable_canvas_StartIntermissionPaintable;
static import org_allbinary_game_input_OptimizedGameInputLayerProcessorForCollidableLayer;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_PlayerGameInputGameLayer;
static import org_allbinary_game_layer_identification_GroupLayerManagerListener;
static import org_allbinary_game_score_BasicHighScoresFactory;
static import org_allbinary_game_state_GameState;
static import org_allbinary_game_tick_OptimizedTickableLayerProcessor;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton;
static import org_allbinary_graphics_displayable_command_MyCommandsFactory;
static import org_allbinary_input_motion_button_BaseTouchInput;
static import org_allbinary_input_motion_button_GDGameNeededTouchButtonsBuilder;
static import org_allbinary_input_motion_button_GDGameTouchButtonsBuilder;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_media_AllBinaryVibration;
static import org_allbinary_media_audio_AllBinaryMediaManager;
static import org_allbinary_media_audio_PlayerQueue;
static import org_allbinary_media_audio_PrimaryPlayerQueueFactory;
static import org_allbinary_media_audio_SecondaryPlayerQueueFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_game_canvas_GDGameSoftwareInfo;

class GDGameGameCanvas : org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameStaticInitializerFactory = org_allbinary_game_init_GDGameStaticInitializerFactory.GDGameStaticInitializerFactory;
    alias AccelerometerSensorFactory = org_allbinary_input_accelerometer_AccelerometerSensorFactory.AccelerometerSensorFactory;
    alias AllBinaryOrientationSensor = org_allbinary_input_gyro_AllBinaryOrientationSensor.AllBinaryOrientationSensor;
    alias GyroSensorFactory = org_allbinary_input_gyro_GyroSensorFactory.GyroSensorFactory;
    alias GDGameSoundsFactory = org_allbinary_media_audio_GDGameSoundsFactory.GDGameSoundsFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = org_allbinary_ai_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias GameTypeFactory = org_allbinary_game_GameTypeFactory.GameTypeFactory;
    alias IntermissionFactory = org_allbinary_game_IntermissionFactory.IntermissionFactory;
    alias OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer = org_allbinary_game_collision_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
    alias GameSpeed = org_allbinary_game_configuration_GameSpeed.GameSpeed;
    alias ChangedGameFeatureListener = org_allbinary_game_configuration_event_ChangedGameFeatureListener.ChangedGameFeatureListener;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeature = org_allbinary_game_configuration_feature_GameFeature.GameFeature;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias TouchFeatureFactory = org_allbinary_game_configuration_feature_TouchFeatureFactory.TouchFeatureFactory;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias GamePerformanceInitUpdatePaintable = org_allbinary_game_displayable_canvas_GamePerformanceInitUpdatePaintable.GamePerformanceInitUpdatePaintable;
    alias StartIntermissionPaintable = org_allbinary_game_displayable_canvas_StartIntermissionPaintable.StartIntermissionPaintable;
    alias OptimizedGameInputLayerProcessorForCollidableLayer = org_allbinary_game_input_OptimizedGameInputLayerProcessorForCollidableLayer.OptimizedGameInputLayerProcessorForCollidableLayer;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias PlayerGameInputGameLayer = org_allbinary_game_layer_PlayerGameInputGameLayer.PlayerGameInputGameLayer;
    alias GroupLayerManagerListener = org_allbinary_game_layer_identification_GroupLayerManagerListener.GroupLayerManagerListener;
    alias BasicHighScoresFactory = org_allbinary_game_score_BasicHighScoresFactory.BasicHighScoresFactory;
    alias GameState = org_allbinary_game_state_GameState.GameState;
    alias OptimizedTickableLayerProcessor = org_allbinary_game_tick_OptimizedTickableLayerProcessor.OptimizedTickableLayerProcessor;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias GameTickDisplayInfoSingleton = org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton;
    alias MyCommandsFactory = org_allbinary_graphics_displayable_command_MyCommandsFactory.MyCommandsFactory;
    alias BaseTouchInput = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput;
    alias GDGameNeededTouchButtonsBuilder = org_allbinary_input_motion_button_GDGameNeededTouchButtonsBuilder.GDGameNeededTouchButtonsBuilder;
    alias GDGameTouchButtonsBuilder = org_allbinary_input_motion_button_GDGameTouchButtonsBuilder.GDGameTouchButtonsBuilder;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias AllBinaryVibration = org_allbinary_media_AllBinaryVibration.AllBinaryVibration;
    alias AllBinaryMediaManager = org_allbinary_media_audio_AllBinaryMediaManager.AllBinaryMediaManager;
    alias PlayerQueue = org_allbinary_media_audio_PlayerQueue.PlayerQueue;
    alias PrimaryPlayerQueueFactory = org_allbinary_media_audio_PrimaryPlayerQueueFactory.PrimaryPlayerQueueFactory;
    alias SecondaryPlayerQueueFactory = org_allbinary_media_audio_SecondaryPlayerQueueFactory.SecondaryPlayerQueueFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias GDGameSoftwareInfo = org_allbinary_game_canvas_GDGameSoftwareInfo.GDGameSoftwareInfo;
    private int WAIT; alias WAIT_jfield = WAIT;
    private int portion = 4; alias portion_jfield = portion;
    private AbeClientInformationInterface abeClientInformation; alias abeClientInformation_jfield = abeClientInformation;
    private GamePerformanceInitUpdatePaintable gamePerformanceInitUpdatePaintable; alias gamePerformanceInitUpdatePaintable_jfield = gamePerformanceInitUpdatePaintable;
    private AllBinaryOrientationSensor gyroOrientationSensor; alias gyroOrientationSensor_jfield = gyroOrientationSensor;
    private AllBinaryOrientationSensor accelerometerOrientationSensor; alias accelerometerOrientationSensor_jfield = accelerometerOrientationSensor;
    private TimeDelayHelper playerTimeDelayHelper; alias playerTimeDelayHelper_jfield = playerTimeDelayHelper;
    private PlayerQueue primaryPlayerQueue; alias primaryPlayerQueue_jfield = primaryPlayerQueue;
    private PlayerQueue secondaryPlayerQueue; alias secondaryPlayerQueue_jfield = secondaryPlayerQueue;
    private Features features; alias features_jfield = features;
    private GameFeature soundGameFeature; alias soundGameFeature_jfield = soundGameFeature;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameGameCanvas()
{
    this.WAIT = GameSpeed.getInstance().getDelay();
    this.gamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable();
    this.gyroOrientationSensor = GyroSensorFactory.getInstance();
    this.accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();
    this.playerTimeDelayHelper = new TimeDelayHelper(2000);
    this.primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance();
    this.secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();
    this.features = Features.getInstance();
    this.soundGameFeature = GameFeatureFactory.getInstance().SOUND;
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "initSpecialPaint") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "initSpecialPaint").length > 0) alias initSpecialPaint = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.initSpecialPaint;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "mediaInit") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "mediaInit").length > 0) alias mediaInit = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.mediaInit;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "updateTouch") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "updateTouch").length > 0) alias updateTouch = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.updateTouch;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "initConfigurable") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "initConfigurable").length > 0) alias initConfigurable = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.initConfigurable;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "threadInit") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "threadInit").length > 0) alias threadInit = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.threadInit;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "buildGameInit") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "buildGameInit").length > 0) alias buildGameInit = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.buildGameInit;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "setGameState") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "setGameState").length > 0) alias setGameState = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.setGameState;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "draw") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "draw").length > 0) alias draw = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.draw;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "processGame") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "processGame").length > 0) alias processGame = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.processGame;
    

    this(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super(commandListener, allBinaryGameLayerManager, new BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance()), new GDGameStaticInitializerFactory(), false);
        this.jfields_GDGameGameCanvas();
        this.abeClientInformation = abeClientInformation;
    }
    

    override void initSpecialPaint()
    {
        super.initSpecialPaint();
        /* Java local class GDStartIntermissionPaintable is not converted */
        this.setStartIntermissionPaintable(new GDGameGameCanvas.GDStartIntermissionPaintable(this));
    }
    

    override void mediaInit()
    {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager.init_(GDGameSoundsFactory.getInstance());
    }
    

    override void updateTouch()
    {
        GameInfo gameInfo = this.gameLayerManager.getGameInfo();
        if (gameInfo.getGameType() !is GameTypeFactory.getInstance().BOT) {
            BaseTouchInput nextTouchInputFactory = GDGameTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor());
            if (Features.getInstance().isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
                if (gameInfo.getCurrentLevel() - this.getStartLevel() >= 1) {
                    nextTouchInputFactory = GDGameNeededTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor());
                }
            }
            this.updateCurrentTouchInputFactory(nextTouchInputFactory);
        }
    }
    

    override void initConfigurable(AbeClientInformationInterface abeClientInformation)
    {
        try { try {
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation);
                progressCanvas.addNormalPortion(this.portion, "Group Manager");
                GroupLayerManagerListener.getInstance().init_(3);
                AllBinaryVibration.init_();
                ChangedGameFeatureListener.getInstance().setChanged(false);
                if (!this.isRunning()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable");
            }
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
        }
    }
    

    override void threadInit()
    {
        try { try {
            int portion = 60;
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
                BasicArrayList list = new BasicArrayListD();
                Features features = Features.getInstance();
                GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add(new OptimizedGameInputLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)) {
                    list.add(new OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(new OptimizedTickableLayerProcessor());
                }
                this.gameLayerManager.setLayerProcessorList(list);
                progressCanvas.addNormalPortion(this.portion, "Initializing Game");
            }
            this.buildGameInit(false);
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
        }
    }
    

    override void buildGameInit(bool isProgress)
    {
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel());
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        int portion = 30;
        if (isProgress && this.isMainCanvas()) {
            progressCanvas.start();
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        PrimaryPlayerQueueFactory.getInstance().clear();
        SecondaryPlayerQueueFactory.getInstance().clear();
        this.gameLayerManager.cleanup();
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion, "Building Game Level");
        progressCanvas.addNormalPortion(this.portion, "Set Background");
        if (!this.isRunning()) {
            return;
        }
        this.gameLayerManager.append(new PlayerGameInputGameLayer(0));
        progressCanvas.addNormalPortion(this.portion, "Ending Custom Build");
        if (this.gameLayerManager.getGameInfo().getGameType() !is GameTypeFactory.getInstance().BOT) {
        }
        super.buildGame(this.portion);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE);
    }
    

    override void setGameState(GameState gameState)
    {
        super.setGameState(gameState);
        IntermissionFactory intermissionFactory = IntermissionFactory.getInstance();
        if (this.getGameState() is this.gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        } else if (this.getGameState() is intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() is intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() is intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }
    

    override void draw(Graphics graphics)
    {
        this.clear(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor());
        this.gameLayerManager.paint(graphics, 0, 0);
        this.nonBotPaintable.paint(graphics);
        this.gameSpecificPaintable.paint(graphics);
        this.gamePerformanceInitUpdatePaintable.paint(graphics);
        this.touchPaintable.paint(graphics);
        this.screenCapture.saveFrame();
        int halfHeight = GameTickDisplayInfoSingleton.getInstance().getLastHalfHeight();
        graphics.drawString(jstr(this.gyroOrientationSensor), 0, halfHeight + 30 + 60, 0);
        graphics.drawString(jstr(this.accelerometerOrientationSensor), 0, halfHeight + 30 + 75, 0);
        this.getTouchPaintableP().paint(graphics);
    }
    

    override void processGame()
    {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        super.processGame();
        this.gamePerformanceInitUpdatePaintable.update();
    }

        class GDStartIntermissionPaintable : org_allbinary_game_displayable_canvas_StartIntermissionPaintable.StartIntermissionPaintable
        {
            

            this(AllBinaryGameCanvas combatGameCanvas)
            {
                super(combatGameCanvas, jtyped(cast(string[])[StringUtil.getInstance().EMPTY_STRING]), BasicColorFactory.getInstance().RED, Font.getDefaultFont());
                this.lineYOffsetArray = jtyped(cast(int[])[0]);
            }
        }
}

