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
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from org.allbinary.animation.IndexedAnimation import IndexedAnimation


#Similar to ScollBar
@java_inherited_overloads
class SliderAnimation(IndexedAnimation):
    def _java_defaults(self):
        vars(self).setdefault("animationInterfaceArray", None)
        vars(self).setdefault("width", 0)
        vars(self).setdefault("height", 0)
        vars(self).setdefault("dx", 0)
        vars(self).setdefault("value", 0)
        vars(self).setdefault("hasFocus", False)

    def _init_fields(self) -> None:
        if "animationInterfaceArray" not in vars(self): self.animationInterfaceArray: list[IndexedAnimation] = None
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        if "dx" not in vars(self): self.dx: int = 0
        if "value" not in vars(self): self.value: int = 0
        if "hasFocus" not in vars(self): self.hasFocus: bool = False
    

    def __init__(self, animationInterfaceArray: list[IndexedAnimation], width: int, height: int, animationBehavior: AnimationBehavior) -> None:
        __class__._java_defaults(self)
        from org.allbinary.animation.Animation import Animation
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.game.layer.SWTUtil import SWTUtil
        super().__init__(animationBehavior)
        __class__._init_fields(self)
        self.animationInterfaceArray = animationInterfaceArray
        self.dx = self.animationInterfaceArray[3].getDx()
        self.width = width
        self.height = height
        animation: Animation = self.animationInterfaceArray[4]
        if SWTUtil.isSWT:
            h: int = self.dxhack()
            animation.setDy((_jw if (_jw := java_idiv((_jw if (_jw := -h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3) * 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        else:
            h: int = self.dxhack()
            animation.setDy((_jw if (_jw := (_jw if (_jw := -h) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (java_idiv(h, 10))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    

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
        from org.allbinary.animation.text.CustomTextAnimation import CustomTextAnimation
        if value >= 0 and value < 101:
            self.value = value
            newDx: int = (_jw if (_jw := self.dx + (java_idiv((_jw if (_jw := value * self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.animationInterfaceArray[3].setDx(newDx)
            customTextAnimation: CustomTextAnimation = (self.animationInterfaceArray[4])
            customTextAnimation.setText(java_str(self.value))
            customTextAnimation.setDx((_jw if (_jw := newDx + (java_idiv(self.getThumbWidth(), 2))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (java_divide(customTextAnimation.getWidth(), 2)))
    

    def setValue2(self, thumbX: int) -> None:
        usedThumbX: int = thumbX
        maxX: int = self.width
        if thumbX >= self.dx and thumbX < (_jw if (_jw := self.dx + self.width) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            pass
        elif thumbX < 0:
            usedThumbX = 0
        elif thumbX > maxX:
            usedThumbX = maxX
        value: int = (java_idiv((_jw if (_jw := 100 * usedThumbX) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width))
        if value > 100:
            value = 100
        self.setValue(value)
    

    def getThumbDx(self) -> int:
        return self.animationInterfaceArray[3].getDx()
    

    def getThumbWidth(self) -> int:
        return self.animationInterfaceArray[3].getWidth()
    

    def getValue(self) -> int:
        return self.value
    

    def setFocus(self, hasFocus: bool) -> None:
        self.hasFocus = hasFocus
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.animation.Animation import Animation
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.text.CustomTextAnimation import CustomTextAnimation
# from org.allbinary.game.layer.SWTUtil import SWTUtil
# from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil


