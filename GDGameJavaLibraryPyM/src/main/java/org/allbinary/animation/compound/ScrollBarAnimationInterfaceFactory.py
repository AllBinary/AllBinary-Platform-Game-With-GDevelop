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
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.animation.compound.CompoundAnimationInterfaceFactory import CompoundAnimationInterfaceFactory


@java_inherited_overloads
class ScrollBarAnimationInterfaceFactory(CompoundAnimationInterfaceFactory):
    def _java_defaults(self):
        vars(self).setdefault("width", 0)
        vars(self).setdefault("height", 0)
        vars(self).setdefault("scaleProperties", None)

    def _init_fields(self) -> None:
        from org.allbinary.media.ScaleProperties import ScaleProperties
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
        self.scaleProperties: ScaleProperties = ScaleProperties.instance
    

    def __init__(self, basicAnimationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface], width: int, height: int, animationBehaviorFactory: AnimationBehaviorFactory) -> None:
        __class__._java_defaults(self)
        from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        super().__init__(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        __class__._init_fields(self)
        self.width = width
        self.height = height
    

    def createArray(self, size: int) -> list[Animation]:
        from org.allbinary.animation.Animation import Animation
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        return [None] * (size)
    

    def createAnimation(self, animationInterfaceArray: list[Animation]) -> Animation:
        from org.allbinary.animation.compound.ScrollBarAnimation import ScrollBarAnimation
        from org.allbinary.animation.Animation import Animation
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        return ScrollBarAnimation(animationInterfaceArray, self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight, self.animationBehaviorFactory.getOrCreateInstance())
    

    def setInitialScale(self, scaleProperties: ScaleProperties) -> None:
        from org.allbinary.media.ScaleProperties import ScaleProperties
        self.scaleProperties = scaleProperties
# from org.allbinary.animation.Animation import Animation
# from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.media.ScaleProperties import ScaleProperties


