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
# package org.allbinary.input.motion.gesture.observer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from org.allbinary.input.motion.gesture.observer.MotionGestureEventListener import MotionGestureEventListener


class GDGameMotionGestureListener(MotionGestureEventListener):

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.rectangleCollisionUtil: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        self.gameLayerDraggedList: BasicArrayList = BasicArrayListD()
    

    def __init__(self) -> None:
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    

    def onEvent(self, eventObject: AllBinaryEventObject) -> None:
        from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
        from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
        ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
    

    def onUpMotionGestureEvent(self, ev: MotionGestureEvent) -> None:
        self.onMotionGestureEvent(ev)
    

    def onDownMotionGestureEvent(self, ev: MotionGestureEvent) -> None:
        self.onMotionGestureEvent(ev)
    

    def onLeftMotionGestureEvent(self, ev: MotionGestureEvent) -> None:
        self.onMotionGestureEvent(ev)
    

    def onRightMotionGestureEvent(self, ev: MotionGestureEvent) -> None:
        self.onMotionGestureEvent(ev)
    

    def onDiagonalDownRightMotionGestureEvent(self, ev: MotionGestureEvent) -> None:
        self.onMotionGestureEvent(ev)
    

    def onDiagonalDownLeftMotionGestureEvent(self, ev: MotionGestureEvent) -> None:
        self.onMotionGestureEvent(ev)
    

    def onDiagonalUpRightMotionGestureEvent(self, ev: MotionGestureEvent) -> None:
        self.onMotionGestureEvent(ev)
    

    def onDiagonalUpLeftMotionGestureEvent(self, ev: MotionGestureEvent) -> None:
        self.onMotionGestureEvent(ev)
    

    def onScrolledMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -> None:
        pass
    

    def onPressedMotionGestureEvent(self, ev: MotionGestureEvent) -> None:
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.graphics.GPoint import GPoint
        abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
        allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        point: GPoint = ev.getCurrentPoint()
        size: int = allBinaryGameLayerManager.getSize()
        draggableGameLayer: CollidableDestroyableDamageableLayer = None
        for index in range(0, size):
            if not (isinstance(allBinaryGameLayerManager.getLayerAt(index), CollidableDestroyableDamageableLayer)):
                continue
            draggableGameLayer = allBinaryGameLayerManager.getLayerAt(index)
            if self.gameLayerDraggedList.size() == 0:
                if draggableGameLayer.isDraggable:
                    if self.rectangleCollisionUtil.isInside(draggableGameLayer.getXP(), draggableGameLayer.getYP(), draggableGameLayer.getX2(), draggableGameLayer.getY2(), point.getX(), point.getY()):
                        draggableGameLayer.isDropped = False
                        draggableGameLayer.isDragged = True
                        self.gameLayerDraggedList.add(draggableGameLayer)
    

    def released(self, ev: MotionGestureEvent) -> None:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.logic.string.StringUtil import StringUtil
        try:
            size: int = self.gameLayerDraggedList.size()
            draggableGameLayer: CollidableDestroyableDamageableLayer = None
            for index in range(0, size):
                draggableGameLayer = self.gameLayerDraggedList.get(index)
                draggableGameLayer.isDragged = False
                draggableGameLayer.isDropped = True
            self.gameLayerDraggedList.clear()
        except Exception as e:
            stringBuffer: StringMaker = StringMaker()
            stringBuffer.append(self.commonStrings.EXCEPTION_LABEL)
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()))
            self.logUtil.put(str(stringBuffer), self, "release", e)
    

    def onMotionGestureEvent(self, ev: MotionGestureEvent) -> None:
        from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.logic.string.StringUtil import StringUtil
        try:
            motionGestureInput: MotionGestureInput = ev.getMotionGesture()
            if motionGestureInput is TouchMotionGestureFactory.getInstance().PRESSED:
                self.onPressedMotionGestureEvent(ev)
            elif motionGestureInput is TouchMotionGestureFactory.getInstance().RELEASED:
                self.released(ev)
        except Exception as e:
            stringBuffer: StringMaker = StringMaker()
            stringBuffer.append(self.commonStrings.EXCEPTION_LABEL)
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()))
            self.logUtil.put(str(stringBuffer), self, "onMotionGestureEvent", e)
# from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
# from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
# from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD


