<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#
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

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
import threading
from org.allbinary.game.combat.canvas.CombatGameCanvas import CombatGameCanvas


@java_inherited_overloads
class GDGamePhase1Canvas(CombatGameCanvas):
    _lock = threading.RLock()
    def _java_defaults(self):
        vars(self).setdefault("basicColorUtil", None)
        vars(self).setdefault("smallBasicColorCacheFactory", None)
        vars(self).setdefault("imageCache", None)
        vars(self).setdefault("GD_LAYOUT_COLOR", None)
        vars(self).setdefault("WAIT", 0)
        vars(self).setdefault("portion", 0)
        vars(self).setdefault("gdResources", None)
        vars(self).setdefault("gdNodeStatsFactory", None)
        vars(self).setdefault("stringBuilder", None)
        vars(self).setdefault("specialAnimation", None)
        vars(self).setdefault("tileLayerPaintable", None)
        vars(self).setdefault("gdGameInputProcessor", None)
        vars(self).setdefault("downKeyEventHandler", None)
        vars(self).setdefault("upKeyEventHandler", None)
        vars(self).setdefault("smallIntegerSingletonFactory", None)
        vars(self).setdefault("musicManager", None)
        vars(self).setdefault("abeClientInformation", None)
        vars(self).setdefault("initGameProcessor", None)
        vars(self).setdefault("gamePerformanceInitUpdatePaintable", None)
        vars(self).setdefault("gyroOrientationSensor", None)
        vars(self).setdefault("accelerometerOrientationSensor", None)
        vars(self).setdefault("playerTimeDelayHelper", None)
        vars(self).setdefault("primaryPlayerQueue_pGDGamePhase1Canvas", None)
        vars(self).setdefault("secondaryPlayerQueue_pGDGamePhase1Canvas", None)
        vars(self).setdefault("features", None)
        vars(self).setdefault("soundGameFeature", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.input.accelerometer.AccelerometerSensorFactory import AccelerometerSensorFactory
        from org.allbinary.input.gyro.GyroSensorFactory import GyroSensorFactory
        from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
        from org.allbinary.game.configuration.GameSpeed import GameSpeed
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
        from org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable import GamePerformanceInitUpdatePaintable
        from org.allbinary.game.input.event.DownKeyEventHandler import DownKeyEventHandler
        from org.allbinary.game.input.event.UpKeyEventHandler import UpKeyEventHandler
        from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
        from org.allbinary.game.gd.resource.GDResources import GDResources
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.graphics.paint.NullPaintable import NullPaintable
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.game.displayable.canvas.InitGameProcessor import InitGameProcessor
        from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
        from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
        from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
        from org.allbinary.logic.string.StringMaker import StringMaker
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.imageCache: ImageCache = ImageCacheFactory.getInstance()
        self.GD_LAYOUT_COLOR: str = "GDLayout1Color"
        self.WAIT: int = GameSpeed.getInstance().getDelay()
        self.portion: int = 4
        self.gdResources: GDResources = GDResources.getInstance()
        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
        self.stringBuilder: StringMaker = StringMaker()
        self.specialAnimation: SpecialAnimation = SpecialAnimation.getInstance()
        self.tileLayerPaintable: PaintableInterface = NullPaintable.getInstance()
        self.gdGameInputProcessor: GDGameInputProcessor = GDGameInputProcessor()
        self.downKeyEventHandler: DownKeyEventHandler = DownKeyEventHandler.getInstance()
        self.upKeyEventHandler: UpKeyEventHandler = UpKeyEventHandler.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        if "musicManager" not in vars(self): self.musicManager: MusicManager = None
        if "abeClientInformation" not in vars(self): self.abeClientInformation: AbeClientInformationInterface = None
        self.initGameProcessor: InitGameProcessor = InitGameProcessor(self)
        self.gamePerformanceInitUpdatePaintable: InitUpdatePaintable = GamePerformanceInitUpdatePaintable()
        self.gyroOrientationSensor: AllBinaryOrientationSensor = GyroSensorFactory.getInstance()
        self.accelerometerOrientationSensor: AllBinaryOrientationSensor = AccelerometerSensorFactory.getInstance()
        self.playerTimeDelayHelper: TimeDelayHelper = TimeDelayHelper(2000)
        self.primaryPlayerQueue_pGDGamePhase1Canvas: PlayerQueue = PrimaryPlayerQueueFactory.getInstance()
        self.secondaryPlayerQueue_pGDGamePhase1Canvas: PlayerQueue = SecondaryPlayerQueueFactory.getInstance()
        self.features: Features = Features.getInstance()
        self.soundGameFeature: GameFeature = GameFeatureFactory.getInstance().SOUND
    

    def __init__(self, abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener, allBinaryGameLayerManager: AllBinaryGameLayerManager) -&gt; None:
        __class__._java_defaults(self)
        from javax.microedition.lcdui.CommandListener import CommandListener
        from org.allbinary.game.init.GDGameStaticInitializerFactory import GDGameStaticInitializerFactory
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
        from org.allbinary.game.score.NoHighScoresFactory import NoHighScoresFactory
        from org.allbinary.graphics.color.BasicColor import BasicColor
        from org.allbinary.media.audio.music.MusicManagerFactory import MusicManagerFactory
        from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler
        from org.allbinary.media.audio.GD0GameMusicFactory import GD0GameMusicFactory
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        super().__init__(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), GDGameStaticInitializerFactory(), False)
        __class__._init_fields(self)
        self.gdResources.currentLayoutRequiredTotal = 0
        self.abeClientInformation = abeClientInformation
        self.musicManager = MusicManagerFactory.createMusicManager(GD0GameMusicFactory.getInstance().soundList)
        self.cleanupGame()
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance())
        backgroundBasicColor: BasicColor = self.smallBasicColorCacheFactory.getAndOrCreate(self.basicColorUtil.getARGB(255, 99, 99, 99))
        foregroundBasicColor: BasicColor = self.smallBasicColorCacheFactory.getAndOrCreate(self.basicColorUtil.getARGB(255, 255 - backgroundBasicColor.red, 255 - backgroundBasicColor.green, 255 - backgroundBasicColor.blue))
        self.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor)
        self.gameLayerManager.setForegroundBasicColor(foregroundBasicColor)
    

    def getInGameMenuBehavior(self) -&gt; BaseMenuBehavior:
        from org.allbinary.game.displayable.canvas.BaseMenuBehavior import BaseMenuBehavior
        return BaseMenuBehavior.getInstance()
    

    def setProcessGameProcessorInit(self) -&gt; None:
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.game.displayable.canvas.GameProcessor import GameProcessor
        if java_predicate(ProgressCanvasFactory.getInstance(), "isInGame"):
            self.setProcessGameProcessor(GameProcessor(self))
            if self.getMainStateProcessor() is self.initGameProcessor:
                if self.getGameState() is self.gameStateFactory.PLAYING_GAME_STATE:
                    self.setMainStateProcessor(self.getProcessGameProcessor())
        else:
            self.setProcessGameProcessor(self.initGameProcessor)
    

    def setPlayingGameState(self) -&gt; None:
        from org.allbinary.game.canvas.GD0SpecialAnimation import GD0SpecialAnimation
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
        from org.allbinary.graphics.paint.Paintable import Paintable
        self.setWait(self.WAIT)
        _java_listener_owner = self
        class _JavaListenerN70321(Paintable):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.specialAnimation: SpecialAnimation = GD0SpecialAnimation.getInstance()
            

            def paint(self, graphics: Graphics) -&gt; None:
                from javax.microedition.lcdui.Graphics import Graphics
                self.specialAnimation.paintXY(graphics, 0, 0)
            

            def paintThreed(self, graphics: Graphics) -&gt; None:
                from javax.microedition.lcdui.Graphics import Graphics
                self.specialAnimation.paintThreedXYZ(graphics, 0, 0, 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        self.setGameSpecificPaintableP(_JavaListenerN70321()
            )
    

    def open(self) -&gt; None:
        java_super_call(super(), "open")
        self.specialAnimation.open()
    

    def close(self) -&gt; None:
        java_super_call(super(), "close")
        self.specialAnimation.close()
    

    def initSpecialPaint(self) -&gt; None:
        from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
        from org.allbinary.graphics.paint.NullInitUpdatePaintable import NullInitUpdatePaintable
        java_super_call(super(), "initSpecialPaint")
        GameNotificationEventHandler.getInstance().enabled = False
        self.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance())
    

    # throws Exception
    def mediaInit(self) -&gt; None:
        from org.allbinary.media.audio.GDGameSoundsFactory import GDGameSoundsFactory
        from org.allbinary.media.audio.AllBinaryMediaManager import AllBinaryMediaManager
        self.logUtil.putF(self.commonStrings.START, self, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
    

    # throws Exception
    def updateTouch(self) -&gt; None:
        from org.allbinary.game.GameInfo import GameInfo
        gameInfo: GameInfo = self.gameLayerManager.getGameInfo()
    

    # throws Exception
    def initConfigurable(self, abeClientInformation: AbeClientInformationInterface) -&gt; None:
        with self._lock:
            return __class__.__dict__["_initConfigurable_unlocked"].__get__(self, __class__)(abeClientInformation)

    def _initConfigurable_unlocked(self, abeClientInformation: AbeClientInformationInterface) -&gt; None:
        from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.media.AllBinaryVibration import AllBinaryVibration
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        try:
            progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
            if java_predicate(ChangedGameFeatureListener.getInstance(), "isChanged"):
                java_super_call(super(), "initConfigurable", abeClientInformation)
                AllBinaryVibration.init()
                java_super_call(super(), "initConfigurablePortion", self.portion)
                ChangedGameFeatureListener.getInstance().setChanged(False)
                if not (java_predicate(self, "isRunning")):
                    return
            else:
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "initConfigurable", e)
    

    # throws Exception
    def threadInit(self) -&gt; None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer import OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
        from org.allbinary.canvas.FullScreenUtil import FullScreenUtil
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
                if features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR):
                    list_.add(OptimizedTickableLayerProcessor())
                self.gameLayerManager.setLayerProcessorList(list_)
                progressCanvas.addNormalPortion(self.portion, "Initializing Game")
            self.addPlayerGameInput(self.gdGameInputProcessor.getPlayerGameInput())
            getattr(self, "buildGame_jsig_bool", self.buildGame)(False)
            FullScreenUtil.getInstance().initOnRun(self, self.getCustomCommandListener())
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "_init", e)
    

    # throws Exception
    def buildGame(self, isProgress: bool) -&gt; None:
        from org.allbinary.game.canvas.GD0SpecialAnimation import GD0SpecialAnimation
        from org.allbinary.game.level.GDGamePhase1LevelBuilder import GDGamePhase1LevelBuilder
        from org.allbinary.game.GameTypeFactory import GameTypeFactory
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
        from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
        from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
        self.specialAnimation = GD0SpecialAnimation.getInstance(self, self.gameLayerManager)
        self.setPlayingGameState()
        self.loadResources(self.gameLayerManager.getGameInfo().getCurrentLevel())
        progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
        portion: int = 30
        if isProgress and java_predicate(self, "isMainCanvas"):
            progressCanvas.start()
            self.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        PrimaryPlayerQueueFactory.getInstance().clear()
        SecondaryPlayerQueueFactory.getInstance().clear()
        if not (java_predicate(self, "isRunning")):
            return
        progressCanvas.addNormalPortion(self.portion, "Building Game Level")
        layerManager: AllBinaryGameLayerManager = self.getLayerManager()
        GDGamePhase1LevelBuilder(layerManager).build()
        progressCanvas.addNormalPortion(self.portion, "Set Background")
        if not (java_predicate(self, "isRunning")):
            return
        progressCanvas.addNormalPortion(self.portion, "Ending Custom Build")
        if self.gameLayerManager.getGameInfo().getGameType() is not GameTypeFactory.getInstance().BOT:
            pass
        java_super_call(super(), "buildGame", self.portion)
        self.getStartIntermissionInterface().setEnabled(True)
        self.getEndLevelIntermissionInterface().setEnabled(False)
        self.setGameState(self.gameStateFactory.PLAYING_GAME_STATE)
    

    # throws Exception
    def setGameState(self, gameState: GameState) -&gt; None:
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
    

    def draw(self, graphics: Graphics) -&gt; None:
        from javax.microedition.lcdui.Graphics import Graphics
        self.clear(graphics)
        self.basicSetColorUtil.setBasicColorP(graphics, self.gameLayerManager.getForegroundBasicColor())
        self.tileLayerPaintable.paint(graphics)
        self.gameLayerManager.paint(graphics, 0, 0)
        self.nonBotPaintable.paint(graphics)
        self.gameSpecificPaintable.paint(graphics)
        self.touchPaintable.paint(graphics)
        self.screenCapture.saveFrame()
        self.getTouchPaintableP().paint(graphics)
    

    # throws Exception
    def processGame(self) -&gt; None:
        if java_predicate(self.playerTimeDelayHelper, "isTimeTNT"):
            if self.features.isFeature(self.soundGameFeature):
                pass
        java_super_call(super(), "processGame")
        self.gamePerformanceInitUpdatePaintable.update()
    

    # throws Exception
    def processPlayingGame(self) -&gt; None:
        self.gdNodeStatsFactory.reset()
        self.musicManager.process()
        self.gdGameInputProcessor.process(self.gameLayerManager, self.specialAnimation)
        java_super_call(super(), "processPlayingGame")
        self.specialAnimation.process()
        self.gdNodeStatsFactory.log(self.stringBuilder, self)
    

    def nextSong(self, nextSongSound: Sound, leftVolume: int, rightVolume: int) -&gt; None:
        from org.allbinary.media.audio.Sound import Sound
        self.musicManager.nextSong(nextSongSound, leftVolume, rightVolume)
    

    # throws Exception
    def endGameThread(self) -&gt; None:
        java_super_call(super(), "endGameThread")
        self.musicManager.stop()
    

    def addCommands(self) -&gt; None:
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        from org.allbinary.debug.DebugFactory import DebugFactory
        from org.allbinary.debug.NoDebug import NoDebug
        from org.allbinary.game.GDGameCommandFactory import GDGameCommandFactory
        from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
        from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
        gdGameCommandFactory: GDGameCommandFactory = GDGameCommandFactory.getInstance()
        gameCommandsFactory: GameCommandsFactory = GameCommandsFactory.getInstance()
        myCommandsFactory: MyCommandsFactory = MyCommandsFactory.getInstance()
        if DebugFactory.getInstance() is not NoDebug.getInstance():
            self.addCommand(gameCommandsFactory.START_TRACE)
        self.addCommand(gameCommandsFactory.RESTART_COMMAND)
        self.addCommand(myCommandsFactory.PAUSE_COMMAND)
        self.addCommand(gameCommandsFactory.QUIT_COMMAND)
    

    # throws Exception
    def handleRawKey(self, keyCode: int, deviceId: int, repeated: bool) -&gt; None:
        pass
    

    def addKeyInputListener(self, playerGameInput: PlayerGameInput) -&gt; None:
        from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
        java_super_call(super(), "addKeyInputListener", playerGameInput)
        self.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
        self.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
    

    def removeAllGameKeyInputListenersOnBuild(self) -&gt; None:
        pass
    

    def removeKeyInputListener(self, playerGameInput: PlayerGameInput) -&gt; None:
        from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
        java_super_call(super(), "removeKeyInputListener", playerGameInput)
        self.downKeyEventHandler.removeListener(playerGameInput)
        self.upKeyEventHandler.removeListener(playerGameInput)
    

    def setRunning(self, running: bool) -&gt; None:
        from org.allbinary.J2MEUtil import J2MEUtil
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.graphics.opengles.CurrentDisplayableFactory import CurrentDisplayableFactory
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        java_super_call(super(), "setRunning", running)
        try:
            features: Features = Features.getInstance()
            if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) or java_predicate(J2MEUtil, "isHTML")) and not (running):
                currentDisplayableFactory: CurrentDisplayableFactory = CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory.clearRunnable()
                self.end()
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.SET_RUNNING, e)
    

    def end2(self) -&gt; None:
        pass
    

    def end(self) -&gt; None:
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        try:
            java_super_call(super(), "end")
            self.musicManager.stop()
            self.cleanupManager()
            self.specialAnimation.reset()
            GDGameGlobals.getInstance().reset()
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.END)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.END, e)
# from javax.microedition.lcdui.CommandListener import CommandListener
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.init.GDGameStaticInitializerFactory import GDGameStaticInitializerFactory
# from org.allbinary.game.level.GDGamePhase1LevelBuilder import GDGamePhase1LevelBuilder
# from org.allbinary.input.accelerometer.AccelerometerSensorFactory import AccelerometerSensorFactory
# from org.allbinary.input.gyro.AllBinaryOrientationSensor import AllBinaryOrientationSensor
# from org.allbinary.input.gyro.GyroSensorFactory import GyroSensorFactory
# from org.allbinary.media.audio.GDGameSoundsFactory import GDGameSoundsFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer import OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.GameInfo import GameInfo
# from org.allbinary.game.GameTypeFactory import GameTypeFactory
# from org.allbinary.game.IntermissionFactory import IntermissionFactory
# from org.allbinary.canvas.FullScreenUtil import FullScreenUtil
# from org.allbinary.debug.DebugFactory import DebugFactory
# from org.allbinary.debug.NoDebug import NoDebug
# from org.allbinary.game.GDGameCommandFactory import GDGameCommandFactory
# from org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer import OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
# from org.allbinary.game.configuration.GameSpeed import GameSpeed
# from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.GameFeature import GameFeature
# from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
# from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
# from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
# from org.allbinary.game.displayable.canvas.BaseMenuBehavior import BaseMenuBehavior
# from org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable import GamePerformanceInitUpdatePaintable
# from org.allbinary.game.displayable.canvas.StartIntermissionPaintable import StartIntermissionPaintable
# from org.allbinary.game.identification.GroupFactory import GroupFactory
# from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
# from org.allbinary.game.input.event.DownKeyEventHandler import DownKeyEventHandler
# from org.allbinary.game.input.event.UpKeyEventHandler import UpKeyEventHandler
# from org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer import OptimizedGameInputLayerProcessorForCollidableLayer
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.PaintableLayerComposite import PaintableLayerComposite
# from org.allbinary.game.layer.PlayerGameInputGameLayer import PlayerGameInputGameLayer
# from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.map.GDGeographicMap import GDGeographicMap
# from org.allbinary.game.gd.resource.GDResources import GDResources
# from org.allbinary.game.gd.resource.GDLazyResources import GDLazyResources
# from org.allbinary.game.score.BasicHighScoresFactory import BasicHighScoresFactory
# from org.allbinary.game.score.NoHighScoresFactory import NoHighScoresFactory
# from org.allbinary.game.state.GameState import GameState
# from org.allbinary.game.tick.OptimizedTickableLayerProcessor import OptimizedTickableLayerProcessor
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
# from org.allbinary.media.audio.music.MusicManagerFactory import MusicManagerFactory
# from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
# from org.allbinary.graphics.opengles.CurrentDisplayableFactory import CurrentDisplayableFactory
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.graphics.paint.NullPaintable import NullPaintable
# from org.allbinary.graphics.paint.InitUpdatePaintable import InitUpdatePaintable
# from org.allbinary.graphics.paint.NullInitUpdatePaintable import NullInitUpdatePaintable
# from org.allbinary.graphics.paint.Paintable import Paintable
# from org.allbinary.graphics.paint.PaintableInterface import PaintableInterface
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.media.AllBinaryVibration import AllBinaryVibration
# from org.allbinary.media.audio.AllBinaryMediaManager import AllBinaryMediaManager
# from org.allbinary.game.displayable.canvas.GameProcessor import GameProcessor
# from org.allbinary.game.displayable.canvas.InitGameProcessor import InitGameProcessor
# from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
# from org.allbinary.media.audio.GD0GameMusicFactory import GD0GameMusicFactory
# from org.allbinary.media.audio.PlayerQueue import PlayerQueue
# from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
# from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.media.audio.music.MusicManager import MusicManager
# from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
# from org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil import BasicGeographicMapUtil
# from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.logic.string.StringMaker import StringMaker
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text># from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
from org.allbinary.game.canvas.GDGameInputProcessor import GDGameInputProcessor


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#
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

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
import threading
from org.allbinary.game.combat.canvas.CombatGameCanvas import CombatGameCanvas


@java_inherited_overloads
class GDGameTitleCanvas(CombatGameCanvas):
    _lock = threading.RLock()
    def _java_defaults(self):
        vars(self).setdefault("basicColorUtil", None)
        vars(self).setdefault("smallBasicColorCacheFactory", None)
        vars(self).setdefault("imageCache", None)
        vars(self).setdefault("GD_LAYOUT_COLOR", None)
        vars(self).setdefault("WAIT", 0)
        vars(self).setdefault("portion", 0)
        vars(self).setdefault("gdResources", None)
        vars(self).setdefault("gdNodeStatsFactory", None)
        vars(self).setdefault("stringBuilder", None)
        vars(self).setdefault("specialAnimation", None)
        vars(self).setdefault("tileLayerPaintable", None)
        vars(self).setdefault("gdGameInputProcessor", None)
        vars(self).setdefault("downKeyEventHandler", None)
        vars(self).setdefault("upKeyEventHandler", None)
        vars(self).setdefault("smallIntegerSingletonFactory", None)
        vars(self).setdefault("musicManager", None)
        vars(self).setdefault("abeClientInformation", None)
        vars(self).setdefault("initGameProcessor", None)
        vars(self).setdefault("gamePerformanceInitUpdatePaintable", None)
        vars(self).setdefault("gyroOrientationSensor", None)
        vars(self).setdefault("accelerometerOrientationSensor", None)
        vars(self).setdefault("playerTimeDelayHelper", None)
        vars(self).setdefault("primaryPlayerQueue_pGDGameTitleCanvas", None)
        vars(self).setdefault("secondaryPlayerQueue_pGDGameTitleCanvas", None)
        vars(self).setdefault("features", None)
        vars(self).setdefault("soundGameFeature", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.input.accelerometer.AccelerometerSensorFactory import AccelerometerSensorFactory
        from org.allbinary.input.gyro.GyroSensorFactory import GyroSensorFactory
        from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
        from org.allbinary.game.configuration.GameSpeed import GameSpeed
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
        from org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable import GamePerformanceInitUpdatePaintable
        from org.allbinary.game.input.event.DownKeyEventHandler import DownKeyEventHandler
        from org.allbinary.game.input.event.UpKeyEventHandler import UpKeyEventHandler
        from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
        from org.allbinary.game.gd.resource.GDResources import GDResources
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.graphics.paint.NullPaintable import NullPaintable
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.game.displayable.canvas.InitGameProcessor import InitGameProcessor
        from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
        from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
        from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
        from org.allbinary.logic.string.StringMaker import StringMaker
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.imageCache: ImageCache = ImageCacheFactory.getInstance()
        self.GD_LAYOUT_COLOR: str = "GDLayout2Color"
        self.WAIT: int = GameSpeed.getInstance().getDelay()
        self.portion: int = 4
        self.gdResources: GDResources = GDResources.getInstance()
        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
        self.stringBuilder: StringMaker = StringMaker()
        self.specialAnimation: SpecialAnimation = SpecialAnimation.getInstance()
        self.tileLayerPaintable: PaintableInterface = NullPaintable.getInstance()
        self.gdGameInputProcessor: GDGameInputProcessor = GDGameInputProcessor()
        self.downKeyEventHandler: DownKeyEventHandler = DownKeyEventHandler.getInstance()
        self.upKeyEventHandler: UpKeyEventHandler = UpKeyEventHandler.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        if "musicManager" not in vars(self): self.musicManager: MusicManager = None
        if "abeClientInformation" not in vars(self): self.abeClientInformation: AbeClientInformationInterface = None
        self.initGameProcessor: InitGameProcessor = InitGameProcessor(self)
        self.gamePerformanceInitUpdatePaintable: InitUpdatePaintable = GamePerformanceInitUpdatePaintable()
        self.gyroOrientationSensor: AllBinaryOrientationSensor = GyroSensorFactory.getInstance()
        self.accelerometerOrientationSensor: AllBinaryOrientationSensor = AccelerometerSensorFactory.getInstance()
        self.playerTimeDelayHelper: TimeDelayHelper = TimeDelayHelper(2000)
        self.primaryPlayerQueue_pGDGameTitleCanvas: PlayerQueue = PrimaryPlayerQueueFactory.getInstance()
        self.secondaryPlayerQueue_pGDGameTitleCanvas: PlayerQueue = SecondaryPlayerQueueFactory.getInstance()
        self.features: Features = Features.getInstance()
        self.soundGameFeature: GameFeature = GameFeatureFactory.getInstance().SOUND
    

    def __init__(self, abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener, allBinaryGameLayerManager: AllBinaryGameLayerManager) -&gt; None:
        __class__._java_defaults(self)
        from javax.microedition.lcdui.CommandListener import CommandListener
        from org.allbinary.game.init.GDGameStaticInitializerFactory import GDGameStaticInitializerFactory
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
        from org.allbinary.game.score.NoHighScoresFactory import NoHighScoresFactory
        from org.allbinary.graphics.color.BasicColor import BasicColor
        from org.allbinary.media.audio.music.MusicManagerFactory import MusicManagerFactory
        from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler
        from org.allbinary.media.audio.GD1GameMusicFactory import GD1GameMusicFactory
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        super().__init__(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance(), GDGameStaticInitializerFactory(), False)
        __class__._init_fields(self)
        self.imageCache.initProgress()
        resourceStringArray: list[str] = self.gdResources.resourceStringArray
        self.gdResources.currentLayoutRequiredTotal = len(resourceStringArray)
        self.abeClientInformation = abeClientInformation
        self.musicManager = MusicManagerFactory.createMusicManager(GD1GameMusicFactory.getInstance().soundList)
        self.cleanupGame()
        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance())
        backgroundBasicColor: BasicColor = self.smallBasicColorCacheFactory.getAndOrCreate(self.basicColorUtil.getARGB(255, 209, 209, 209))
        foregroundBasicColor: BasicColor = self.smallBasicColorCacheFactory.getAndOrCreate(self.basicColorUtil.getARGB(255, 255 - backgroundBasicColor.red, 255 - backgroundBasicColor.green, 255 - backgroundBasicColor.blue))
        self.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor)
        self.gameLayerManager.setForegroundBasicColor(foregroundBasicColor)
    

    def getInGameMenuBehavior(self) -&gt; BaseMenuBehavior:
        from org.allbinary.game.displayable.canvas.BaseMenuBehavior import BaseMenuBehavior
        return BaseMenuBehavior.getInstance()
    

    def setProcessGameProcessorInit(self) -&gt; None:
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.game.displayable.canvas.GameProcessor import GameProcessor
        if java_predicate(ProgressCanvasFactory.getInstance(), "isInGame"):
            self.setProcessGameProcessor(GameProcessor(self))
            if self.getMainStateProcessor() is self.initGameProcessor:
                if self.getGameState() is self.gameStateFactory.PLAYING_GAME_STATE:
                    self.setMainStateProcessor(self.getProcessGameProcessor())
        else:
            self.setProcessGameProcessor(self.initGameProcessor)
    

    def setPlayingGameState(self) -&gt; None:
        from org.allbinary.game.canvas.GD1SpecialAnimation import GD1SpecialAnimation
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
        from org.allbinary.graphics.paint.Paintable import Paintable
        self.setWait(self.WAIT)
        _java_listener_owner = self
        class _JavaListenerN70414(Paintable):
            
            def __init__(self, *_java_args) -&gt; None:
                super().__init__(*_java_args)
                self.specialAnimation: SpecialAnimation = GD1SpecialAnimation.getInstance()
            

            def paint(self, graphics: Graphics) -&gt; None:
                from javax.microedition.lcdui.Graphics import Graphics
                self.specialAnimation.paintXY(graphics, 0, 0)
            

            def paintThreed(self, graphics: Graphics) -&gt; None:
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                from javax.microedition.lcdui.Graphics import Graphics
                self.specialAnimation.paintThreedXYZ(graphics, 0, 0, 0)
        self.setGameSpecificPaintableP(_JavaListenerN70414()
            )
    

    def open(self) -&gt; None:
        java_super_call(super(), "open")
        self.specialAnimation.open()
    

    def close(self) -&gt; None:
        java_super_call(super(), "close")
        self.specialAnimation.close()
    

    def initSpecialPaint(self) -&gt; None:
        from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
        from org.allbinary.graphics.paint.NullInitUpdatePaintable import NullInitUpdatePaintable
        java_super_call(super(), "initSpecialPaint")
        GameNotificationEventHandler.getInstance().enabled = False
        self.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance())
    

    # throws Exception
    def mediaInit(self) -&gt; None:
        from org.allbinary.media.audio.GDGameSoundsFactory import GDGameSoundsFactory
        from org.allbinary.media.audio.AllBinaryMediaManager import AllBinaryMediaManager
        self.logUtil.putF(self.commonStrings.START, self, "mediaInit")
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance())
    

    # throws Exception
    def updateTouch(self) -&gt; None:
        from org.allbinary.game.GameInfo import GameInfo
        gameInfo: GameInfo = self.gameLayerManager.getGameInfo()
    

    # throws Exception
    def initConfigurable(self, abeClientInformation: AbeClientInformationInterface) -&gt; None:
        with self._lock:
            return __class__.__dict__["_initConfigurable_unlocked"].__get__(self, __class__)(abeClientInformation)

    def _initConfigurable_unlocked(self, abeClientInformation: AbeClientInformationInterface) -&gt; None:
        from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.media.AllBinaryVibration import AllBinaryVibration
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        try:
            progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
            if java_predicate(ChangedGameFeatureListener.getInstance(), "isChanged"):
                java_super_call(super(), "initConfigurable", abeClientInformation)
                AllBinaryVibration.init()
                java_super_call(super(), "initConfigurablePortion", self.portion)
                ChangedGameFeatureListener.getInstance().setChanged(False)
                if not (java_predicate(self, "isRunning")):
                    return
            else:
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "initConfigurable", e)
    

    # throws Exception
    def threadInit(self) -&gt; None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer import OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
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
                if features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR):
                    list_.add(OptimizedTickableLayerProcessor())
                self.gameLayerManager.setLayerProcessorList(list_)
                progressCanvas.addNormalPortion(self.portion, "Initializing Game")
            self.addPlayerGameInput(self.gdGameInputProcessor.getPlayerGameInput())
            getattr(self, "buildGame_jsig_bool", self.buildGame)(False)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "_init", e)
    

    # throws Exception
    def buildGame(self, isProgress: bool) -&gt; None:
        from org.allbinary.game.canvas.GD1SpecialAnimation import GD1SpecialAnimation
        from org.allbinary.game.level.GDGameTitleLevelBuilder import GDGameTitleLevelBuilder
        from org.allbinary.game.GameTypeFactory import GameTypeFactory
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
        from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
        from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
        self.specialAnimation = GD1SpecialAnimation.getInstance(self, self.gameLayerManager)
        self.setPlayingGameState()
        self.loadResources(self.gameLayerManager.getGameInfo().getCurrentLevel())
        progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
        portion: int = 30
        if isProgress and java_predicate(self, "isMainCanvas"):
            progressCanvas.start()
            self.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        PrimaryPlayerQueueFactory.getInstance().clear()
        SecondaryPlayerQueueFactory.getInstance().clear()
        if not (java_predicate(self, "isRunning")):
            return
        progressCanvas.addNormalPortion(self.portion, "Building Game Level")
        layerManager: AllBinaryGameLayerManager = self.getLayerManager()
        GDGameTitleLevelBuilder(layerManager).build()
        progressCanvas.addNormalPortion(self.portion, "Set Background")
        if not (java_predicate(self, "isRunning")):
            return
        progressCanvas.addNormalPortion(self.portion, "Ending Custom Build")
        if self.gameLayerManager.getGameInfo().getGameType() is not GameTypeFactory.getInstance().BOT:
            pass
        java_super_call(super(), "buildGame", self.portion)
        self.getStartIntermissionInterface().setEnabled(True)
        self.getEndLevelIntermissionInterface().setEnabled(False)
        self.setGameState(self.gameStateFactory.PLAYING_GAME_STATE)
    

    # throws Exception
    def setGameState(self, gameState: GameState) -&gt; None:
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
    

    def draw(self, graphics: Graphics) -&gt; None:
        from javax.microedition.lcdui.Graphics import Graphics
        self.clear(graphics)
        self.basicSetColorUtil.setBasicColorP(graphics, self.gameLayerManager.getForegroundBasicColor())
        self.tileLayerPaintable.paint(graphics)
        self.gameLayerManager.paint(graphics, 0, 0)
        self.nonBotPaintable.paint(graphics)
        self.gameSpecificPaintable.paint(graphics)
        self.touchPaintable.paint(graphics)
        self.screenCapture.saveFrame()
        self.getTouchPaintableP().paint(graphics)
    

    # throws Exception
    def processGame(self) -&gt; None:
        if java_predicate(self.playerTimeDelayHelper, "isTimeTNT"):
            if self.features.isFeature(self.soundGameFeature):
                pass
        java_super_call(super(), "processGame")
        self.gamePerformanceInitUpdatePaintable.update()
    

    # throws Exception
    def processPlayingGame(self) -&gt; None:
        self.gdNodeStatsFactory.reset()
        self.musicManager.process()
        self.gdGameInputProcessor.process(self.gameLayerManager, self.specialAnimation)
        java_super_call(super(), "processPlayingGame")
        self.specialAnimation.process()
        self.gdNodeStatsFactory.log(self.stringBuilder, self)
    

    def nextSong(self, nextSongSound: Sound, leftVolume: int, rightVolume: int) -&gt; None:
        from org.allbinary.media.audio.Sound import Sound
        self.musicManager.nextSong(nextSongSound, leftVolume, rightVolume)
    

    # throws Exception
    def endGameThread(self) -&gt; None:
        java_super_call(super(), "endGameThread")
        self.musicManager.stop()
    

    def addCommands(self) -&gt; None:
        from org.allbinary.debug.DebugFactory import DebugFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        from org.allbinary.debug.NoDebug import NoDebug
        from org.allbinary.game.GDGameCommandFactory import GDGameCommandFactory
        from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
        from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
        gdGameCommandFactory: GDGameCommandFactory = GDGameCommandFactory.getInstance()
        gameCommandsFactory: GameCommandsFactory = GameCommandsFactory.getInstance()
        myCommandsFactory: MyCommandsFactory = MyCommandsFactory.getInstance()
        if DebugFactory.getInstance() is not NoDebug.getInstance():
            self.addCommand(gameCommandsFactory.START_TRACE)
        self.addCommand(gameCommandsFactory.RESTART_COMMAND)
        self.addCommand(myCommandsFactory.PAUSE_COMMAND)
        self.addCommand(gameCommandsFactory.QUIT_COMMAND)
    

    # throws Exception
    def handleRawKey(self, keyCode: int, deviceId: int, repeated: bool) -&gt; None:
        pass
    

    def addKeyInputListener(self, playerGameInput: PlayerGameInput) -&gt; None:
        from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
        java_super_call(super(), "addKeyInputListener", playerGameInput)
        self.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
        self.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
    

    def removeKeyInputListener(self, playerGameInput: PlayerGameInput) -&gt; None:
        from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
        java_super_call(super(), "removeKeyInputListener", playerGameInput)
        self.downKeyEventHandler.removeListener(playerGameInput)
        self.upKeyEventHandler.removeListener(playerGameInput)
    

    def setRunning(self, running: bool) -&gt; None:
        from org.allbinary.J2MEUtil import J2MEUtil
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.graphics.opengles.CurrentDisplayableFactory import CurrentDisplayableFactory
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        java_super_call(super(), "setRunning", running)
        try:
            features: Features = Features.getInstance()
            if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) or java_predicate(J2MEUtil, "isHTML")) and not (running):
                currentDisplayableFactory: CurrentDisplayableFactory = CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory.clearRunnable()
                self.end()
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.SET_RUNNING, e)
    

    def end2(self) -&gt; None:
        pass
    

    def end(self) -&gt; None:
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        try:
            java_super_call(super(), "end")
            self.musicManager.stop()
            self.cleanupManager()
            self.specialAnimation.reset()
            GDGameGlobals.getInstance().reset()
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.END)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.END, e)
# from javax.microedition.lcdui.CommandListener import CommandListener
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.init.GDGameStaticInitializerFactory import GDGameStaticInitializerFactory
# from org.allbinary.game.level.GDGameTitleLevelBuilder import GDGameTitleLevelBuilder
# from org.allbinary.input.accelerometer.AccelerometerSensorFactory import AccelerometerSensorFactory
# from org.allbinary.input.gyro.AllBinaryOrientationSensor import AllBinaryOrientationSensor
# from org.allbinary.input.gyro.GyroSensorFactory import GyroSensorFactory
# from org.allbinary.media.audio.GDGameSoundsFactory import GDGameSoundsFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer import OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.GameInfo import GameInfo
# from org.allbinary.game.GameTypeFactory import GameTypeFactory
# from org.allbinary.game.IntermissionFactory import IntermissionFactory
# from org.allbinary.canvas.FullScreenUtil import FullScreenUtil
# from org.allbinary.debug.DebugFactory import DebugFactory
# from org.allbinary.debug.NoDebug import NoDebug
# from org.allbinary.game.GDGameCommandFactory import GDGameCommandFactory
# from org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer import OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
# from org.allbinary.game.configuration.GameSpeed import GameSpeed
# from org.allbinary.game.configuration.event.ChangedGameFeatureListener import ChangedGameFeatureListener
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.GameFeature import GameFeature
# from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
# from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
# from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
# from org.allbinary.game.displayable.canvas.BaseMenuBehavior import BaseMenuBehavior
# from org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable import GamePerformanceInitUpdatePaintable
# from org.allbinary.game.displayable.canvas.StartIntermissionPaintable import StartIntermissionPaintable
# from org.allbinary.game.identification.GroupFactory import GroupFactory
# from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
# from org.allbinary.game.input.event.DownKeyEventHandler import DownKeyEventHandler
# from org.allbinary.game.input.event.UpKeyEventHandler import UpKeyEventHandler
# from org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer import OptimizedGameInputLayerProcessorForCollidableLayer
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.PaintableLayerComposite import PaintableLayerComposite
# from org.allbinary.game.layer.PlayerGameInputGameLayer import PlayerGameInputGameLayer
# from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.map.GDGeographicMap import GDGeographicMap
# from org.allbinary.game.gd.resource.GDResources import GDResources
# from org.allbinary.game.gd.resource.GDLazyResources import GDLazyResources
# from org.allbinary.game.score.BasicHighScoresFactory import BasicHighScoresFactory
# from org.allbinary.game.score.NoHighScoresFactory import NoHighScoresFactory
# from org.allbinary.game.state.GameState import GameState
# from org.allbinary.game.tick.OptimizedTickableLayerProcessor import OptimizedTickableLayerProcessor
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
# from org.allbinary.media.audio.music.MusicManagerFactory import MusicManagerFactory
# from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
# from org.allbinary.graphics.opengles.CurrentDisplayableFactory import CurrentDisplayableFactory
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.graphics.paint.NullPaintable import NullPaintable
# from org.allbinary.graphics.paint.InitUpdatePaintable import InitUpdatePaintable
# from org.allbinary.graphics.paint.NullInitUpdatePaintable import NullInitUpdatePaintable
# from org.allbinary.graphics.paint.Paintable import Paintable
# from org.allbinary.graphics.paint.PaintableInterface import PaintableInterface
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.media.AllBinaryVibration import AllBinaryVibration
# from org.allbinary.media.audio.AllBinaryMediaManager import AllBinaryMediaManager
# from org.allbinary.game.displayable.canvas.GameProcessor import GameProcessor
# from org.allbinary.game.displayable.canvas.InitGameProcessor import InitGameProcessor
# from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
# from org.allbinary.media.audio.GD1GameMusicFactory import GD1GameMusicFactory
# from org.allbinary.media.audio.PlayerQueue import PlayerQueue
# from org.allbinary.media.audio.PrimaryPlayerQueueFactory import PrimaryPlayerQueueFactory
# from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.media.audio.music.MusicManager import MusicManager
# from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
# from org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil import BasicGeographicMapUtil
# from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
from org.allbinary.game.canvas.GDGameInputProcessor import GDGameInputProcessor
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>

</xsl:text>
</xsl:template>
</xsl:stylesheet>
