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
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from org.allbinary.game.layer.GDAnimationBehaviorBase import GDAnimationBehaviorBase


@java_inherited_overloads
class GDRotationBehavior(GDAnimationBehaviorBase):
    def _java_defaults(self):
        vars(self).setdefault("frameUtil", None)
        vars(self).setdefault("rotationAnimationInterfaceArrayP", None)

    def _init_fields(self) -> None:
        from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
        from org.allbinary.math.FrameUtil import FrameUtil
        self.frameUtil: FrameUtil = FrameUtil.getInstance()
        self.rotationAnimationInterfaceArrayP: list[RotationAnimation] = NullRotationAnimationFactory.getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    def init(self, gdObject: GDObject, animationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface]) -> list[IndexedAnimation]:
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.animation.RotationAnimation import RotationAnimation
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringMaker import StringMaker
        size: int = len(animationInterfaceFactoryInterfaceArray)
        initIndexedAnimationInterfaceArray: list[RotationAnimation] = [None] * (size)
        for index in range(0, size):
            try:
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index].getInstance(0)
            except Exception as e:
                commonStrings: CommonStrings = CommonStrings.getInstance()
                self.logUtil.put(str(StringMaker().append(str(animationInterfaceFactoryInterfaceArray[index])).append(" index: ").appendint(index)), self, commonStrings.CONSTRUCTOR, e)
                self.logUtil.put(str(gdObject), self, commonStrings.CONSTRUCTOR, e)
        self.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray
        return initIndexedAnimationInterfaceArray
    

    def setAnimationArray(self, rotationAnimationInterfaceArray: list[IndexedAnimation]) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.animation.RotationAnimation import RotationAnimation
        self.rotationAnimationInterfaceArrayP = rotationAnimationInterfaceArray
    

    def getRotationAnimationInterfaceArray(self) -> list[RotationAnimation]:
        from org.allbinary.animation.RotationAnimation import RotationAnimation
        return self.rotationAnimationInterfaceArrayP
    

    # throws Exception
    def set(self, gameLayer: GDGameLayer, gdObject: GDObject) -> None:
        from org.allbinary.game.layout.GDObject import GDObject
        size: int = len(self.rotationAnimationInterfaceArrayP)
        for index in range(0, size):
            self.rotationAnimationInterfaceArrayP[index].setFrame(self.frameUtil.getFrameForAngle(((int(0) + 32768) % 65536 - 32768), 1))
    

    def setRotation(self, gameLayer: GDGameLayer, angleAdjustment: int) -> None:
        from org.allbinary.animation.RotationAnimation import RotationAnimation
        from org.allbinary.game.layout.GDObject import GDObject
        gdObject: GDObject = gameLayer.gdObject
        rotationAnimation: RotationAnimation = None
        rotationAnimation = self.rotationAnimationInterfaceArrayP[gdObject.animation]
        if angleAdjustment > 0:
            value: int = angleAdjustment
            while value > 0:
                rotationAnimation.nextRotation()
                value = value - 1 if value != -32768 else 32767
        else:
            value: int = angleAdjustment
            while value < 0:
                rotationAnimation.previousRotation()
                value = value + 1 if value != 32767 else -32768
    

    def toString(self, gdObject: GDObject, stringBuffer: StringMaker) -> None:
        from org.allbinary.animation.RotationAnimation import RotationAnimation
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.graphics.GraphicsStrings import GraphicsStrings
        from org.allbinary.logic.string.StringMaker import StringMaker
        rotationAnimation: RotationAnimation = self.rotationAnimationInterfaceArrayP[gdObject.animation]
        stringBuffer.append(GraphicsStrings.getInstance().ANGLE).appendint(int(rotationAnimation.getAngleInfoP().getAngle()))
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
# from org.allbinary.animation.RotationAnimation import RotationAnimation
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.graphics.GraphicsStrings import GraphicsStrings
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.math.FrameUtil import FrameUtil


