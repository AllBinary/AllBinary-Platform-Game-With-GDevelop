#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
import threading
from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
from org.allbinary.game.displayable.canvas.StartIntermissionPaintable import StartIntermissionPaintable


@java_inherited_overloads
class GDGameGameCanvas(AllBinaryGameCanvas):
    _lock = threading.RLock()
    def _java_defaults(self):
        vars(self).setdefault("WAIT", 0)
        vars(self).setdefault("portion", 0)
        vars(self).setdefault("abeClientInformation", None)
        vars(self).setdefault("gamePerformanceInitUpdatePaintable", None)
        vars(self).setdefault("gyroOrientationSensor", None)
        vars(self).setdefault("accelerometerOrientationSensor", None)
        vars(self).setdefault("playerTimeDelayHelper", None)
        vars(self).setdefault("primaryPlayerQueue_pGDGameGameCanvas", None)
        vars(self).setdefault("secondaryPlayerQueue_pGDGameGameCanvas", None)
        vars(self).setdefault("features", None)
        vars(self).setdefault("soundGameFeature", None)

    def _init_fields(self) -> None:
        from org.allbinary.input.accelerometer.AccelerometerSensorFactory import AccelerometerSensorFactory
        from org.allbinary.input.gyro.GyroSensorFactory import GyroSensorFactory
        from org.allbinary.game.configuration.GameSpeed import GameSpeed
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
        from org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable import GamePerformanceInitUpdatePaintable
        from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
        from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
        from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
        self.WAIT: int = GameSpeed.getInstance().getDelay()
        self.portion: int = 4
        if "abeClientInformation" not in vars(self): self.abeClientInformation: AbeClientInformationInterface = None
        self.gamePerformanceInitUpdatePaintable: GamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable()
        self.gyroOrientationSensor: AllBinaryOrientationSensor = GyroSensorFactory.getInstance()
        self.accelerometerOrientationSensor: AllBinaryOrientationSensor = AccelerometerSensorFactory.getInstance()
        self.playerTimeDelayHelper: TimeDelayHelper = TimeDelayHelper(2000)
        self.primaryPlayerQueue_pGDGameGameCanvas: PlayerQueue = PrimaryPlayerQueueFactory.getInstance()
        self.secondaryPlayerQueue_pGDGameGameCanvas: PlayerQueue = SecondaryPlayerQueueFactory.getInstance()
        self.features: Features = Features.getInstance()
        self.soundGameFeature: GameFeature = GameFeatureFactory.getInstance().SOUND
    

    def __init__(self, abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener, allBinaryGameLayerManager: AllBinaryGameLayerManager) -> None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
        from javax.microedition.lcdui.CommandListener import CommandListener
        from org.allbinary.game.init.GDGameStaticInitializerFactory import GDGameStaticInitializerFactory
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.score.BasicHighScoresFactory import BasicHighScoresFactory
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        super().__init__(commandListener, allBinaryGameLayerManager, BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance()), GDGameStaticInitializerFactory(), False)
        __class__._init_fields(self)
        self.abeClientInformation = abeClientInformation
    

    def initSpecialPaint(self) -> None:
        from javax.microedition.lcdui.Font import Font
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        java_super_call(super(), "initSpecialPaint")
        @java_inherited_overloads
        class GDStartIntermissionPaintable(StartIntermissionPaintable):
            _lock = threading.RLock()
            

            def __init__(self, combatGameCanvas: AllBinaryGameCanvas) -> None:
                from javax.microedition.lcdui.Font import Font
                from org.allbinary.logic.string.StringUtil import StringUtil
                from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
                super().__init__(combatGameCanvas, [StringUtil.getInstance().EMPTY_STRING], BasicColorFactory.getInstance().RED, Font.getDefaultFont())
                self.lineYOffsetArray = [0]
        self.setStartIntermissionPaintable(java_new_inner(self, GDStartIntermissionPaintable, self))
    

    # throws Exception
    def mediaInit(self) -> None:
        from org.allbinary.media.audio.GDGameSoundsFactory import GDGameSoundsFactory
        from org.allbinary.media.audio.AllBinaryMediaManager import AllBinaryMediaManager
        self.logUtil.putF(self.commonStrings.START, self, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
    

    # throws Exception
    def updateTouch(self) -> None:
        from org.allbinary.game.GameInfo import GameInfo
        from org.allbinary.game.GameTypeFactory import GameTypeFactory
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.TouchFeatureFactory import TouchFeatureFactory
        from org.allbinary.input.motion.button.BaseTouchInput import BaseTouchInput
        from org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder import GDGameNeededTouchButtonsBuilder
        from org.allbinary.input.motion.button.GDGameTouchButtonsBuilder import GDGameTouchButtonsBuilder
        gameInfo: GameInfo = self.gameLayerManager.getGameInfo()
        if gameInfo.getGameType() is not GameTypeFactory.getInstance().BOT:
            nextTouchInputFactory: BaseTouchInput = GDGameTouchButtonsBuilder.getInstance(self.getSensorGameUpdateProcessor())
            if Features.getInstance().isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS):
                if gameInfo.getCurrentLevel() - self.getStartLevel() >= 1:
                    nextTouchInputFactory = GDGameNeededTouchButtonsBuilder.getInstance(self.getSensorGameUpdateProcessor())
            self.updateCurrentTouchInputFactory(nextTouchInputFactory)
    

    # throws Exception
    def initConfigurable(self, abeClientInformation: AbeClientInformationInterface) -> None:
        with self._lock:
            return __class__.__dict__["_initConfigurable_unlocked"].__get__(self, __class__)(abeClientInformation)

    def _initConfigurable_unlocked(self, abeClientInformation: AbeClientInformationInterface) -> None:
        from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
        from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        from org.allbinary.media.AllBinaryVibration import AllBinaryVibration
        try:
            progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
            if java_predicate(ChangedGameFeatureListener.getInstance(), "isChanged"):
                java_super_call(super(), "initConfigurable", abeClientInformation)
                progressCanvas.addNormalPortion(self.portion, "Group Manager")
                GroupLayerManagerListener.getInstance().init(3)
                AllBinaryVibration.init()
                ChangedGameFeatureListener.getInstance().setChanged(False)
                if not (java_predicate(self, "isRunning")):
                    return
            else:
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "initConfigurable", e)
    

    # throws Exception
    def threadInit(self) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer import OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
        from org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer import OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
        from org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer import OptimizedGameInputLayerProcessorForCollidableLayer
        from org.allbinary.game.tick.OptimizedTickableLayerProcessor import OptimizedTickableLayerProcessor
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        try:
            portion: int = 60
            java_super_call(super(), "initApp", self.abeClientInformation)
            if not (java_predicate(self, "isRunning")):
                return
            if not (java_predicate(self, "isInitialized")):
                if not (java_predicate(self, "isRunning")):
                    return
                progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
                progressCanvas.addNormalPortion(self.portion, "Main Processors")
                self.setWait(self.WAIT)
                self.loadState()
                list_: BasicArrayList = BasicArrayListD()
                features: Features = Features.getInstance()
                gameFeatureFactory: GameFeatureFactory = GameFeatureFactory.getInstance()
                if features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR):
                    list_.add(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer())
                if features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR):
                    list_.add(OptimizedGameInputLayerProcessorForCollidableLayer())
                if features.isFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR):
                    list_.add(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer())
                if features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR):
                    list_.add(OptimizedTickableLayerProcessor())
                self.gameLayerManager.setLayerProcessorList(list_)
                progressCanvas.addNormalPortion(self.portion, "Initializing Game")
            self.buildGameInit(False)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "_init", e)
    

    # throws Exception
    def buildGameInit(self, isProgress: bool) -> None:
        from org.allbinary.game.GameTypeFactory import GameTypeFactory
        from org.allbinary.game.layer.PlayerGameInputGameLayer import PlayerGameInputGameLayer
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
        from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
        from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
        self.loadResources(self.gameLayerManager.getGameInfo().getCurrentLevel())
        progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
        portion: int = 30
        if isProgress and java_predicate(self, "isMainCanvas"):
            progressCanvas.start()
            self.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        PrimaryPlayerQueueFactory.getInstance().clear()
        SecondaryPlayerQueueFactory.getInstance().clear()
        self.gameLayerManager.cleanup()
        if not (java_predicate(self, "isRunning")):
            return
        progressCanvas.addNormalPortion(self.portion, "Building Game Level")
        progressCanvas.addNormalPortion(self.portion, "Set Background")
        if not (java_predicate(self, "isRunning")):
            return
        self.gameLayerManager.append(PlayerGameInputGameLayer(0))
        progressCanvas.addNormalPortion(self.portion, "Ending Custom Build")
        if self.gameLayerManager.getGameInfo().getGameType() is not GameTypeFactory.getInstance().BOT:
            pass
        java_super_call(super(), "buildGame", self.portion)
        self.getStartIntermissionInterface().setEnabled(True)
        self.getEndLevelIntermissionInterface().setEnabled(False)
        self.setGameState(self.gameStateFactory.PLAYING_GAME_STATE)
    

    # throws Exception
    def setGameState(self, gameState: GameState) -> None:
        from org.allbinary.game.IntermissionFactory import IntermissionFactory
        from org.allbinary.game.state.GameState import GameState
        java_super_call(super(), "setGameState", gameState)
        intermissionFactory: IntermissionFactory = IntermissionFactory.getInstance()
        if self.getGameState() is self.gameStateFactory.PLAYING_GAME_STATE:
            self.setMainStateProcessor(self.getProcessGameProcessor())
        elif self.getGameState() is intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE or self.getGameState() is intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE or self.getGameState() is intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE:
            pass
        else:
            self.setMainStateProcessor(self.getProcessGameProcessor())
    

    def draw(self, graphics: Graphics) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        self.clear(graphics)
        self.basicSetColorUtil.setBasicColorP(graphics, self.gameLayerManager.getForegroundBasicColor())
        self.gameLayerManager.paint(graphics, 0, 0)
        self.nonBotPaintable.paint(graphics)
        self.gameSpecificPaintable.paint(graphics)
        self.gamePerformanceInitUpdatePaintable.paint(graphics)
        self.touchPaintable.paint(graphics)
        self.screenCapture.saveFrame()
        halfHeight: int = GameTickDisplayInfoSingleton.getInstance().getLastHalfHeight()
        graphics.drawString(str(self.gyroOrientationSensor), 0, (_jw if (_jw := halfHeight + 30 + 60) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        graphics.drawString(str(self.accelerometerOrientationSensor), 0, (_jw if (_jw := halfHeight + 30 + 75) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        self.getTouchPaintableP().paint(graphics)
    

    # throws Exception
    def processGame(self) -> None:
        if java_predicate(self.playerTimeDelayHelper, "isTimeTNT"):
            if self.features.isFeature(self.soundGameFeature):
                pass
        java_super_call(super(), "processGame")
        self.gamePerformanceInitUpdatePaintable.update()
# from javax.microedition.lcdui.CommandListener import CommandListener
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.NullCommandListener import NullCommandListener
# from org.allbinary.game.init.GDGameStaticInitializerFactory import GDGameStaticInitializerFactory
# from org.allbinary.game.state.GameStateFactory import GameStateFactory
# from org.allbinary.input.accelerometer.AccelerometerSensorFactory import AccelerometerSensorFactory
# from org.allbinary.input.gyro.AllBinaryOrientationSensor import AllBinaryOrientationSensor
# from org.allbinary.input.gyro.GyroSensorFactory import GyroSensorFactory
# from org.allbinary.media.audio.GDGameSoundsFactory import GDGameSoundsFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer import OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
# from org.allbinary.game.GameInfo import GameInfo
# from org.allbinary.game.GameTypeFactory import GameTypeFactory
# from org.allbinary.game.IntermissionFactory import IntermissionFactory
# from org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer import OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
# from org.allbinary.game.combat.canvas.CombatGameCanvas import CombatGameCanvas
# from org.allbinary.game.configuration.GameSpeed import GameSpeed
# from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.GameFeature import GameFeature
# from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
# from org.allbinary.game.configuration.feature.TouchFeatureFactory import TouchFeatureFactory
# from org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable import GamePerformanceInitUpdatePaintable
# from org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer import OptimizedGameInputLayerProcessorForCollidableLayer
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.PlayerGameInputGameLayer import PlayerGameInputGameLayer
# from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
# from org.allbinary.game.score.BasicHighScoresFactory import BasicHighScoresFactory
# from org.allbinary.game.state.GameState import GameState
# from org.allbinary.game.tick.OptimizedTickableLayerProcessor import OptimizedTickableLayerProcessor
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
# from org.allbinary.input.motion.button.BaseTouchInput import BaseTouchInput
# from org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder import GDGameNeededTouchButtonsBuilder
# from org.allbinary.input.motion.button.GDGameTouchButtonsBuilder import GDGameTouchButtonsBuilder
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
# from org.allbinary.media.AllBinaryVibration import AllBinaryVibration
# from org.allbinary.media.audio.AllBinaryMediaManager import AllBinaryMediaManager
# from org.allbinary.media.audio.PlayerQueue import PlayerQueue
# from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
# from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper


