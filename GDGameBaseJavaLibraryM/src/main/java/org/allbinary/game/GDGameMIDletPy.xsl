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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
# package org.allbinary.game

from __future__ import annotations

import time
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
import threading
from org.allbinary.game.midlet.SpecialDemoGameMidlet import SpecialDemoGameMidlet


@java_inherited_overloads
class GDGameMIDlet(SpecialDemoGameMidlet):
    _lock = threading.RLock()
    def _java_defaults(self):
        vars(self).setdefault("gameTickTimeDelayHelper", None)
        vars(self).setdefault("gameGlobalsFactory", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
        self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
    

    def __init__(self, clientInformationFactory: ClientInformationFactory) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.midlet.LicenseCheckRunnableFactory import LicenseCheckRunnableFactory
        from org.allbinary.game.midlet.LicensedDemoSetupFactory import LicensedDemoSetupFactory
        from org.allbinary.game.identification.GroupFactory import GroupFactory
        from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
        from org.allbinary.game.midlet.LicenseLoadingTypeFactory import LicenseLoadingTypeFactory
        from org.allbinary.image.opengles.OpenGLESImageExclusionUtil import OpenGLESImageExclusionUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.logic.system.security.licensing.ClientInformationFactory import ClientInformationFactory
        super().__init__(clientInformationFactory, LicenseLoadingTypeFactory.getIntance().OTHER, LicensedDemoSetupFactory(), LicenseCheckRunnableFactory())
        __class__._init_fields(self)
        SIZE: int = 26
        groupNames: list[str] = [None] * (SIZE)
        GROUP_: str = "Group "
        stringBuilder: StringMaker = StringMaker()
        for index in range(0, SIZE):
            stringBuilder.delete(0, stringBuilder.length())
            groupNames[index] = str(stringBuilder.append(GROUP_).appendint(index))
        GroupFactory.getInstance().init(((int(SIZE) + 32768) % 65536 - 32768), groupNames)
        GroupLayerManagerListener.getInstance().init(SIZE)
        openGLESImageExclusionUtil: OpenGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance()
    

    # throws Exception
    def getHelpPaintable(self) -&gt; HelpPaintable:
        from org.allbinary.game.canvas.GDGameInputMappingHelpPaintable import GDGameInputMappingHelpPaintable
        from org.allbinary.game.paint.help.HelpPaintable import HelpPaintable
        return GDGameInputMappingHelpPaintable.getInstance()
    

    # throws Exception
    def createDemoGameCanvasRunnableInterface(self) -&gt; GameCanvasRunnableInterface:
        from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
        return self.createGDGamePhase1CanvasRunnableInterface()
    

    # throws Exception
    def createGDGamePhase1CanvasRunnableInterface_j0(self) -&gt; GameCanvasRunnableInterface:
        from org.allbinary.game.canvas.GDGamePhase1Canvas import GDGamePhase1Canvas
        from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
        return GDGamePhase1Canvas(self.abeClientInformation, self, self.createGameLayerManager())
    

    # throws Exception
    def createGDGamePhase1CanvasRunnableInterface_j1(self, allBinaryGameLayerManager: AllBinaryGameLayerManager) -&gt; GameCanvasRunnableInterface:
        from org.allbinary.game.canvas.GDGamePhase1Canvas import GDGamePhase1Canvas
        from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        return GDGamePhase1Canvas(self.abeClientInformation, self, allBinaryGameLayerManager)

    def createGDGamePhase1CanvasRunnableInterface(self, *args):
        implementation = __class__.__dict__.get("createGDGamePhase1CanvasRunnableInterface_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().createGDGamePhase1CanvasRunnableInterface(*args)
    

    # throws Exception
    def setGDGamePhase1CanvasRunnableInterface(self) -&gt; None:
        with self._lock:
            return __class__.__dict__["_setGDGamePhase1CanvasRunnableInterface_unlocked"].__get__(self, __class__)()

    def _setGDGamePhase1CanvasRunnableInterface_unlocked(self) -&gt; None:
        from org.allbinary.game.midlet.GDGamePhase1CanvasRunnable import GDGamePhase1CanvasRunnable
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.logic.StdUtil import StdUtil
        from org.allbinary.thread.PrimaryThreadPool import PrimaryThreadPool
        from org.allbinary.util.ABHashtable import ABHashtable
        self.logUtil.putF(self.commonStrings.START, self, "setGDGamePhase1Canvas")
        ProgressCanvasFactory.getInstance().start()
        hashtable: ABHashtable[object, object] = self.getStartStateHashtable()
        self.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE)
        PrimaryThreadPool.getInstance().runTask(GDGamePhase1CanvasRunnable(self, hashtable))
    

    # throws Exception
    def createGameCanvasRunnable(self, allBinaryGameLayerManager: AllBinaryGameLayerManager) -&gt; GameCanvasRunnableInterface:
        from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        return self.createGDGameTitleCanvasRunnableInterface(allBinaryGameLayerManager)
    

    # throws Exception
    def createGDGameTitleCanvasRunnableInterface_j0(self) -&gt; GameCanvasRunnableInterface:
        from org.allbinary.game.canvas.GDGameTitleCanvas import GDGameTitleCanvas
        from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
        return GDGameTitleCanvas(self.abeClientInformation, self, self.createGameLayerManager())
    

    # throws Exception
    def createGDGameTitleCanvasRunnableInterface_j1(self, allBinaryGameLayerManager: AllBinaryGameLayerManager) -&gt; GameCanvasRunnableInterface:
        from org.allbinary.game.canvas.GDGameTitleCanvas import GDGameTitleCanvas
        from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        return GDGameTitleCanvas(self.abeClientInformation, self, allBinaryGameLayerManager)

    def createGDGameTitleCanvasRunnableInterface(self, *args):
        implementation = __class__.__dict__.get("createGDGameTitleCanvasRunnableInterface_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().createGDGameTitleCanvasRunnableInterface(*args)
    

    # throws Exception
    def setGDGameTitleCanvasRunnableInterface(self) -&gt; None:
        with self._lock:
            return __class__.__dict__["_setGDGameTitleCanvasRunnableInterface_unlocked"].__get__(self, __class__)()

    def _setGDGameTitleCanvasRunnableInterface_unlocked(self) -&gt; None:
        from org.allbinary.game.midlet.GDGameTitleCanvasRunnable import GDGameTitleCanvasRunnable
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.logic.StdUtil import StdUtil
        from org.allbinary.thread.PrimaryThreadPool import PrimaryThreadPool
        from org.allbinary.util.ABHashtable import ABHashtable
        self.logUtil.putF(self.commonStrings.START, self, "setGDGameTitleCanvas")
        ProgressCanvasFactory.getInstance().start()
        hashtable: ABHashtable[object, object] = self.getStartStateHashtable()
        self.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE)
        PrimaryThreadPool.getInstance().runTask(GDGameTitleCanvasRunnable(self, hashtable))
    

    # throws Exception
    def createHighScoresCanvas(self) -&gt; HighScoresCanvas:
        from org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory import HighScoresCanvasNoInputProcessorFactory
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.score.NoHighScoresFactory import NoHighScoresFactory
        from org.allbinary.game.score.HighScoresPaintable import HighScoresPaintable
        from org.allbinary.game.score.displayable.HighScoresCanvas import HighScoresCanvas
        layerManager: AllBinaryGameLayerManager = self.createGameLayerManager()
        return HighScoresCanvas(self, layerManager, layerManager.getGameInfo(), HighScoresPaintable(), NoHighScoresFactory.getInstance(), HighScoresCanvasNoInputProcessorFactory())
    

    def getHighestLevel(self) -&gt; int:
        from org.allbinary.game.layer.GDGameLayerManager import GDGameLayerManager
        from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
        from org.allbinary.game.midlet.LicenseLevelUtil import LicenseLevelUtil
        PreLogUtil.put("******************Demo Level Limited To: 6", self, "getMaxLevel")
        return LicenseLevelUtil.getInstance().getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6)
    

    def createGameLayerManager(self) -&gt; AllBinaryGameLayerManager:
        from org.allbinary.game.layer.GDGameLayerManager import GDGameLayerManager
        from org.allbinary.game.GameInfo import GameInfo
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        from org.allbinary.game.GameMode import GameMode
        from org.allbinary.game.GameTypeFactory import GameTypeFactory
        from org.allbinary.game.PlayerTypesFactory import PlayerTypesFactory
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.graphics.color.BasicColor import BasicColor
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        gameInfo: GameInfo = GameInfo(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, self.getHighestLevel(), 1)
        basicColorFactory: BasicColorFactory = BasicColorFactory.getInstance()
        backgroundBasicColor: BasicColor = basicColorFactory.BLACK
        foregroundBasicColor: BasicColor = basicColorFactory.WHITE
        return GDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo)
    

    # throws Exception
    def mediaShutdown(self) -&gt; None:
        from org.allbinary.media.audio.GDGameSoundsFactory import GDGameSoundsFactory
        from org.allbinary.media.audio.AllBinaryMediaManagerShutdown import AllBinaryMediaManagerShutdown
        from org.allbinary.media.audio.EarlySoundsFactory import EarlySoundsFactory
        self.logUtil.putF(self.commonStrings.START, self, "mediaShutdown - postStopGameCanvasRunnableInterface")
        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance())
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance())
        self.logUtil.putF(self.commonStrings.END, self, "mediaShutdown - postStopGameCanvasRunnableInterface")
    

    def setDisplay(self, newDisplay: Displayable) -&gt; None:
        from javax.microedition.lcdui.Displayable import Displayable
        setattr(self.gameGlobalsFactory, "newDisplaybleTime", int(time.time() * 1000))
        java_super_call(super(), "setDisplay", newDisplay)
    

    # throws Exception
    def startGameCanvasRunnableInterface(self) -&gt; None:
        self.gameGlobalsFactory.newCanvas = True
        java_super_call(super(), "startGameCanvasRunnableInterface")
    

    def commandAction(self, command: Command, displayable2: Displayable) -&gt; None:
        with self._lock:
            return __class__.__dict__["_commandAction_unlocked"].__get__(self, __class__)(command, displayable2)

    def _commandAction_unlocked(self, command: Command, displayable2: Displayable) -&gt; None:
        from org.allbinary.game.GDGameCommandFactory import GDGameCommandFactory
        from javax.microedition.lcdui.Command import Command
        from javax.microedition.lcdui.Displayable import Displayable
        from org.allbinary.canvas.RunnableCanvas import RunnableCanvas
        from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
        from org.allbinary.midlet.MidletStrings import MidletStrings
        try:
            gdGameCommandFactory: GDGameCommandFactory = GDGameCommandFactory.getInstance()
            displayable: Displayable = self.getCurrentDisplayable()
            if isinstance(displayable, RunnableCanvas):
                runnableCanvas: RunnableCanvas = displayable
                runnableCanvas.end2()
            if java_equals(command, gdGameCommandFactory.PHASE1_GD_LAYOUT):
                if java_predicate(self.gameStartTimeHelper, "isTimeTNT"):
                    self.setGDGamePhase1CanvasRunnableInterface()
                else:
                    self.logUtil.putF("Starting Game Too Often", self, MidletStrings.getInstance().COMMAND_ACTION)
            elif java_equals(command, gdGameCommandFactory.TITLE_GD_LAYOUT):
                if java_predicate(self.gameStartTimeHelper, "isTimeTNT"):
                    self.setGDGameTitleCanvasRunnableInterface()
                else:
                    self.logUtil.putF("Starting Game Too Often", self, MidletStrings.getInstance().COMMAND_ACTION)
            else:
                java_super_call(super(), "commandAction", command, displayable2)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, MidletStrings.getInstance().COMMAND_ACTION, e)
            if command is not GameCommandsFactory.getInstance().EXIT_COMMAND:
                self.exitProgress(False)
# from javax.microedition.lcdui.Command import Command
# from javax.microedition.lcdui.Displayable import Displayable
# from org.allbinary.game.canvas.GDGamePhase1Canvas import GDGamePhase1Canvas
# from org.allbinary.game.midlet.GDGamePhase1CanvasRunnable import GDGamePhase1CanvasRunnable
# from org.allbinary.game.canvas.GDGameTitleCanvas import GDGameTitleCanvas
# from org.allbinary.game.midlet.GDGameTitleCanvasRunnable import GDGameTitleCanvasRunnable
# from org.allbinary.canvas.RunnableCanvas import RunnableCanvas
# from org.allbinary.game.canvas.GDGameInputMappingHelpPaintable import GDGameInputMappingHelpPaintable
# from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
# from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
# from org.allbinary.game.layer.GDGameLayerManager import GDGameLayerManager
# from org.allbinary.media.audio.GDGameSoundsFactory import GDGameSoundsFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.GameInfo import GameInfo
# from org.allbinary.game.GameMode import GameMode
# from org.allbinary.game.GameTypeFactory import GameTypeFactory
# from org.allbinary.game.midlet.LicenseCheckRunnableFactory import LicenseCheckRunnableFactory
# from org.allbinary.game.midlet.LicensedDemoSetupFactory import LicensedDemoSetupFactory
# from org.allbinary.game.PlayerTypesFactory import PlayerTypesFactory
# from org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory import HighScoresCanvasNoInputProcessorFactory
# from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
# from org.allbinary.game.identification.GroupFactory import GroupFactory
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.identification.GroupLayerManagerListener import GroupLayerManagerListener
# from org.allbinary.game.midlet.LicenseLevelUtil import LicenseLevelUtil
# from org.allbinary.game.midlet.LicenseLoadingTypeFactory import LicenseLoadingTypeFactory
# from org.allbinary.game.paint.help.HelpPaintable import HelpPaintable
# from org.allbinary.game.score.BasicHighScoresFactory import BasicHighScoresFactory
# from org.allbinary.game.score.NoHighScoresFactory import NoHighScoresFactory
# from org.allbinary.game.score.HighScoresPaintable import HighScoresPaintable
# from org.allbinary.game.score.displayable.HighScoresCanvas import HighScoresCanvas
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.image.opengles.OpenGLESImageExclusionUtil import OpenGLESImageExclusionUtil
# from org.allbinary.logic.StdUtil import StdUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.system.security.licensing.ClientInformationFactory import ClientInformationFactory
# from org.allbinary.media.audio.AllBinaryMediaManagerShutdown import AllBinaryMediaManagerShutdown
# from org.allbinary.media.audio.EarlySoundsFactory import EarlySoundsFactory
# from org.allbinary.midlet.MidletStrings import MidletStrings
# from org.allbinary.thread.PrimaryThreadPool import PrimaryThreadPool
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.util.ABHashtable import ABHashtable


</xsl:text>
</xsl:template>
</xsl:stylesheet>
