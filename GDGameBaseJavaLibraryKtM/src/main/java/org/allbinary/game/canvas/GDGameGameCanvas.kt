/*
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

/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import org.allbinary.input.accelerometer.AccelerometerSensorFactory
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import org.allbinary.game.layer.AllBinaryGameLayerManager
import org.allbinary.layer.AllBinaryLayer
import org.allbinary.media.audio.AllBinaryMediaManager
import org.allbinary.input.gyro.AllBinaryOrientationSensor
import org.allbinary.media.AllBinaryVibration
import org.allbinary.input.motion.button.BaseTouchInput
import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.game.init.BasicBuildGameInitializerFactory
import org.allbinary.graphics.color.BasicColor
import org.allbinary.graphics.color.BasicColorFactory
import org.allbinary.graphics.color.BasicColorSetUtil
import org.allbinary.game.score.BasicHighScoresFactory
import org.allbinary.game.configuration.event.ChangedGameFeatureListener
import javax.microedition.lcdui.Command
import javax.microedition.lcdui.CommandListener
import org.allbinary.string.CommonStrings
import javax.microedition.lcdui.Displayable
import org.allbinary.game.configuration.feature.Feature
import org.allbinary.game.configuration.feature.Features
import javax.microedition.lcdui.Font
import org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder
import org.allbinary.media.audio.GDGameSoundsFactory
import org.allbinary.game.init.GDGameStaticInitializerFactory
import org.allbinary.input.motion.button.GDGameTouchButtonsBuilder
import org.allbinary.game.configuration.feature.GameFeature
import org.allbinary.game.configuration.feature.GameFeatureFactory
import org.allbinary.game.GameInfo
import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
import org.allbinary.game.configuration.GameSpeed
import org.allbinary.game.state.GameState
import org.allbinary.game.state.GameStateFactory
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import org.allbinary.game.GameType
import org.allbinary.game.GameTypeFactory
import javax.microedition.lcdui.Graphics
import org.allbinary.game.layer.identification.GroupLayerManagerListener
import org.allbinary.input.gyro.GyroSensorFactory
import org.allbinary.game.score.HighScoresFactoryInterface
import org.allbinary.graphics.paint.InitUpdatePaintable
import org.allbinary.game.IntermissionFactory
import org.allbinary.game.IntermissionInterface
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.graphics.displayable.command.MyCommandsFactory
import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
import org.allbinary.game.tick.OptimizedTickableLayerProcessor
import org.allbinary.graphics.paint.Paintable
import org.allbinary.game.layer.PlayerGameInputGameLayer
import org.allbinary.media.audio.PlayerQueue
import org.allbinary.media.audio.PrimaryPlayerQueueFactory
import org.allbinary.canvas.Processor
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import org.allbinary.graphics.ScreenCapture
import org.allbinary.media.audio.SecondaryPlayerQueueFactory
import org.allbinary.input.gyro.SensorGameUpdateProcessor
import org.allbinary.logic.system.SoftwareInformation
import org.allbinary.media.audio.SoundsFactoryInterface
import org.allbinary.game.displayable.canvas.StartIntermissionPaintable
import org.allbinary.logic.string.StringUtil
import org.allbinary.time.TimeDelayHelper
import org.allbinary.game.configuration.feature.TouchFeature
import org.allbinary.game.configuration.feature.TouchFeatureFactory

open class GDGameGameCanvas : AllBinaryGameCanvas {
    private val WAIT: Int = GameSpeed.getInstance().getDelay()

    private val portion: Int = 4

    private var abeClientInformation: AbeClientInformationInterface? = null

    constructor(abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener, allBinaryGameLayerManager: AllBinaryGameLayerManager) : super(commandListener, allBinaryGameLayerManager, BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance()), GDGameStaticInitializerFactory(), false) {
        this.abeClientInformation = abeClientInformation
    }

    public override fun initSpecialPaint() {
        super.initSpecialPaint()
        open class GDStartIntermissionPaintable : StartIntermissionPaintable {
            constructor(combatGameCanvas: AllBinaryGameCanvas) : super(combatGameCanvas, arrayOf<String?>(StringUtil.getInstance().EMPTY_STRING), BasicColorFactory.getInstance().RED, Font.getDefaultFont()) {
                this.lineYOffsetArray = intArrayOf(0)
            }

        }

        this.setStartIntermissionPaintable(GDStartIntermissionPaintable(this))
    }

    public override fun mediaInit() {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
    }

    public override fun updateTouch() {
        val gameInfo: GameInfo = this.gameLayerManager.getGameInfo()
        if (gameInfo.getGameType() !== GameTypeFactory.getInstance().BOT) {
            var nextTouchInputFactory: BaseTouchInput? = GDGameTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor())
            if (Features.getInstance().isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
                if (gameInfo.getCurrentLevel() - this.getStartLevel() >= 1) {
                    nextTouchInputFactory = GDGameNeededTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor())
                }
            }
            this.updateCurrentTouchInputFactory(nextTouchInputFactory!!)
        }
    }

    @Synchronized public override fun initConfigurable(abeClientInformation: AbeClientInformationInterface) {
        try {
            val progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation)
                progressCanvas.addNormalPortion(this.portion, "Group Manager")
                GroupLayerManagerListener.getInstance().init(3)
                AllBinaryVibration.init()
                ChangedGameFeatureListener.getInstance().setChanged(false)
                if (!this.isRunning()) {
                    return
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
            }
        } catch (e: Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e)
        }
    }

    public override fun threadInit() {
        try {
            val portion: Int = 60
            super.initApp(this.abeClientInformation!!)
            if (!this.isRunning()) {
                return
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return
                }
                val progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
                progressCanvas.addNormalPortion(this.portion, "Main Processors")
                this.setWait(this.WAIT)
                this.loadState()
                val list: BasicArrayList = BasicArrayListD()
                val features: Features = Features.getInstance()
                val gameFeatureFactory: GameFeatureFactory = GameFeatureFactory.getInstance()
                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer())
                }
                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add(OptimizedGameInputLayerProcessorForCollidableLayer())
                }
                if (features.isFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)) {
                    list.add(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer())
                }
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(OptimizedTickableLayerProcessor())
                }
                this.gameLayerManager.setLayerProcessorList(list)
                progressCanvas.addNormalPortion(this.portion, "Initializing Game")
            }
            this.buildGameInit(false)
        } catch (e: Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e)
        }
    }

    public override fun buildGameInit(isProgress: Boolean) {
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel())
        val progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
        var portion: Int = 30
        if (isProgress && this.isMainCanvas()) {
            progressCanvas.start()
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        }
        PrimaryPlayerQueueFactory.getInstance().clear()
        SecondaryPlayerQueueFactory.getInstance().clear()
        this.gameLayerManager.cleanup()
        if (!this.isRunning()) {
            return
        }
        progressCanvas.addNormalPortion(this.portion, "Building Game Level")
        progressCanvas.addNormalPortion(this.portion, "Set Background")
        if (!this.isRunning()) {
            return
        }
        this.gameLayerManager.append(PlayerGameInputGameLayer(0))
        progressCanvas.addNormalPortion(this.portion, "Ending Custom Build")
        if (this.gameLayerManager.getGameInfo().getGameType() !== GameTypeFactory.getInstance().BOT) {
        }
        super.buildGame(this.portion)
        this.getStartIntermissionInterface().setEnabled(true)
        this.getEndLevelIntermissionInterface().setEnabled(false)
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE)
    }

    public override fun setGameState(gameState: GameState) {
        super.setGameState(gameState)
        val intermissionFactory: IntermissionFactory = IntermissionFactory.getInstance()
        if (this.getGameState() === this.gameStateFactory.PLAYING_GAME_STATE) {
            this.setMainStateProcessor(this.getProcessGameProcessor())
        } else if (this.getGameState() === intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() === intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() === intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) {
        } else {
            this.setMainStateProcessor(this.getProcessGameProcessor())
        }
    }

    private val gamePerformanceInitUpdatePaintable: GamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable()

    private val gyroOrientationSensor: AllBinaryOrientationSensor? = GyroSensorFactory.getInstance()

    private val accelerometerOrientationSensor: AllBinaryOrientationSensor? = AccelerometerSensorFactory.getInstance()

    public override fun draw(graphics: Graphics) {
        this.clear(graphics)
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor())
        this.gameLayerManager.paint(graphics, 0, 0)
        this.nonBotPaintable.paint(graphics)
        this.gameSpecificPaintable.paint(graphics)
        this.gamePerformanceInitUpdatePaintable.paint(graphics)
        this.touchPaintable.paint(graphics)
        this.screenCapture.saveFrame()
        val halfHeight: Int = GameTickDisplayInfoSingleton.getInstance().getLastHalfHeight()
        graphics.drawString(this.gyroOrientationSensor!!.toString(), 0, halfHeight + 30 + 60, 0)
        graphics.drawString(this.accelerometerOrientationSensor!!.toString(), 0, halfHeight + 30 + 75, 0)
        this.getTouchPaintableP().paint(graphics)
    }

    private var playerTimeDelayHelper: TimeDelayHelper? = TimeDelayHelper(2000)

    private val primaryPlayerQueue: PlayerQueue? = PrimaryPlayerQueueFactory.getInstance()

    private val secondaryPlayerQueue: PlayerQueue? = SecondaryPlayerQueueFactory.getInstance()

    private val features: Features? = Features.getInstance()

    private val soundGameFeature: GameFeature? = GameFeatureFactory.getInstance().SOUND

    public override fun processGame() {
        if (this.playerTimeDelayHelper!!.isTimeTNT()) {
            if (this.features!!.isFeature(this.soundGameFeature!!)) {
            }
        }
        super.processGame()
        this.gamePerformanceInitUpdatePaintable.update()
    }

}


