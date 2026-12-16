/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.javax.microedition.lcdui.CommandListener
import _root_.javax.microedition.lcdui.Font
import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.NullCommandListener
import _root_.org.allbinary.game.init.GDGameStaticInitializerFactory
import _root_.org.allbinary.game.state.GameStateFactory
import _root_.org.allbinary.input.accelerometer.AccelerometerSensorFactory
import _root_.org.allbinary.input.gyro.AllBinaryOrientationSensor
import _root_.org.allbinary.input.gyro.GyroSensorFactory
import _root_.org.allbinary.media.audio.GDGameSoundsFactory
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
import _root_.org.allbinary.game.GameInfo
import _root_.org.allbinary.game.GameTypeFactory
import _root_.org.allbinary.game.IntermissionFactory
import _root_.org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
import _root_.org.allbinary.game.combat.canvas.CombatGameCanvas
import _root_.org.allbinary.game.configuration.GameSpeed
import _root_.org.allbinary.game.configuration.event.ChangedGameFeatureListener
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.configuration.feature.GameFeature
import _root_.org.allbinary.game.configuration.feature.GameFeatureFactory
import _root_.org.allbinary.game.configuration.feature.TouchFeatureFactory
import _root_.org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import _root_.org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
import _root_.org.allbinary.game.displayable.canvas.StartIntermissionPaintable
import _root_.org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
import _root_.org.allbinary.game.layer.AllBinaryGameLayerManager
import _root_.org.allbinary.game.layer.PlayerGameInputGameLayer
import _root_.org.allbinary.game.layer.identification.GroupLayerManagerListener
import _root_.org.allbinary.game.score.BasicHighScoresFactory
import _root_.org.allbinary.game.state.GameState
import _root_.org.allbinary.game.tick.OptimizedTickableLayerProcessor
import _root_.org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
import _root_.org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import _root_.org.allbinary.graphics.displayable.command.MyCommandsFactory
import _root_.org.allbinary.input.motion.button.BaseTouchInput
import _root_.org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder
import _root_.org.allbinary.input.motion.button.GDGameTouchButtonsBuilder
import _root_.org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import _root_.org.allbinary.media.AllBinaryVibration
import _root_.org.allbinary.media.audio.AllBinaryMediaManager
import _root_.org.allbinary.media.audio.PlayerQueue
import _root_.org.allbinary.media.audio.PrimaryPlayerQueueFactory
import _root_.org.allbinary.media.audio.SecondaryPlayerQueueFactory
import _root_.org.allbinary.time.TimeDelayHelper

class GDGameGameCanvas(param_abeClientInformation : AbeClientInformationInterface, param_commandListener : CommandListener, param_allBinaryGameLayerManager : AllBinaryGameLayerManager) extends AllBinaryGameCanvas(param_commandListener, param_allBinaryGameLayerManager, new BasicHighScoresFactory(param_abeClientInformation, GDGameSoftwareInfo.getInstance()), new GDGameStaticInitializerFactory(), false) {
    import _root_.org.allbinary.game.canvas.GDGameGameCanvas.*

    private val WAIT : Int = GameSpeed.getInstance().getDelay()

    private val portion : Int = 4

    private var abeClientInformation : AbeClientInformationInterface = scala.compiletime.uninitialized

    private val gamePerformanceInitUpdatePaintable : GamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable()

    private val gyroOrientationSensor : AllBinaryOrientationSensor = GyroSensorFactory.getInstance()

    private val accelerometerOrientationSensor : AllBinaryOrientationSensor = AccelerometerSensorFactory.getInstance()

    private var playerTimeDelayHelper : TimeDelayHelper = new TimeDelayHelper(2000)

    //890);
    private val primaryPlayerQueue : PlayerQueue = PrimaryPlayerQueueFactory.getInstance()

    private val secondaryPlayerQueue : PlayerQueue = SecondaryPlayerQueueFactory.getInstance()

    private val features : Features = Features.getInstance()

    private val soundGameFeature : GameFeature = GameFeatureFactory.getInstance().SOUND

    //Constructor
    {
        val abeClientInformation : AbeClientInformationInterface = param_abeClientInformation
        val commandListener : CommandListener = param_commandListener
        val allBinaryGameLayerManager : AllBinaryGameLayerManager = param_allBinaryGameLayerManager
        this.abeClientInformation = abeClientInformation
    }

    //    }
    override def initSpecialPaint() : Unit = {
        super.initSpecialPaint()
        class GDStartIntermissionPaintable(param_combatGameCanvas : AllBinaryGameCanvas) extends StartIntermissionPaintable(param_combatGameCanvas, Array[String](StringUtil.getInstance().EMPTY_STRING), BasicColorFactory.getInstance().RED, Font.getDefaultFont()) {

            //Constructor
            {
                val combatGameCanvas : AllBinaryGameCanvas = param_combatGameCanvas
                this.lineYOffsetArray = Array[Int](0)
            }

        }


        this.setStartIntermissionPaintable(new GDStartIntermissionPaintable(this))
    }

    override def mediaInit() : Unit = {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
    }

    //Don't Auto Hide instead update the list
    override def updateTouch() : Unit = {
        var gameInfo : GameInfo = this.gameLayerManager.getGameInfo()
        if (gameInfo.getGameType() ne GameTypeFactory.getInstance().BOT) {
            var nextTouchInputFactory : BaseTouchInput = GDGameTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor())
            if (Features.getInstance().isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
                if ((gameInfo.getCurrentLevel() - this.getStartLevel()) >= 1) {
                    nextTouchInputFactory = GDGameNeededTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor())
                }
            }
            this.updateCurrentTouchInputFactory(nextTouchInputFactory)
        }
    }

    override def initConfigurable(abeClientInformation : AbeClientInformationInterface) : Unit = this.synchronized {
        try {
            val progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation)
                progressCanvas.addNormalPortion(this.portion, "Group Manager")
                GroupLayerManagerListener.getInstance().init(3)
                AllBinaryVibration.init()
                //super.initConfigurable(this.portion);
                ChangedGameFeatureListener.getInstance().setChanged(false)
                if (!this.isRunning()) {
                    return
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
            }
        } catch {
            case e : Exception => {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e)
            }
        }
    }

    override def threadInit() : Unit = {
        try {
            val portion : Int = 60
            super.initApp(this.abeClientInformation)
            if (!this.isRunning()) {
                return
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return
                }
                var progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
                progressCanvas.addNormalPortion(this.portion, "Main Processors")
                this.setWait(this.WAIT)
                this.loadState()
                var list : BasicArrayList = new BasicArrayListD()
                var features : Features = Features.getInstance()
                var gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance()
                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer())
                }
                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add(new OptimizedGameInputLayerProcessorForCollidableLayer())
                }
                if (features.isFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)) {
                    list.add(new OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer())
                }
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(new OptimizedTickableLayerProcessor())
                }
                this.gameLayerManager.setLayerProcessorList(list)
                progressCanvas.addNormalPortion(this.portion, "Initializing Game")
            }
            this.buildGameInit(false)
        } catch {
            case e : Exception => {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e)
            }
        }
    }

    override def buildGameInit(isProgress : Boolean) : Unit = {
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel())
        var progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
        var portion : Int = 30
        if (isProgress && this.isMainCanvas()) {
            progressCanvas.start()
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            //progressCanvas.waitUntilDisplayed();
            portion = 4
        }
        //this.cleanupGame();
        PrimaryPlayerQueueFactory.getInstance().clear()
        SecondaryPlayerQueueFactory.getInstance().clear()
        this.gameLayerManager.cleanup()
        if (!this.isRunning()) {
            return
        }
        //Some games update intermission here
        progressCanvas.addNormalPortion(this.portion, "Building Game Level")
        //new GDGameLevelBuilder(this.getLayerManager()).build();
        progressCanvas.addNormalPortion(this.portion, "Set Background")
        //DestroyedEventHandler.getInstance().addListener((EventListenerInterface) playerLayer);
        if (!this.isRunning()) {
            return
        }
        this.gameLayerManager.append(new PlayerGameInputGameLayer(0))
        progressCanvas.addNormalPortion(this.portion, "Ending Custom Build")
        if (this.gameLayerManager.getGameInfo().getGameType() ne GameTypeFactory.getInstance().BOT) {
        }
        super.buildGame(this.portion)
        this.getStartIntermissionInterface().setEnabled(true)
        this.getEndLevelIntermissionInterface().setEnabled(false)
        // democanvas
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE)
    }

    override def setGameState(gameState : GameState) : Unit = {
        super.setGameState(gameState)
        var intermissionFactory : IntermissionFactory = IntermissionFactory.getInstance()
        if (this.getGameState() eq this.gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor())
        } else if (((this.getGameState() eq intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE) || (this.getGameState() eq intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE)) || (this.getGameState() eq intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)) {
        } else {
            // Game plays in non intermission and after death
            this.setMainStateProcessor(this.getProcessGameProcessor())
        }
    }

    //private String soundQueue = PrimaryPlayerQueueFactory.getInstance().toString();
    override def draw(graphics : Graphics) : Unit = {
        //logUtil.putF(commonStrings.START, this, "draw");
        this.clear(graphics)
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor())
        /*         graphics.drawString(soundQueue, 0, halfHeight + 15, 0);         */
        this.gameLayerManager.paint(graphics, 0, 0)
        this.nonBotPaintable.paint(graphics)
        this.gameSpecificPaintable.paint(graphics)
        this.gamePerformanceInitUpdatePaintable.paint(graphics)
        this.touchPaintable.paint(graphics)
        this.screenCapture.saveFrame()
        val halfHeight : Int = GameTickDisplayInfoSingleton.getInstance().getLastHalfHeight()
        graphics.drawString(this.gyroOrientationSensor.toString(), 0, (halfHeight + 30) + 60, 0)
        graphics.drawString(this.accelerometerOrientationSensor.toString(), 0, (halfHeight + 30) + 75, 0)
        this.getTouchPaintableP().paint(graphics)
    }

    override def processGame() : Unit = {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        super.processGame()
        //soundQueue = this.primaryPlayerQueue.toString();
        this.gamePerformanceInitUpdatePaintable.update()
    }

}

object GDGameGameCanvas {
    export AllBinaryGameCanvas.{*}
}


