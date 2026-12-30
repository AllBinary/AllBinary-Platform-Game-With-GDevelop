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

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


class GDAnimationBehaviorBase:
    instance: GDAnimationBehaviorBase = None

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDAnimationBehaviorBase:
        return GDAnimationBehaviorBase.instance
    

    def init(self, gdObject: GDObject, animationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface]) -> list[IndexedAnimation]:
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringMaker import StringMaker
        size: int = len(animationInterfaceFactoryInterfaceArray)
        initIndexedAnimationInterfaceArray: list[IndexedAnimation] = [None] * (size)
        for index in range(0, size):
            try:
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index].getInstance(hash(gdObject))
            except Exception as e:
                commonStrings: CommonStrings = CommonStrings.getInstance()
                self.logUtil.put(str(StringMaker().append(str(animationInterfaceFactoryInterfaceArray[index])).append(" index: ").appendint(index)), self, commonStrings.CONSTRUCTOR, e)
                self.logUtil.put(str(gdObject), self, commonStrings.CONSTRUCTOR, e)
        return initIndexedAnimationInterfaceArray
    

    def setAnimationArray(self, rotationAnimationInterfaceArray: list[IndexedAnimation]) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        pass
    

    def hasFocus(self) -> bool:
        return False
    

    def setFocus(self, focused: bool) -> None:
        pass
    

    def add(self, gameLayer: GDGameLayer) -> None:
        pass
    

    # throws Exception
    def set(self, gameLayer: GDGameLayer, gdObject: GDObject) -> None:
        from org.allbinary.game.layout.GDObject import GDObject
        pass
    

    def setRotation(self, gameLayer: GDGameLayer, angleAdjustment: int) -> None:
        pass
    

    def animate(self, gdObject: GDObject, initIndexedAnimationInterfaceArray: list[IndexedAnimation], timeDelta: long) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.game.layout.GDObject import GDObject
        pass
    

    def toString(self, gdObject: GDObject, stringBuffer: StringMaker) -> None:
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.logic.string.StringMaker import StringMaker
        pass
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.communication.log.LogUtil import LogUtil


def _GDAnimationBehaviorBase_instance() -> object:
    return GDAnimationBehaviorBase()

lazy_static(GDAnimationBehaviorBase, "instance", _GDAnimationBehaviorBase_instance)

