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

using System;
using System.Linq;
using System.Runtime.CompilerServices;
using CommandListener = javax.microedition.lcdui.CommandListener;
using Font = javax.microedition.lcdui.Font;
using Graphics = javax.microedition.lcdui.Graphics;
//using NullCommandListener = javax.microedition.lcdui.NullCommandListener;
using GDGameStaticInitializerFactory = org.allbinary.game.init.GDGameStaticInitializerFactory;
//using GameStateFactory = org.allbinary.game.state.GameStateFactory;
using AccelerometerSensorFactory = org.allbinary.input.accelerometer.AccelerometerSensorFactory;
using AllBinaryOrientationSensor = org.allbinary.input.gyro.AllBinaryOrientationSensor;
using GyroSensorFactory = org.allbinary.input.gyro.GyroSensorFactory;
using GDGameSoundsFactory = org.allbinary.media.audio.GDGameSoundsFactory;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer = org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
using GameInfo = org.allbinary.game.GameInfo;
using GameTypeFactory = org.allbinary.game.GameTypeFactory;
using IntermissionFactory = org.allbinary.game.IntermissionFactory;
using OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer = org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
//using CombatGameCanvas = org.allbinary.game.combat.canvas.CombatGameCanvas;
using GameSpeed = org.allbinary.game.configuration.GameSpeed;
using ChangedGameFeatureListener = org.allbinary.game.configuration.@event.ChangedGameFeatureListener;
using Features = org.allbinary.game.configuration.feature.Features;
using GameFeature = org.allbinary.game.configuration.feature.GameFeature;
using GameFeatureFactory = org.allbinary.game.configuration.feature.GameFeatureFactory;
using TouchFeatureFactory = org.allbinary.game.configuration.feature.TouchFeatureFactory;
using AllBinaryGameCanvas = org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
using GamePerformanceInitUpdatePaintable = org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable;
using StartIntermissionPaintable = org.allbinary.game.displayable.canvas.StartIntermissionPaintable;
using OptimizedGameInputLayerProcessorForCollidableLayer = org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer;
using AllBinaryGameLayerManager = org.allbinary.game.layer.AllBinaryGameLayerManager;
using PlayerGameInputGameLayer = org.allbinary.game.layer.PlayerGameInputGameLayer;
using GroupLayerManagerListener = org.allbinary.game.layer.identification.GroupLayerManagerListener;
using BasicHighScoresFactory = org.allbinary.game.score.BasicHighScoresFactory;
using GameState = org.allbinary.game.state.GameState;
using OptimizedTickableLayerProcessor = org.allbinary.game.tick.OptimizedTickableLayerProcessor;
using ProgressCanvas = org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
using ProgressCanvasFactory = org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using GameTickDisplayInfoSingleton = org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
using MyCommandsFactory = org.allbinary.graphics.displayable.command.MyCommandsFactory;
using BaseTouchInput = org.allbinary.input.motion.button.BaseTouchInput;
using GDGameNeededTouchButtonsBuilder = org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder;
using GDGameTouchButtonsBuilder = org.allbinary.input.motion.button.GDGameTouchButtonsBuilder;
using AbeClientInformationInterface = org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
using AllBinaryVibration = org.allbinary.media.AllBinaryVibration;
using AllBinaryMediaManager = org.allbinary.media.audio.AllBinaryMediaManager;
using PlayerQueue = org.allbinary.media.audio.PlayerQueue;
using PrimaryPlayerQueueFactory = org.allbinary.media.audio.PrimaryPlayerQueueFactory;
using SecondaryPlayerQueueFactory = org.allbinary.media.audio.SecondaryPlayerQueueFactory;
using TimeDelayHelper = org.allbinary.time.TimeDelayHelper;

namespace org.allbinary.game.canvas;

public class GDGameGameCanvas : AllBinaryGameCanvas
{
    private readonly int WAIT;
    private readonly int portion = 4;
    private readonly AbeClientInformationInterface abeClientInformation;
    public GDGameGameCanvas(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager) : base(commandListener, allBinaryGameLayerManager, new BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance()), new GDGameStaticInitializerFactory(), false)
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
        // Constructor invocation emitted in the initializer.
        this.abeClientInformation = abeClientInformation;
    }

    public override void initSpecialPaint()
    {
        base.initSpecialPaint();
        
        this.setStartIntermissionPaintable(new GDStartIntermissionPaintable(this));
    }

    // throws Exception
    public override void mediaInit()
    {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance());
    }

    // throws Exception
    public override void updateTouch()
    {
        GameInfo gameInfo = this.gameLayerManager.getGameInfo();
        if (gameInfo.getGameType() != GameTypeFactory.getInstance().BOT) {
            BaseTouchInput nextTouchInputFactory = GDGameTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor());
            if (Features.getInstance().isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
                if (gameInfo.getCurrentLevel() - this.getStartLevel() >= 1) {
                    nextTouchInputFactory = GDGameNeededTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor());
                }
            }
            this.updateCurrentTouchInputFactory(nextTouchInputFactory);
        }
    }

    // throws Exception
    [MethodImpl(MethodImplOptions.Synchronized)]
    public override void initConfigurable(AbeClientInformationInterface abeClientInformation)
    {
        try {
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                base.initConfigurable(abeClientInformation);
                progressCanvas.addNormalPortion(this.portion, "Group Manager");
                GroupLayerManagerListener.getInstance().init(3);
                AllBinaryVibration.init();
                ChangedGameFeatureListener.getInstance().setChanged(false);
                if (!this.isRunning()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable");
            }
        } catch (Exception e) when (e.isException()) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
        }
    }

    // throws Exception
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
        } catch (Exception e) when (e.isException()) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
        }
    }

    // throws Exception
    public override void buildGameInit(bool isProgress)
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
        if (this.gameLayerManager.getGameInfo().getGameType() != GameTypeFactory.getInstance().BOT) {
        }
        base.buildGame(this.portion);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE);
    }

    // throws Exception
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

    private readonly GamePerformanceInitUpdatePaintable gamePerformanceInitUpdatePaintable;
    private readonly AllBinaryOrientationSensor gyroOrientationSensor;
    private readonly AllBinaryOrientationSensor accelerometerOrientationSensor;
    public override void draw(Graphics graphics)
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
        graphics.drawString(this.gyroOrientationSensor.ToString(), 0, halfHeight + 30 + 60, 0);
        graphics.drawString(this.accelerometerOrientationSensor.ToString(), 0, halfHeight + 30 + 75, 0);
        this.getTouchPaintableP().paint(graphics);
    }

    private TimeDelayHelper playerTimeDelayHelper;
    private readonly PlayerQueue primaryPlayerQueue;
    private readonly PlayerQueue secondaryPlayerQueue;
    private readonly Features features;
    private readonly GameFeature soundGameFeature;
    // throws Exception
    public override void processGame()
    {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        base.processGame();
        this.gamePerformanceInitUpdatePaintable.update();
    }

        class GDStartIntermissionPaintable : StartIntermissionPaintable
        {
            public GDStartIntermissionPaintable(AllBinaryGameCanvas combatGameCanvas) : base(combatGameCanvas, new string[] { StringUtil.getInstance().EMPTY_STRING }, BasicColorFactory.getInstance().RED, Font.getDefaultFont())
            {
                // Constructor invocation emitted in the initializer.
                this.lineYOffsetArray = new int[] { 0 };
            }

        }

}

