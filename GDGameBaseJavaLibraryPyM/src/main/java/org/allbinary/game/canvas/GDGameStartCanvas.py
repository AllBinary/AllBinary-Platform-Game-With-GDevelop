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

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.displayable.canvas.DemoCanvas import DemoCanvas


@java_inherited_overloads
class GDGameStartCanvas(DemoCanvas):
    def _java_defaults(self):
        vars(self).setdefault("WAIT", 0)

    def _init_fields(self) -> None:
        from org.allbinary.game.configuration.GameSpeed import GameSpeed
        self.WAIT: int = ((GameSpeed.getInstance().getDelay() * 3) >> 1)
    

    def __init__(self, abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener) -> None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD0SpecialAnimation import GD0SpecialAnimation
        from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
        from javax.microedition.lcdui.CommandListener import CommandListener
        from org.allbinary.game.init.GDGameStaticInitializerFactory import GDGameStaticInitializerFactory
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.score.BasicHighScoresFactory import BasicHighScoresFactory
        from org.allbinary.graphics.paint.NullInitUpdatePaintable import NullInitUpdatePaintable
        from org.allbinary.graphics.paint.NullPaintable import NullPaintable
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        super().__init__(abeClientInformation, commandListener, BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance()), NullPaintable.getInstance(), NullInitUpdatePaintable.getInstance(), GDGameStaticInitializerFactory(), False)
        __class__._init_fields(self)
        self.setWait(self.WAIT)
        GD0SpecialAnimation.getInstance(self, AllBinaryGameLayerManager.getNullInstance())
    

    # throws Exception
    def initPostPaint(self) -> None:
        from org.allbinary.game.canvas.GD0SpecialAnimation import GD0SpecialAnimation
        from org.allbinary.game.canvas.GDGameMenuPaintable import GDGameMenuPaintable
        from org.allbinary.game.paint.ColorFillPaintableFactory import ColorFillPaintableFactory
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.graphics.form.FormPaintable import FormPaintable
        self.setBasicGameDemoPaintable(GDGameMenuPaintable(FormPaintable(self.getMenuForm())))
        self.setSpecialAnimationInterface(GD0SpecialAnimation.getInstance())
        self.setDefaultPaintableInterface(ColorFillPaintableFactory.getInstance().getInstance(BasicColorFactory.getInstance().RED, False))
    

    def getNextRandom(self) -> int:
        from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
        PreLogUtil.put("******************Demo Next Random Is Always 1", self, "getNextRandom")
        return 1
    

    # throws Exception
    def createGameLayerManager(self, randomValue: int) -> AllBinaryGameLayerManager:
        from org.allbinary.game.layer.GDGameLayerManager import GDGameLayerManager
        from org.allbinary.game.GameInfo import GameInfo
        from org.allbinary.game.GameMode import GameMode
        from org.allbinary.game.GameTypeFactory import GameTypeFactory
        from org.allbinary.game.PlayerTypesFactory import PlayerTypesFactory
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        gameInfo: GameInfo = GameInfo(GameTypeFactory.getInstance().BOT, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, GDGameLayerManager.MAX_LEVEL, randomValue)
        basicColorFactory: BasicColorFactory = BasicColorFactory.getInstance()
        return GDGameLayerManager(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo)
    

    # throws Exception
    def createRunnable(self, randomValue: int) -> GameCanvasRunnableInterface:
        from org.allbinary.game.canvas.GDGameGameCanvas import GDGameGameCanvas
        from javax.microedition.lcdui.NullCommandListener import NullCommandListener
        from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
        return GDGameGameCanvas(self.abeClientInformation, NullCommandListener.NULL_COMMAND_LISTENER, self.createGameLayerManager(self.getNextRandom()))
# from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
# from org.allbinary.game.canvas.GDGameMenuPaintable import GDGameMenuPaintable
# from javax.microedition.lcdui.CommandListener import CommandListener
# from javax.microedition.lcdui.NullCommandListener import NullCommandListener
# from org.allbinary.game.init.GDGameStaticInitializerFactory import GDGameStaticInitializerFactory
# from org.allbinary.game.layer.GDGameLayerManager import GDGameLayerManager
# from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
# from org.allbinary.game.GameInfo import GameInfo
# from org.allbinary.game.GameMode import GameMode
# from org.allbinary.game.GameTypeFactory import GameTypeFactory
# from org.allbinary.game.PlayerTypesFactory import PlayerTypesFactory
# from org.allbinary.game.configuration.GameSpeed import GameSpeed
# from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.paint.ColorFillPaintableFactory import ColorFillPaintableFactory
# from org.allbinary.game.score.BasicHighScoresFactory import BasicHighScoresFactory
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.form.FormPaintable import FormPaintable
# from org.allbinary.graphics.paint.NullInitUpdatePaintable import NullInitUpdatePaintable
# from org.allbinary.graphics.paint.NullPaintable import NullPaintable
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface


