# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.input.motion.gesture.observer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener import BaseMotionGestureEventListener


class GDMotionGestureEventListener(BaseMotionGestureEventListener):
    NULL_GD_MOTION_GESTURE_EVENT_LISTENER: GDMotionGestureEventListener = None

    def _init_fields(self) -> None:
        self.initialized: bool = False

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def onEvent(self, eventObject: AllBinaryEventObject) -> None:
        from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
        pass
    

    def onMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -> None:
        pass
    

    def onScrolledMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -> None:
        pass
# from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject


def _GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER() -> object:
    return GDMotionGestureEventListener()

lazy_static(GDMotionGestureEventListener, "NULL_GD_MOTION_GESTURE_EVENT_LISTENER", _GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER)

