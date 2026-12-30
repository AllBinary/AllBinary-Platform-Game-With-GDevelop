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
# package org.allbinary.game

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


#Similar to DemoRunnable
class StartRunnable(object):

    def _init_fields(self) -> None:
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        if "demoGameMidlet" not in vars(self): self.demoGameMidlet: DemoGameMidlet = None
        if "startDemoGameMidletEvent" not in vars(self): self.startDemoGameMidletEvent: DemoGameMidletEvent = None
    

    def __init__(self, demoGameMidlet: DemoGameMidlet) -> None:
        from org.allbinary.game.midlet.DemoGameMidlet import DemoGameMidlet
        from org.allbinary.game.midlet.DemoGameMidletEvent import DemoGameMidletEvent
        from org.allbinary.game.midlet.DemoGameMidletStateFactory import DemoGameMidletStateFactory
        __class__._init_fields(self)
        self.demoGameMidlet = demoGameMidlet
        self.startDemoGameMidletEvent = DemoGameMidletEvent(self.demoGameMidlet, DemoGameMidletStateFactory.getInstance().START_DEMO)
    

    def run(self) -> None:
        from org.allbinary.game.midlet.DemoGameMidletEventHandler import DemoGameMidletEventHandler
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
        from org.allbinary.string.CommonLabels import CommonLabels
        try:
            self.logUtil.putF((_js if (_js := CommonLabels.getInstance().START_LABEL) is not None else "null") + "GameCanvasRunnableInterface", self, self.commonStrings.RUN)
            self.demoGameMidlet.commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance())
            self.demoGameMidlet.setGameCanvasRunnableInterface(self.demoGameMidlet.createDemoGameCanvasRunnableInterface())
            self.demoGameMidlet.demoSetup()
            DemoGameMidletEventHandler.getInstance().fireEvent(self.startDemoGameMidletEvent)
            self.demoGameMidlet.startGameCanvasRunnableInterface()
            self.demoGameMidlet.postDemoSetup()
            self.logUtil.putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
# from org.allbinary.game.midlet.DemoGameMidlet import DemoGameMidlet
# from org.allbinary.game.midlet.DemoGameMidletEvent import DemoGameMidletEvent
# from org.allbinary.game.midlet.DemoGameMidletEventHandler import DemoGameMidletEventHandler
# from org.allbinary.game.midlet.DemoGameMidletStateFactory import DemoGameMidletStateFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
# from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
# from org.allbinary.string.CommonLabels import CommonLabels


