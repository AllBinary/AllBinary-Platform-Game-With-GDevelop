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
class GDRectOnlyPrimitiveDrawing(Animation):
    def _java_defaults(self):
        vars(self).setdefault("logUtil", None)
        vars(self).setdefault("rectangleFilledAnimation", None)
        vars(self).setdefault("x", 0)
        vars(self).setdefault("y", 0)

    def _init_fields(self) -> None:
        from org.allbinary.animation.vector.ARectangleFilledAnimation import ARectangleFilledAnimation
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.rectangleFilledAnimation: ARectangleFilledAnimation = ARectangleFilledAnimation()
        if "x" not in vars(self): self.x: int = 0
        if "y" not in vars(self): self.y: int = 0

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    def nextFrame(self) -> None:
        pass
    

    def addFillColor(self, basicColor: BasicColor) -> None:
        from org.allbinary.graphics.color.BasicColor import BasicColor
        self.rectangleFilledAnimation.setBasicColorP(basicColor)
    

    def addFillRectangle(self, x: int, y: int, x2: int, y2: int) -> None:
        self.rectangleFilledAnimation.x = x
        self.rectangleFilledAnimation.y = y
        self.rectangleFilledAnimation.setWidth((_jw if (_jw := x2 - x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        self.rectangleFilledAnimation.setHeight((_jw if (_jw := y2 - y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

    def paintXY(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        self.rectangleFilledAnimation.paintXY(graphics, self.x, self.y)
    

    def paintThreedXYZ(self, graphics: Graphics, x: int, y: int, z: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        pass
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.animation.vector.ARectangleFilledAnimation import ARectangleFilledAnimation
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.logic.communication.log.LogUtil import LogUtil


