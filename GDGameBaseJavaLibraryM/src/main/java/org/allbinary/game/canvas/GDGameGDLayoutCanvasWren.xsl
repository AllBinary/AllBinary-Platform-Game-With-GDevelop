<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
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

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/game/combat/canvas/CombatGameCanvas" for CombatGameCanvas

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas is CombatGameCanvas {
  javaClassName { "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas" }

  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
  smallBasicColorCacheFactory { _smallBasicColorCacheFactory }
  smallBasicColorCacheFactory=(value) { _smallBasicColorCacheFactory = value }
  imageCache { _imageCache }
  imageCache=(value) { _imageCache = value }
  GD_LAYOUT_COLOR { _GD_LAYOUT_COLOR }
  GD_LAYOUT_COLOR=(value) { _GD_LAYOUT_COLOR = value }
  WAIT { _WAIT }
  WAIT=(value) { _WAIT = value }
  portion { _portion }
  portion=(value) { _portion = value }
  gdResources { _gdResources }
  gdResources=(value) { _gdResources = value }
  gdNodeStatsFactory { _gdNodeStatsFactory }
  gdNodeStatsFactory=(value) { _gdNodeStatsFactory = value }
  stringBuilder { _stringBuilder }
  stringBuilder=(value) { _stringBuilder = value }
  specialAnimation { _specialAnimation }
  specialAnimation=(value) { _specialAnimation = value }
  tileLayerPaintable { _tileLayerPaintable }
  tileLayerPaintable=(value) { _tileLayerPaintable = value }
  gdGameInputProcessor { _gdGameInputProcessor }
  gdGameInputProcessor=(value) { _gdGameInputProcessor = value }
  downKeyEventHandler { _downKeyEventHandler }
  downKeyEventHandler=(value) { _downKeyEventHandler = value }
  upKeyEventHandler { _upKeyEventHandler }
  upKeyEventHandler=(value) { _upKeyEventHandler = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  musicManager { _musicManager }
  musicManager=(value) { _musicManager = value }
  abeClientInformation { _abeClientInformation }
  abeClientInformation=(value) { _abeClientInformation = value }
  initGameProcessor { _initGameProcessor }
  initGameProcessor=(value) { _initGameProcessor = value }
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

  initZeroes_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas() {
    _basicColorUtil = null
    _smallBasicColorCacheFactory = null
    _imageCache = null
    _GD_LAYOUT_COLOR = null
    _WAIT = 0
    _portion = 0
    _gdResources = null
    _gdNodeStatsFactory = null
    _stringBuilder = null
    _specialAnimation = null
    _tileLayerPaintable = null
    _gdGameInputProcessor = null
    _downKeyEventHandler = null
    _upKeyEventHandler = null
    _smallIntegerSingletonFactory = null
    _musicManager = null
    _abeClientInformation = null
    _initGameProcessor = null
    _gamePerformanceInitUpdatePaintable = null
    _gyroOrientationSensor = null
    _accelerometerOrientationSensor = null
    _playerTimeDelayHelper = null
    _primaryPlayerQueue = null
    _secondaryPlayerQueue = null
    _features = null
    _soundGameFeature = null
  }
  initFields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas() {
        _basicColorUtil = BasicColorUtil.getInstance()
        _smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        _imageCache = ImageCacheFactory.getInstance()
</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>        _GD_LAYOUT_COLOR = "GDLayout1Color"
        _WAIT = GameSpeed.getInstance().getDelay()
        _portion = 4
        _gdResources = GDResources.getInstance()
        _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
        _stringBuilder = StringMaker.new()
        _specialAnimation = SpecialAnimation.getInstance()
        _tileLayerPaintable = NullPaintable.getInstance()
        _gdGameInputProcessor = GDGameInputProcessor.new()
        _downKeyEventHandler = DownKeyEventHandler.getInstance()
        _upKeyEventHandler = UpKeyEventHandler.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        
        
        _initGameProcessor = InitGameProcessor.new(this)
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
    initZeroes_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas()
        super(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), GDGameStaticInitializerFactory.new(), false)
        initFields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas()
        _gdResources.currentLayoutRequiredTotal = 0
        _abeClientInformation = abeClientInformation
        _musicManager = MusicManagerFactory.createMusicManager(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.getInstance().soundList)
        this.cleanupGame()
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance())
        var backgroundBasicColor = _smallBasicColorCacheFactory.getAndOrCreate(_basicColorUtil.getARGB(255, 99, 99, 99))
        var foregroundBasicColor = _smallBasicColorCacheFactory.getAndOrCreate(_basicColorUtil.getARGB(255, (255 - backgroundBasicColor.red), (255 - backgroundBasicColor.green), (255 - backgroundBasicColor.blue)))
        this.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor)
        this.gameLayerManager.setForegroundBasicColor(foregroundBasicColor)
    }
    

    getInGameMenuBehavior() {
        return BaseMenuBehavior.getInstance()
    }
    

    setProcessGameProcessorInit() {
        if (ProgressCanvasFactory.getInstance().isInGame()) {
            this.setProcessGameProcessor(GameProcessor.new(this))
            if ((this.getMainStateProcessor() == _initGameProcessor)) {
                if ((this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE)) {
                    this.setMainStateProcessor(this.getProcessGameProcessor())
                }
            }
        } else {
            this.setProcessGameProcessor(_initGameProcessor)
        }
    }
    

    setPlayingGameState() {
        this.setWait(_WAIT)
        this.setGameSpecificPaintableP(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon_setPlayingGameState_1.new())
    }
    

    open() {
        super.open()
        _specialAnimation.open()
    }
    

    close() {
        super.close()
        _specialAnimation.close()
    }
    

    initSpecialPaint() {
        super.initSpecialPaint()
        GameNotificationEventHandler.getInstance().enabled = false
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance())
    }
    

    mediaInit() {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
    }
    

    updateTouch() {
        var gameInfo = this.gameLayerManager.getGameInfo()
    }
    

    initConfigurable(abeClientInformation) {
        var jerror0 = Fiber.new {
            var progressCanvas = ProgressCanvasFactory.getInstance()
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation)
                AllBinaryVibration.init()
                super.initConfigurablePortion(_portion)
                ChangedGameFeatureListener.getInstance().setChanged(false)
                if (!this.isRunning()) {
                    return JR.methodReturn(null)
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
            }
        }.try()
        if (jerror0 != null &amp;&amp; !JR.isMethodReturn(jerror0)) {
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
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(OptimizedTickableLayerProcessor.new())
                }
                this.gameLayerManager.setLayerProcessorList(list)
                progressCanvas.addNormalPortion(_portion, "Initializing Game")
            }
            this.addPlayerGameInput(_gdGameInputProcessor.getPlayerGameInput())
            this.buildGame(false)
            FullScreenUtil.getInstance().initOnRun(this, this.getCustomCommandListener())
        }.try()
        if (jerror1 != null &amp;&amp; !JR.isMethodReturn(jerror1)) {
            var e = JR.caught(jerror1)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e)
        }
        if (JR.isMethodReturn(jerror1)) return jerror1.value
    }
    

    buildGame(isProgress) {
        _specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance(this, this.gameLayerManager)
        this.setPlayingGameState()
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel())
        var progressCanvas = ProgressCanvasFactory.getInstance()
        var portion = 30
        if ((isProgress &amp;&amp; this.isMainCanvas())) {
            progressCanvas.start()
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        }
        PrimaryPlayerQueueFactory.getInstance().clear()
        SecondaryPlayerQueueFactory.getInstance().clear()
        if (!this.isRunning()) {
            return
        }
        progressCanvas.addNormalPortion(_portion, "Building Game Level")
        var layerManager = this.getLayerManager()
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.new(layerManager).build()
        progressCanvas.addNormalPortion(_portion, "Set Background")
        if (!this.isRunning()) {
            return
        }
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
        _tileLayerPaintable.paint(graphics)
        this.gameLayerManager.paint(graphics, 0, 0)
        this.nonBotPaintable.paint(graphics)
        this.gameSpecificPaintable.paint(graphics)
        this.touchPaintable.paint(graphics)
        this.screenCapture.saveFrame()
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
    

    processPlayingGame() {
        _gdNodeStatsFactory.reset()
        _musicManager.process()
        _gdGameInputProcessor.process(this.gameLayerManager, _specialAnimation)
        super.processPlayingGame()
        _specialAnimation.process()
        _gdNodeStatsFactory.log(_stringBuilder, this)
    }
    

    nextSong(nextSongSound, leftVolume, rightVolume) {
        _musicManager.nextSong(nextSongSound, leftVolume, rightVolume)
    }
    

    endGameThread() {
        super.endGameThread()
        _musicManager.stop()
    }
    

    addCommands() {
        var gdGameCommandFactory = GDGameCommandFactory.getInstance()
        var gameCommandsFactory = GameCommandsFactory.getInstance()
        var myCommandsFactory = MyCommandsFactory.getInstance()
        if ((DebugFactory.getInstance() != NoDebug.getInstance())) {
            this.addCommand(gameCommandsFactory.START_TRACE)
        }
        this.addCommand(gameCommandsFactory.RESTART_COMMAND)
        this.addCommand(myCommandsFactory.PAUSE_COMMAND)
        this.addCommand(gameCommandsFactory.QUIT_COMMAND)
    }
    

    handleRawKey(keyCode, deviceId, repeated) {
    }
    

    addKeyInputListener(playerGameInput) {
        super.addKeyInputListener(playerGameInput)
        _downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
        _upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
    }
    

    removeAllGameKeyInputListenersOnBuild() {
    }
    

    removeKeyInputListener(playerGameInput) {
        super.removeKeyInputListener(playerGameInput)
        _downKeyEventHandler.removeListener(playerGameInput)
        _upKeyEventHandler.removeListener(playerGameInput)
    }
    

    setRunning(running) {
        super.setRunning(running)
        var jerror2 = Fiber.new {
            var features = Features.getInstance()
            if ((((features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) || J2MEUtil.isHTML())) &amp;&amp; !running)) {
                var currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory.clearRunnable()
                this.end()
            }
        }.try()
        if (jerror2 != null) {
            var e = JR.caught(jerror2)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, CombatGameCanvas.SET_RUNNING, e)
        }
    }
    

    end2() {
    }
    

    end() {
        var jerror3 = Fiber.new {
            super.end()
            _musicManager.stop()
            this.cleanupManager()
            _specialAnimation.reset()
            GDGameGlobals.getInstance().reset()
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END)
        }.try()
        if (jerror3 != null) {
            var e = JR.caught(jerror3)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e)
        }
    }
}

import "../../../../org/allbinary/J2MEUtil" for J2MEUtil
import "../../../../org/allbinary/game/init/GDGameStaticInitializerFactory" for GDGameStaticInitializerFactory
import "../../../../org/allbinary/game/level/GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder" for GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
import "../../../../org/allbinary/input/accelerometer/AccelerometerSensorFactory" for AccelerometerSensorFactory
import "../../../../org/allbinary/input/gyro/GyroSensorFactory" for GyroSensorFactory
import "../../../../org/allbinary/media/audio/GDGameSoundsFactory" for GDGameSoundsFactory
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer" for OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation
import "../../../../org/allbinary/game/GameTypeFactory" for GameTypeFactory
import "../../../../org/allbinary/game/IntermissionFactory" for IntermissionFactory
import "../../../../org/allbinary/canvas/FullScreenUtil" for FullScreenUtil
import "../../../../org/allbinary/debug/DebugFactory" for DebugFactory
import "../../../../org/allbinary/debug/NoDebug" for NoDebug
import "../../../../org/allbinary/game/GDGameCommandFactory" for GDGameCommandFactory
import "../../../../org/allbinary/game/configuration/GameSpeed" for GameSpeed
import "../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" for ChangedGameFeatureListener
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "../../../../org/allbinary/game/commands/GameCommandsFactory" for GameCommandsFactory
import "../../../../org/allbinary/game/displayable/canvas/BaseMenuBehavior" for BaseMenuBehavior
import "../../../../org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable" for GamePerformanceInitUpdatePaintable
import "../../../../org/allbinary/game/input/event/DownKeyEventHandler" for DownKeyEventHandler
import "../../../../org/allbinary/game/input/event/UpKeyEventHandler" for UpKeyEventHandler
import "../../../../org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer" for OptimizedGameInputLayerProcessorForCollidableLayer
import "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" for GroupLayerManagerListener
import "../../../../org/allbinary/game/layout/GDNodeStatsFactory" for GDNodeStatsFactory
import "../../../../org/allbinary/game/gd/resource/GDResources" for GDResources
import "../../../../org/allbinary/game/score/NoHighScoresFactory" for NoHighScoresFactory
import "../../../../org/allbinary/game/tick/OptimizedTickableLayerProcessor" for OptimizedTickableLayerProcessor
import "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" for MyCommandsFactory
import "../../../../org/allbinary/media/audio/music/MusicManagerFactory" for MusicManagerFactory
import "../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" for GameNotificationEventHandler
import "../../../../org/allbinary/graphics/opengles/CurrentDisplayableFactory" for CurrentDisplayableFactory
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable" for NullInitUpdatePaintable
import "../../../../org/allbinary/graphics/paint/Paintable" for Paintable
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/layer/event/LayerManagerEventHandler" for LayerManagerEventHandler
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/media/AllBinaryVibration" for AllBinaryVibration
import "../../../../org/allbinary/media/audio/AllBinaryMediaManager" for AllBinaryMediaManager
import "../../../../org/allbinary/game/displayable/canvas/GameProcessor" for GameProcessor
import "../../../../org/allbinary/game/displayable/canvas/InitGameProcessor" for InitGameProcessor
import "../../../../org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory" for GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory
import "../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory" for PrimaryPlayerQueueFactory
import "../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" for SecondaryPlayerQueueFactory
import "../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "./GDGameInputProcessor" for GDGameInputProcessor
import "./GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation" for GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation
import "./GDGameGlobals" for GDGameGlobals

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon_setPlayingGameState_1 is Paintable {
  javaClassName { "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon_setPlayingGameState_1" }

  specialAnimation { _specialAnimation }
  specialAnimation=(value) { _specialAnimation = value }

  initZeroes_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_An64ameState_1() {
    _specialAnimation = null
  }
  initFields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_An64ameState_1() {
            
  }
        
        construct new() {
    initZeroes_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_An64ameState_1()
            super()
            initFields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_An64ameState_1()
</xsl:text></xsl:when><xsl:otherwise><xsl:text>        _GD_LAYOUT_COLOR = "GDLayout2Color"
        _WAIT = GameSpeed.getInstance().getDelay()
        _portion = 4
        _gdResources = GDResources.getInstance()
        _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
        _stringBuilder = StringMaker.new()
        _specialAnimation = SpecialAnimation.getInstance()
        _tileLayerPaintable = NullPaintable.getInstance()
        _gdGameInputProcessor = GDGameInputProcessor.new()
        _downKeyEventHandler = DownKeyEventHandler.getInstance()
        _upKeyEventHandler = UpKeyEventHandler.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        
        
        _initGameProcessor = InitGameProcessor.new(this)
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
    initZeroes_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas()
        super(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), GDGameStaticInitializerFactory.new(), false)
        initFields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas()
        _imageCache.initProgress()
        var resourceStringArray = _gdResources.resourceStringArray
        _gdResources.currentLayoutRequiredTotal = resourceStringArray.count
        _abeClientInformation = abeClientInformation
        _musicManager = MusicManagerFactory.createMusicManager(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.getInstance().soundList)
        this.cleanupGame()
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance())
        var backgroundBasicColor = _smallBasicColorCacheFactory.getAndOrCreate(_basicColorUtil.getARGB(255, 209, 209, 209))
        var foregroundBasicColor = _smallBasicColorCacheFactory.getAndOrCreate(_basicColorUtil.getARGB(255, (255 - backgroundBasicColor.red), (255 - backgroundBasicColor.green), (255 - backgroundBasicColor.blue)))
        this.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor)
        this.gameLayerManager.setForegroundBasicColor(foregroundBasicColor)
    }
    

    getInGameMenuBehavior() {
        return BaseMenuBehavior.getInstance()
    }
    

    setProcessGameProcessorInit() {
        if (ProgressCanvasFactory.getInstance().isInGame()) {
            this.setProcessGameProcessor(GameProcessor.new(this))
            if ((this.getMainStateProcessor() == _initGameProcessor)) {
                if ((this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE)) {
                    this.setMainStateProcessor(this.getProcessGameProcessor())
                }
            }
        } else {
            this.setProcessGameProcessor(_initGameProcessor)
        }
    }
    

    setPlayingGameState() {
        this.setWait(_WAIT)
        this.setGameSpecificPaintableP(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon_setPlayingGameState_1.new())
    }
    

    open() {
        super.open()
        _specialAnimation.open()
    }
    

    close() {
        super.close()
        _specialAnimation.close()
    }
    

    initSpecialPaint() {
        super.initSpecialPaint()
        GameNotificationEventHandler.getInstance().enabled = false
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance())
    }
    

    mediaInit() {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
    }
    

    updateTouch() {
        var gameInfo = this.gameLayerManager.getGameInfo()
    }
    

    initConfigurable(abeClientInformation) {
        var jerror0 = Fiber.new {
            var progressCanvas = ProgressCanvasFactory.getInstance()
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation)
                AllBinaryVibration.init()
                super.initConfigurablePortion(_portion)
                ChangedGameFeatureListener.getInstance().setChanged(false)
                if (!this.isRunning()) {
                    return JR.methodReturn(null)
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
            }
        }.try()
        if (jerror0 != null &amp;&amp; !JR.isMethodReturn(jerror0)) {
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
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(OptimizedTickableLayerProcessor.new())
                }
                this.gameLayerManager.setLayerProcessorList(list)
                progressCanvas.addNormalPortion(_portion, "Initializing Game")
            }
            this.addPlayerGameInput(_gdGameInputProcessor.getPlayerGameInput())
            this.buildGame(false)
        }.try()
        if (jerror1 != null &amp;&amp; !JR.isMethodReturn(jerror1)) {
            var e = JR.caught(jerror1)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e)
        }
        if (JR.isMethodReturn(jerror1)) return jerror1.value
    }
    

    buildGame(isProgress) {
        _specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance(this, this.gameLayerManager)
        this.setPlayingGameState()
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel())
        var progressCanvas = ProgressCanvasFactory.getInstance()
        var portion = 30
        if ((isProgress &amp;&amp; this.isMainCanvas())) {
            progressCanvas.start()
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        }
        PrimaryPlayerQueueFactory.getInstance().clear()
        SecondaryPlayerQueueFactory.getInstance().clear()
        if (!this.isRunning()) {
            return
        }
        progressCanvas.addNormalPortion(_portion, "Building Game Level")
        var layerManager = this.getLayerManager()
        GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.new(layerManager).build()
        progressCanvas.addNormalPortion(_portion, "Set Background")
        if (!this.isRunning()) {
            return
        }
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
        _tileLayerPaintable.paint(graphics)
        this.gameLayerManager.paint(graphics, 0, 0)
        this.nonBotPaintable.paint(graphics)
        this.gameSpecificPaintable.paint(graphics)
        this.touchPaintable.paint(graphics)
        this.screenCapture.saveFrame()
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
    

    processPlayingGame() {
        _gdNodeStatsFactory.reset()
        _musicManager.process()
        _gdGameInputProcessor.process(this.gameLayerManager, _specialAnimation)
        super.processPlayingGame()
        _specialAnimation.process()
        _gdNodeStatsFactory.log(_stringBuilder, this)
    }
    

    nextSong(nextSongSound, leftVolume, rightVolume) {
        _musicManager.nextSong(nextSongSound, leftVolume, rightVolume)
    }
    

    endGameThread() {
        super.endGameThread()
        _musicManager.stop()
    }
    

    addCommands() {
        var gdGameCommandFactory = GDGameCommandFactory.getInstance()
        var gameCommandsFactory = GameCommandsFactory.getInstance()
        var myCommandsFactory = MyCommandsFactory.getInstance()
        if ((DebugFactory.getInstance() != NoDebug.getInstance())) {
            this.addCommand(gameCommandsFactory.START_TRACE)
        }
        this.addCommand(gameCommandsFactory.RESTART_COMMAND)
        this.addCommand(myCommandsFactory.PAUSE_COMMAND)
        this.addCommand(gameCommandsFactory.QUIT_COMMAND)
    }
    

    handleRawKey(keyCode, deviceId, repeated) {
    }
    

    addKeyInputListener(playerGameInput) {
        super.addKeyInputListener(playerGameInput)
        _downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
        _upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
    }
    

    removeKeyInputListener(playerGameInput) {
        super.removeKeyInputListener(playerGameInput)
        _downKeyEventHandler.removeListener(playerGameInput)
        _upKeyEventHandler.removeListener(playerGameInput)
    }
    

    setRunning(running) {
        super.setRunning(running)
        var jerror2 = Fiber.new {
            var features = Features.getInstance()
            if ((((features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) || J2MEUtil.isHTML())) &amp;&amp; !running)) {
                var currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory.clearRunnable()
                this.end()
            }
        }.try()
        if (jerror2 != null) {
            var e = JR.caught(jerror2)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, CombatGameCanvas.SET_RUNNING, e)
        }
    }
    

    end2() {
    }
    

    end() {
        var jerror3 = Fiber.new {
            super.end()
            _musicManager.stop()
            this.cleanupManager()
            _specialAnimation.reset()
            GDGameGlobals.getInstance().reset()
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END)
        }.try()
        if (jerror3 != null) {
            var e = JR.caught(jerror3)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e)
        }
    }
}

import "../../../../org/allbinary/J2MEUtil" for J2MEUtil
import "../../../../org/allbinary/game/init/GDGameStaticInitializerFactory" for GDGameStaticInitializerFactory
import "../../../../org/allbinary/game/level/GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder" for GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
import "../../../../org/allbinary/input/accelerometer/AccelerometerSensorFactory" for AccelerometerSensorFactory
import "../../../../org/allbinary/input/gyro/GyroSensorFactory" for GyroSensorFactory
import "../../../../org/allbinary/media/audio/GDGameSoundsFactory" for GDGameSoundsFactory
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer" for OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation
import "../../../../org/allbinary/game/GameTypeFactory" for GameTypeFactory
import "../../../../org/allbinary/game/IntermissionFactory" for IntermissionFactory
import "../../../../org/allbinary/debug/DebugFactory" for DebugFactory
import "../../../../org/allbinary/debug/NoDebug" for NoDebug
import "../../../../org/allbinary/game/GDGameCommandFactory" for GDGameCommandFactory
import "../../../../org/allbinary/game/configuration/GameSpeed" for GameSpeed
import "../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" for ChangedGameFeatureListener
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "../../../../org/allbinary/game/commands/GameCommandsFactory" for GameCommandsFactory
import "../../../../org/allbinary/game/displayable/canvas/BaseMenuBehavior" for BaseMenuBehavior
import "../../../../org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable" for GamePerformanceInitUpdatePaintable
import "../../../../org/allbinary/game/input/event/DownKeyEventHandler" for DownKeyEventHandler
import "../../../../org/allbinary/game/input/event/UpKeyEventHandler" for UpKeyEventHandler
import "../../../../org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer" for OptimizedGameInputLayerProcessorForCollidableLayer
import "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" for GroupLayerManagerListener
import "../../../../org/allbinary/game/layout/GDNodeStatsFactory" for GDNodeStatsFactory
import "../../../../org/allbinary/game/gd/resource/GDResources" for GDResources
import "../../../../org/allbinary/game/score/NoHighScoresFactory" for NoHighScoresFactory
import "../../../../org/allbinary/game/tick/OptimizedTickableLayerProcessor" for OptimizedTickableLayerProcessor
import "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" for MyCommandsFactory
import "../../../../org/allbinary/media/audio/music/MusicManagerFactory" for MusicManagerFactory
import "../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" for GameNotificationEventHandler
import "../../../../org/allbinary/graphics/opengles/CurrentDisplayableFactory" for CurrentDisplayableFactory
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable" for NullInitUpdatePaintable
import "../../../../org/allbinary/graphics/paint/Paintable" for Paintable
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/layer/event/LayerManagerEventHandler" for LayerManagerEventHandler
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/media/AllBinaryVibration" for AllBinaryVibration
import "../../../../org/allbinary/media/audio/AllBinaryMediaManager" for AllBinaryMediaManager
import "../../../../org/allbinary/game/displayable/canvas/GameProcessor" for GameProcessor
import "../../../../org/allbinary/game/displayable/canvas/InitGameProcessor" for InitGameProcessor
import "../../../../org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory" for GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory
import "../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory" for PrimaryPlayerQueueFactory
import "../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" for SecondaryPlayerQueueFactory
import "../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "./GDGameInputProcessor" for GDGameInputProcessor
import "./GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation" for GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation
import "./GDGameGlobals" for GDGameGlobals

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon_setPlayingGameState_1 is Paintable {
  javaClassName { "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon_setPlayingGameState_1" }

  specialAnimation { _specialAnimation }
  specialAnimation=(value) { _specialAnimation = value }

  initZeroes_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon62ameState_1() {
    _specialAnimation = null
  }
  initFields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon62ameState_1() {
            
  }
        
        construct new() {
    initZeroes_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon62ameState_1()
            super()
            initFields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_Anon62ameState_1()
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>            _specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance()
        }
        

        paint(graphics) {
            _specialAnimation.paintXY(graphics, 0, 0)
        }
        

        paintThreed(graphics) {
            _specialAnimation.paintThreedXYZ(graphics, 0, 0, 0)
        }
}

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
