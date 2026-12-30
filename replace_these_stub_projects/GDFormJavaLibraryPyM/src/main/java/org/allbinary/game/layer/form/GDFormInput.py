# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer.form

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_bases
from org.allbinary.game.input.KeyInterface import KeyInterface
from org.allbinary.game.input.event.DownGameKeyEventListenerInterface import DownGameKeyEventListenerInterface
from org.allbinary.game.input.event.DownKeyEventListenerInterface import DownKeyEventListenerInterface
from org.allbinary.game.input.event.RawKeyEventListener import RawKeyEventListener
from org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener import BaseMotionGestureEventListener


class GDFormInput(*java_bases(KeyInterface, DownGameKeyEventListenerInterface, BaseMotionGestureEventListener, RawKeyEventListener, DownKeyEventListenerInterface)):
    

    def onEventRaw(self, keyCode: int, deviceId: int, repeated: bool) -> None:
        pass
    

    def onEvent(self, eventObject: AllBinaryEventObject) -> None:
        from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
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
    

    def onMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -> None:
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        pass
    

    def onScrolledMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -> None:
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        pass
    

    def keyPressed(self, keyCode: int) -> None:
        pass
    

    def keyReleased(self, keyCode: int) -> None:
        pass
    

    def keyPressedByDevice(self, keyCode: int, deviceId: int) -> None:
        pass
    

    def keyReleasedByDevice(self, keyCode: int, deviceId: int) -> None:
        pass
    

    def reset(self) -> None:
        pass
# from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
# from org.allbinary.game.input.event.GameKeyEventListenerInterface import GameKeyEventListenerInterface
# from org.allbinary.game.input.event.UpGameKeyEventListenerInterface import UpGameKeyEventListenerInterface
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject


