# Generated Code Do Not Modify
# package org.allbinary.game.layer.form

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_bases
from org.allbinary.game.input.event.DownKeyEventListenerInterface import DownKeyEventListenerInterface
from org.allbinary.game.input.event.RawKeyEventListener import RawKeyEventListener


class GDForm(*java_bases(RawKeyEventListener, DownKeyEventListenerInterface)):
    

    def __init__(self) -> None:
        pass
    

    def onEventRaw(self, keyCode: int, deviceId: int, repeated: bool) -> None:
        pass
    

    def submit(self) -> None:
        pass
    

    def open(self) -> None:
        pass
    

    # throws Exception
    def close(self) -> None:
        pass
    

    def onMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -> None:
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        pass
    

    def onPressGameKeyEvent(self, gameKeyEvent: GameKeyEvent) -> None:
        from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
        pass
    

    def onDownGameKeyEvent(self, gameKeyEvent: GameKeyEvent) -> None:
        from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
        pass
    

    # throws Exception
    def onDownKeyEvent(self, keyInteger: GameKeyEvent) -> None:
        from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
        pass
    

    # throws Exception
    def onDownKey(self, keyInteger: int) -> None:
        pass
    

    def onUpGameKeyEvent(self, gameKeyEvent: GameKeyEvent) -> None:
        from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
        pass
    

    def onEvent(self, eventObject: AllBinaryEventObject) -> None:
        from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
        pass
    

    def append(self, gameLayerAsItem: GDGameLayer) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return -1
    

    def delete(self, itemNum: int) -> None:
        pass
    

    def deleteAll(self) -> None:
        pass
    

    def get(self, itemNum: int) -> GDGameLayer:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        raise RuntimeError()
    

    def getHeight(self) -> int:
        return -1
    

    def getWidth(self) -> int:
        return -1
    

    def insert(self, itemNum: int, gameLayerAsItem: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        pass
    

    def set(self, itemNum: int, gameLayerAsItem: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        pass
    

    def setItemStateListener(self, iListener: GDGameLayerItemStateListener) -> None:
        pass
    

    def size(self) -> int:
        return 0
    

    def fireItemStateListener_j1(self, gameLayerAsItem: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        pass
    

    def fireItemStateListener_j0(self) -> None:
        pass

    def fireItemStateListener(self, *args):
        implementation = __class__.__dict__.get("fireItemStateListener_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().fireItemStateListener(*args)
    

    def hideNotify(self) -> None:
        pass
    

    def keyPressed(self, keyCode: int) -> None:
        pass
    

    def keyReleased(self, keyCode: int) -> None:
        pass
    

    def keyRepeated(self, keyCode: int) -> None:
        pass
    

    def keyPressedByDevice(self, keyCode: int, deviceId: int) -> None:
        pass
    

    def keyReleasedByDevice(self, keyCode: int, deviceId: int) -> None:
        pass
    

    def showNotify(self) -> None:
        pass
    

    def traverse(self, keyCode: int, top: int, bottom: int) -> int:
        return -1
    

    def getTopVisibleIndex(self, top: int) -> int:
        return -1
    

    def getBottomVisibleIndex(self, bottom: int) -> int:
        return -1
    

    def getHeightToItem(self, itemIndex: int) -> int:
        return -1
    

    def reset(self) -> None:
        pass
# from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject


