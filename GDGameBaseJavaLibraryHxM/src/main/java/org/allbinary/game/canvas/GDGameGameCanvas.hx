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
package org.allbinary.game.canvas;

import javax.microedition.lcdui.CommandListener;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.NullCommandListener;
import org.allbinary.game.init.GDGameStaticInitializerFactory;
import org.allbinary.game.state.GameStateFactory;
import org.allbinary.input.accelerometer.AccelerometerSensorFactory;
import org.allbinary.input.gyro.AllBinaryOrientationSensor;
import org.allbinary.input.gyro.GyroSensorFactory;
import org.allbinary.media.audio.GDGameSoundsFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
import org.allbinary.game.GameInfo;
import org.allbinary.game.GameTypeFactory;
import org.allbinary.game.IntermissionFactory;
import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
import org.allbinary.game.combat.canvas.CombatGameCanvas;
import org.allbinary.game.configuration.GameSpeed;
import org.allbinary.game.configuration.event.ChangedGameFeatureListener;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeature;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.game.configuration.feature.TouchFeatureFactory;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable;
import org.allbinary.game.displayable.canvas.StartIntermissionPaintable;
import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.PlayerGameInputGameLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.state.GameState;
import org.allbinary.game.tick.OptimizedTickableLayerProcessor;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.input.motion.button.BaseTouchInput;
import org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder;
import org.allbinary.input.motion.button.GDGameTouchButtonsBuilder;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.media.AllBinaryVibration;
import org.allbinary.media.audio.AllBinaryMediaManager;
import org.allbinary.media.audio.PlayerQueue;
import org.allbinary.media.audio.PrimaryPlayerQueueFactory;
import org.allbinary.media.audio.SecondaryPlayerQueueFactory;
import org.allbinary.time.TimeDelayHelper;

@:allow(org.allbinary.game.canvas) class GDGameGameCanvas extends AllBinaryGameCanvas {
    private final WAIT : Int;
    private final portion : Int = 4;
    private final abeClientInformation : AbeClientInformationInterface;
    public function new(abeClientInformation : AbeClientInformationInterface, commandListener : CommandListener, allBinaryGameLayerManager : AllBinaryGameLayerManager) {
        super(commandListener, allBinaryGameLayerManager, new BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance()), new GDGameStaticInitializerFactory(), false);
        this.WAIT = GameSpeed.getInstance().getDelay();
        this.gamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable();
        this.gyroOrientationSensor = GyroSensorFactory.getInstance();
        this.accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();
        this.playerTimeDelayHelper = new TimeDelayHelper(2000);
        this.primaryPlayerQueue_GDGameGameCanvas = PrimaryPlayerQueueFactory.getInstance();
        this.secondaryPlayerQueue_GDGameGameCanvas = SecondaryPlayerQueueFactory.getInstance();
        this.features = Features.getInstance();
        this.soundGameFeature = GameFeatureFactory.getInstance().SOUND;
        this.abeClientInformation = abeClientInformation;
    }

    public override function initSpecialPaint() : Void {
        super.initSpecialPaint();
        this.setStartIntermissionPaintable(new GDGGC_GDStartIntermissionPaintab_0ut9byu(this, this));
    }

    // throws Exception
    public override function mediaInit() : Void {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance());
    }

    // throws Exception
    public override function updateTouch() : Void {
        var gameInfo : GameInfo = this.gameLayerManager.getGameInfo();
        if (gameInfo.getGameType() != GameTypeFactory.getInstance().BOT) {
            var nextTouchInputFactory : BaseTouchInput = GDGameTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor());
            if (Features.getInstance().isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
                if (gameInfo.getCurrentLevel() - this.getStartLevel() >= 1) {
                    nextTouchInputFactory = GDGameNeededTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor());
                }
            }
            this.updateCurrentTouchInputFactory(nextTouchInputFactory);
        }
    }

    // throws Exception
    // synchronized
    public override function initConfigurable(abeClientInformation : AbeClientInformationInterface) : Void {
        try {
            final progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation);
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
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
        }
    }

    // throws Exception
    public override function threadInit() : Void {
        try {
            final portion : Int = 60;
            super.initApp(this.abeClientInformation);
            if (!this.isRunning()) {
                return;
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return;
                }
                var progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.addNormalPortion(this.portion, "Main Processors");
                this.setWait(this.WAIT);
                this.loadState();
                var list : BasicArrayList = new BasicArrayListD();
                var features : Features = Features.getInstance();
                var gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance();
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
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
        }
    }

    // throws Exception
    public override function buildGameInit(isProgress : Bool) : Void {
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel());
        var progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
        var portion : Int = 30;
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
        super.buildGame(this.portion);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE);
    }

    // throws Exception
    public override function setGameState(gameState : GameState) : Void {
        super.setGameState(gameState);
        var intermissionFactory : IntermissionFactory = IntermissionFactory.getInstance();
        if (this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        } else if (this.getGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }

    private final gamePerformanceInitUpdatePaintable : GamePerformanceInitUpdatePaintable;
    private final gyroOrientationSensor : AllBinaryOrientationSensor;
    private final accelerometerOrientationSensor : AllBinaryOrientationSensor;
    public override function draw(graphics : Graphics) : Void {
        this.clear(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor());
        this.gameLayerManager.paint(graphics, 0, 0);
        this.nonBotPaintable.paint(graphics);
        this.gameSpecificPaintable.paint(graphics);
        this.gamePerformanceInitUpdatePaintable.paint(graphics);
        this.touchPaintable.paint(graphics);
        this.screenCapture.saveFrame();
        final halfHeight : Int = GameTickDisplayInfoSingleton.getInstance().getLastHalfHeight();
        graphics.drawString(Std.string(this.gyroOrientationSensor), 0, halfHeight + 30 + 60, 0);
        graphics.drawString(Std.string(this.accelerometerOrientationSensor), 0, halfHeight + 30 + 75, 0);
        this.getTouchPaintableP().paint(graphics);
    }

    private var playerTimeDelayHelper : TimeDelayHelper;
    private final primaryPlayerQueue_GDGameGameCanvas : PlayerQueue;
    private final secondaryPlayerQueue_GDGameGameCanvas : PlayerQueue;
    private final features : Features;
    private final soundGameFeature : GameFeature;
    // throws Exception
    public override function processGame() : Void {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        super.processGame();
        this.gamePerformanceInitUpdatePaintable.update();
    }

}

