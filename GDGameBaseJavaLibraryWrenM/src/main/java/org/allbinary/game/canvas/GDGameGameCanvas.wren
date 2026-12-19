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

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" for AllBinaryGameCanvas

class GDGameGameCanvas is AllBinaryGameCanvas {
  javaClassName { "org.allbinary.game.canvas.GDGameGameCanvas" }

  WAIT { _WAIT }
  WAIT=(value) { _WAIT = value }
  portion { _portion }
  portion=(value) { _portion = value }
  abeClientInformation { _abeClientInformation }
  abeClientInformation=(value) { _abeClientInformation = value }
  gamePerformanceInitUpdatePaintable { _gamePerformanceInitUpdatePaintable }
  gamePerformanceInitUpdatePaintable=(value) { _gamePerformanceInitUpdatePaintable = value }
  gyroOrientationSensor { _gyroOrientationSensor }
  gyroOrientationSensor=(value) { _gyroOrientationSensor = value }
  accelerometerOrientationSensor { _accelerometerOrientationSensor }
  accelerometerOrientationSensor=(value) { _accelerometerOrientationSensor = value }
  playerTimeDelayHelper { _playerTimeDelayHelper }
  playerTimeDelayHelper=(value) { _playerTimeDelayHelper = value }
  primaryPlayerQueue { _primaryPlayerQueue }
  primaryPlayerQueue=(value) { _primaryPlayerQueue = value }
  secondaryPlayerQueue { _secondaryPlayerQueue }
  secondaryPlayerQueue=(value) { _secondaryPlayerQueue = value }
  features { _features }
  features=(value) { _features = value }
  soundGameFeature { _soundGameFeature }
  soundGameFeature=(value) { _soundGameFeature = value }

  initZeroes_GDGameGameCanvas() {
    _WAIT = 0
    _portion = 0
    _abeClientInformation = null
    _gamePerformanceInitUpdatePaintable = null
    _gyroOrientationSensor = null
    _accelerometerOrientationSensor = null
    _playerTimeDelayHelper = null
    _primaryPlayerQueue = null
    _secondaryPlayerQueue = null
    _features = null
    _soundGameFeature = null
  }
  initFields_GDGameGameCanvas() {
        _WAIT = GameSpeed.getInstance().getDelay()
        _portion = 4
        
        _gamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable.new()
        _gyroOrientationSensor = GyroSensorFactory.getInstance()
        _accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance()
        _playerTimeDelayHelper = TimeDelayHelper.new(2000)
        _primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance()
        _secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance()
        _features = Features.getInstance()
        _soundGameFeature = GameFeatureFactory.getInstance().SOUND
  }
    
    construct new(abeClientInformation, commandListener, allBinaryGameLayerManager) {
    initZeroes_GDGameGameCanvas()
        super(commandListener, allBinaryGameLayerManager, BasicHighScoresFactory.new(abeClientInformation, GDGameSoftwareInfo.getInstance()), GDGameStaticInitializerFactory.new(), false)
        initFields_GDGameGameCanvas()
        _abeClientInformation = abeClientInformation
    }
    

    initSpecialPaint() {
        super.initSpecialPaint()
        
        this.setStartIntermissionPaintable(GDGameGameCanvas_GDStartIntermissionPaintable.new(this))
    }
    

    mediaInit() {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
    }
    

    updateTouch() {
        var gameInfo = this.gameLayerManager.getGameInfo()
        if ((gameInfo.getGameType() != GameTypeFactory.getInstance().BOT)) {
            var nextTouchInputFactory = GDGameTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor())
            if (Features.getInstance().isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
                if (((gameInfo.getCurrentLevel() - this.getStartLevel()) >= 1)) {
                    nextTouchInputFactory = GDGameNeededTouchButtonsBuilder.getInstance(this.getSensorGameUpdateProcessor())
                }
            }
            this.updateCurrentTouchInputFactory(nextTouchInputFactory)
        }
    }
    

    initConfigurable(abeClientInformation) {
        var jerror0 = Fiber.new {
            var progressCanvas = ProgressCanvasFactory.getInstance()
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation)
                progressCanvas.addNormalPortion(_portion, "Group Manager")
                GroupLayerManagerListener.getInstance().init(3)
                AllBinaryVibration.init()
                ChangedGameFeatureListener.getInstance().setChanged(false)
                if (!this.isRunning()) {
                    return JR.methodReturn(null)
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
            }
        }.try()
        if (jerror0 != null && !JR.isMethodReturn(jerror0)) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e)
        }
        if (JR.isMethodReturn(jerror0)) return jerror0.value
    }
    

    threadInit() {
        var jerror1 = Fiber.new {
            var portion = 60
            super.initApp(_abeClientInformation)
            if (!this.isRunning()) {
                return JR.methodReturn(null)
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return JR.methodReturn(null)
                }
                var progressCanvas = ProgressCanvasFactory.getInstance()
                progressCanvas.addNormalPortion(_portion, "Main Processors")
                this.setWait(_WAIT)
                this.loadState()
                var list = BasicArrayListD.new()
                var features = Features.getInstance()
                var gameFeatureFactory = GameFeatureFactory.getInstance()
                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.new())
                }
                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add(OptimizedGameInputLayerProcessorForCollidableLayer.new())
                }
                if (features.isFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)) {
                    list.add(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.new())
                }
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(OptimizedTickableLayerProcessor.new())
                }
                this.gameLayerManager.setLayerProcessorList(list)
                progressCanvas.addNormalPortion(_portion, "Initializing Game")
            }
            this.buildGameInit(false)
        }.try()
        if (jerror1 != null && !JR.isMethodReturn(jerror1)) {
            var e = JR.caught(jerror1)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e)
        }
        if (JR.isMethodReturn(jerror1)) return jerror1.value
    }
    

    buildGameInit(isProgress) {
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel())
        var progressCanvas = ProgressCanvasFactory.getInstance()
        var portion = 30
        if ((isProgress && this.isMainCanvas())) {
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
        progressCanvas.addNormalPortion(_portion, "Building Game Level")
        progressCanvas.addNormalPortion(_portion, "Set Background")
        if (!this.isRunning()) {
            return
        }
        this.gameLayerManager.append(PlayerGameInputGameLayer.new(0))
        progressCanvas.addNormalPortion(_portion, "Ending Custom Build")
        if ((this.gameLayerManager.getGameInfo().getGameType() != GameTypeFactory.getInstance().BOT)) {
        }
        super.buildGame(_portion)
        this.getStartIntermissionInterface().setEnabled(true)
        this.getEndLevelIntermissionInterface().setEnabled(false)
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE)
    }
    

    setGameState(gameState) {
        super.setGameState(gameState)
        var intermissionFactory = IntermissionFactory.getInstance()
        if ((this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE)) {
            this.setMainStateProcessor(this.getProcessGameProcessor())
        } else if ((((this.getGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE) || (this.getGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE)) || (this.getGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE))) {
        } else {
            this.setMainStateProcessor(this.getProcessGameProcessor())
        }
    }
    

    draw(graphics) {
        this.clear(graphics)
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor())
        this.gameLayerManager.paint(graphics, 0, 0)
        this.nonBotPaintable.paint(graphics)
        this.gameSpecificPaintable.paint(graphics)
        _gamePerformanceInitUpdatePaintable.paint(graphics)
        this.touchPaintable.paint(graphics)
        this.screenCapture.saveFrame()
        var halfHeight = GameTickDisplayInfoSingleton.getInstance().getLastHalfHeight()
        graphics.drawString(JR.objectString(_gyroOrientationSensor), 0, JR.i32(JR.i32(halfHeight + 30) + 60), 0)
        graphics.drawString(JR.objectString(_accelerometerOrientationSensor), 0, JR.i32(JR.i32(halfHeight + 30) + 75), 0)
        this.getTouchPaintableP().paint(graphics)
    }
    

    processGame() {
        if (_playerTimeDelayHelper.isTimeTNT()) {
            if (_features.isFeature(_soundGameFeature)) {
            }
        }
        super.processGame()
        _gamePerformanceInitUpdatePaintable.update()
    }
}

import "../../../../javax/microedition/lcdui/Font" for Font
import "../../../../org/allbinary/game/init/GDGameStaticInitializerFactory" for GDGameStaticInitializerFactory
import "../../../../org/allbinary/input/accelerometer/AccelerometerSensorFactory" for AccelerometerSensorFactory
import "../../../../org/allbinary/input/gyro/GyroSensorFactory" for GyroSensorFactory
import "../../../../org/allbinary/media/audio/GDGameSoundsFactory" for GDGameSoundsFactory
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer" for OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
import "../../../../org/allbinary/game/GameTypeFactory" for GameTypeFactory
import "../../../../org/allbinary/game/IntermissionFactory" for IntermissionFactory
import "../../../../org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer" for OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
import "../../../../org/allbinary/game/configuration/GameSpeed" for GameSpeed
import "../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" for ChangedGameFeatureListener
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "../../../../org/allbinary/game/configuration/feature/TouchFeatureFactory" for TouchFeatureFactory
import "../../../../org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable" for GamePerformanceInitUpdatePaintable
import "../../../../org/allbinary/game/displayable/canvas/StartIntermissionPaintable" for StartIntermissionPaintable
import "../../../../org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer" for OptimizedGameInputLayerProcessorForCollidableLayer
import "../../../../org/allbinary/game/layer/PlayerGameInputGameLayer" for PlayerGameInputGameLayer
import "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" for GroupLayerManagerListener
import "../../../../org/allbinary/game/score/BasicHighScoresFactory" for BasicHighScoresFactory
import "../../../../org/allbinary/game/tick/OptimizedTickableLayerProcessor" for OptimizedTickableLayerProcessor
import "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" for MyCommandsFactory
import "../../../../org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder" for GDGameNeededTouchButtonsBuilder
import "../../../../org/allbinary/input/motion/button/GDGameTouchButtonsBuilder" for GDGameTouchButtonsBuilder
import "../../../../org/allbinary/media/AllBinaryVibration" for AllBinaryVibration
import "../../../../org/allbinary/media/audio/AllBinaryMediaManager" for AllBinaryMediaManager
import "../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory" for PrimaryPlayerQueueFactory
import "../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" for SecondaryPlayerQueueFactory
import "../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "./GDGameSoftwareInfo" for GDGameSoftwareInfo

class GDGameGameCanvas_GDStartIntermissionPaintable is StartIntermissionPaintable {
  javaClassName { "org.allbinary.game.canvas.GDGameGameCanvas_GDStartIntermissionPaintable" }


  initZeroes_GDGameGameCanvas_GDStartIntermissionPaintable() {
  }
  initFields_GDGameGameCanvas_GDStartIntermissionPaintable() {
  }
            
            construct new(combatGameCanvas) {
    initZeroes_GDGameGameCanvas_GDStartIntermissionPaintable()
                super(combatGameCanvas, [StringUtil.getInstance().EMPTY_STRING], BasicColorFactory.getInstance().RED, Font.getDefaultFont())
                this.lineYOffsetArray = [0]
            }
}

