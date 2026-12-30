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
# package org.allbinary.animation.compound

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.animation.IndexedAnimation import IndexedAnimation


#Similar to Slider
@java_inherited_overloads
class ScrollBarAnimation(IndexedAnimation):
    def _java_defaults(self):
        vars(self).setdefault("animationInterfaceArray", None)
        vars(self).setdefault("width", 0)
        vars(self).setdefault("height", 0)
        vars(self).setdefault("dy", 0)
        vars(self).setdefault("value", 0)
        vars(self).setdefault("hasFocus", False)

    def _init_fields(self) -> None:
        if "animationInterfaceArray" not in vars(self): self.animationInterfaceArray: list[IndexedAnimation] = None
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "dy" not in vars(self): self.dy: int = 0
        if "value" not in vars(self): self.value: int = 0
        if "hasFocus" not in vars(self): self.hasFocus: bool = False
    

    def __init__(self, animationInterfaceArray: list[IndexedAnimation], width: int, height: int, animationBehavior: AnimationBehavior) -> None:
        __class__._java_defaults(self)
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        super().__init__(animationBehavior)
        __class__._init_fields(self)
        self.animationInterfaceArray = animationInterfaceArray
        self.dy = self.animationInterfaceArray[3].getDy()
        self.width = width
        self.height = height
    

    def dxhack(self) -> int:
        from org.allbinary.J2MEUtil import J2MEUtil
        if java_predicate(J2MEUtil, "isHTML"):
            return java_idiv((_jw if (_jw := self.height * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3)
        else:
            return self.height
    

    def setFrame(self, frameIndex: int) -> None:
        index = len(self.animationInterfaceArray)
        while (index := index - 1 if index > -1073741823 else (index - 1 if index != -2147483648 else 2147483647)) >= 0:
            self.animationInterfaceArray[index].setFrame(frameIndex)
    

    def getFrame(self) -> int:
        return self.animationInterfaceArray[0].getFrame()
    

    def getSize(self) -> int:
        return self.animationInterfaceArray[0].getSize()
    

    def previousFrame(self) -> None:
        index = len(self.animationInterfaceArray)
        while (index := index - 1 if index > -1073741823 else (index - 1 if index != -2147483648 else 2147483647)) >= 0:
            self.animationInterfaceArray[index].previousFrame()
    

    def setSequence(self, sequence: list[int]) -> None:
        pass
    

    def getSequence(self) -> list[int]:
        from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
        return PrimitiveIntUtil.getArrayInstance()
    

    # throws Exception
    def nextFrame(self) -> None:
        index = len(self.animationInterfaceArray)
        while (index := index - 1 if index > -1073741823 else (index - 1 if index != -2147483648 else 2147483647)) >= 0:
            self.animationInterfaceArray[index].nextFrame()
    

    def paintXY(self, graphics: Graphics, x: int, y: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        size: int = len(self.animationInterfaceArray)
        for index in range(0, size):
            self.animationInterfaceArray[index].paintXY(graphics, x, y)
    

    def paintThreedXYZ(self, graphics: Graphics, x: int, y: int, z: int) -> None:
        from javax.microedition.lcdui.Graphics import Graphics
        size: int = len(self.animationInterfaceArray)
        for index in range(0, size):
            self.animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z)
    

    def getAnimationInterfaceArray(self) -> list[IndexedAnimation]:
        return self.animationInterfaceArray
    

    def setAnimationInterfaceArray(self, animationInterfaceArray: list[IndexedAnimation]) -> None:
        self.animationInterfaceArray = animationInterfaceArray
    

    def setValue(self, value: int) -> None:
        if value >= 0 and value < 101:
            self.value = value
            newDy: int = (_jw if (_jw := self.dy + (java_idiv((_jw if (_jw := value * self.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.animationInterfaceArray[3].setDy(newDy)
    

    def setValue2(self, thumbY: int) -> None:
        usedThumbX: int = thumbY
        maxY: int = self.height
        if thumbY >= self.dy and thumbY < (_jw if (_jw := self.dy + self.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            pass
        elif thumbY < 0:
            usedThumbX = 0
        elif thumbY > maxY:
            usedThumbX = maxY
        value: int = (java_idiv((_jw if (_jw := 100 * usedThumbX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.height))
        if value > 100:
            value = 100
        self.setValue(value)
    

    def getThumbDy(self) -> int:
        return self.animationInterfaceArray[3].getDy()
    

    def getThumbHeight(self) -> int:
        return self.animationInterfaceArray[3].getHeight()
    

    def getValue(self) -> int:
        return self.value
    

    def setFocus(self, hasFocus: bool) -> None:
        self.hasFocus = hasFocus
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil


