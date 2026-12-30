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
# package org.allbinary.game.layout

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDNode:

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.thread.NullRunnable import NullRunnable
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.nodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
        self.currentRunnable: object = NullRunnable.getInstance()
        if "matchedForElse" not in vars(self): self.matchedForElse: bool = False
        if "name" not in vars(self): self.name: int = 0
    

    def __init__(self, name: int) -> None:
        __class__._init_fields(self)
        self.name = name
        self.init()
    

    def init(self) -> None:
        pass
    

    def reset(self) -> None:
        from org.allbinary.thread.NullRunnable import NullRunnable
        self.currentRunnable = NullRunnable.getInstance()
    

    # throws Exception
    def process(self) -> bool:
        return True
    

    def processExtensionParams(self, objecArray: list[object], intArray: list[int], longArray: list[int], floatArray: list[float]) -> bool:
        return True
    

    def processStats(self) -> None:
        self.nodeStatsFactory.push(2, self.name)
    

    def processStatsE(self) -> None:
        self.nodeStatsFactory.push(3, self.name)
    

    # throws Exception
    def processReleased_j0(self) -> bool:
        self.processReleasedStats()
        return True
    

    def processReleasedStats_j0(self) -> None:
        self.nodeStatsFactory.push(4, self.name)
    

    # throws Exception
    def processGameKey(self, gameKeyEvent: GameKeyEvent) -> bool:
        from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
        return False
    

    # throws Exception
    # Java overloaded method with the same parameter count: Python keeps the last definition
    def processReleased_j1_1(self, gameKeyEvent: GameKeyEvent) -> bool:
        from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
        return False
    

    # throws Exception
    def processKeyAsInteger(self, keyAsInteger: int) -> bool:
        return False
    

    # throws Exception
    # Java overloaded method with the same parameter count: Python keeps the last definition
    def processReleased_j1_2(self, keyAsInteger: int) -> bool:
        return False

    def processReleased(self, *args):
        if len(args) == 1 and True and (args[0] is None or any(base.__name__ == "GameKeyEvent" for base in type(args[0]).__mro__)):
            return __class__.__dict__["processReleased_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["processReleased_j1_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("processReleased_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().processReleased(*args)
    

    # throws Exception
    def processMotion(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -> bool:
        from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        return False
    

    # throws Exception
    def processScrolling(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -> bool:
        from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        return False
    

    def processMotionStats(self, motionGestureEvent: MotionGestureEvent) -> None:
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        self.nodeStatsFactory.push(5, self.name)
    

    # throws Exception
    def processIndex(self, index: int) -> bool:
        return False
    

    # throws Exception
    def processIndexStats(self, index: int) -> None:
        self.nodeStatsFactory.push(6, self.name)
    

    # throws Exception
    def processEnd(self) -> None:
        pass
    

    # throws Exception
    def processIndexEnd(self, index: int, createIndex: int) -> None:
        pass
    

    # throws Exception
    def processEndStats(self) -> None:
        self.nodeStatsFactory.push(7, self.name)
    

    # throws Exception
    def processCreate(self) -> bool:
        if True:
            raise RuntimeError()
        return True
    

    # throws Exception
    def processCreateWithGDObject(self, gdObject: GDObject) -> bool:
        if True:
            raise RuntimeError()
        return True
    

    # throws Exception
    def processCreateByName(self, gdObject: GDObject, createString: str, createIndex: int) -> bool:
        if True:
            raise RuntimeError()
        return True
    

    # throws Exception
    def processCreateGD(self, gameLayerArray: list[GDGameLayer]) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if True:
            raise RuntimeError()
        return True
    

    def processCreateStats(self, gdObject: GDObject) -> None:
        self.nodeStatsFactory.push(10, self.name)
    

    def processReleasedStats_j1(self, gdObject: GDObject) -> None:
        self.nodeStatsFactory.push(11, self.name)

    def processReleasedStats(self, *args):
        implementation = __class__.__dict__.get("processReleasedStats_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().processReleasedStats(*args)
    

    # throws Exception
    def processGD(self, gameLayerArray: list[GDGameLayer]) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.processGDStats(gameLayerArray)
        return False
    

    def processGDStats(self, gameLayerArray: list[GDGameLayer]) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.nodeStatsFactory.push(14, self.name)
    

    def processGDGameLayer(self, gameLayer: GDGameLayer, x: int, y: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        raise RuntimeError()
    

    def processGDObject(self, gdObject: GDObject, x: int, y: int) -> None:
        raise RuntimeError()
    

    # throws Exception
    def processSub(self) -> None:
        raise RuntimeError()
    

    # throws Exception
    def processMotionSub(self, motionGestureEvent: MotionGestureEvent, lastMotionGestureInput: MotionGestureInput) -> None:
        from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        raise RuntimeError()
    

    # throws Exception
    def processArraySub(self, gameLayerArray: list[GDGameLayer]) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        raise RuntimeError()
    

    # throws Exception
    def processC(self) -> bool:
        raise RuntimeError()
    

    def getReturnValue(self) -> object:
        from org.allbinary.logic.NullUtil import NullUtil
        return NullUtil.getInstance().NULL_OBJECT
    

    def getName(self) -> int:
        return self.name
# from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.thread.NullRunnable import NullRunnable
from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory


