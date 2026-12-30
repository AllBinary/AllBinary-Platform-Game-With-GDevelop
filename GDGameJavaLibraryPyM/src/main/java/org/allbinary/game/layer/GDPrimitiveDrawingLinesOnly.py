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
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.animation.Animation import Animation


@java_inherited_overloads
class GDPrimitiveDrawingLinesOnly(Animation):
    def _java_defaults(self):
        vars(self).setdefault("logUtil", None)
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("NULL_ALLBINARY_LAYER", None)
        vars(self).setdefault("colorAnimation", None)
        vars(self).setdefault("linePathAnimation", None)
        vars(self).setdefault("pointList", None)

    def _init_fields(self) -> None:
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.NULL_ALLBINARY_LAYER: AllBinaryLayer = AllBinaryLayer.NULL_ALLBINARY_LAYER
        self.colorAnimation: Animation = Animation()
        self.linePathAnimation: LinePathAnimation = LinePathAnimation()
        self.pointList: BasicArrayList = BasicArrayListD()

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    def nextFrame(self) -> None:
        pass
    

    def clear(self) -> None:
        self.pointList.clear()
    

    def addFillColor(self, basicColor: BasicColor) -> None:
        from org.allbinary.graphics.color.BasicColor import BasicColor
        self.colorAnimation.setBasicColorP(basicColor)
    

    def addLineV2(self, x: int, y: int, x2: int, y2: int, thickness: int) -> None:
        self.pointList.add(self.pointFactory.createXY(x, y))
        self.pointList.add(self.pointFactory.createXY(x2, y2))
    

    def paintXY(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.graphics.GPoint import GPoint
        self.colorAnimation.paintXY(graphics, x, y)
        size: int = self.pointList.size()
        point: GPoint = None
        nextPoint: GPoint = None
        for index in range(1, size, 2):
            point = self.pointList.get((_jw if (_jw := index - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            nextPoint = self.pointList.get(index)
            self.linePathAnimation.paint(graphics, point, nextPoint, self.NULL_ALLBINARY_LAYER)
    

    def paintThreedXYZ(self, graphics: Graphics, x: int, y: int, z: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        pass
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
from org.allbinary.game.layer.LinePathAnimation import LinePathAnimation


