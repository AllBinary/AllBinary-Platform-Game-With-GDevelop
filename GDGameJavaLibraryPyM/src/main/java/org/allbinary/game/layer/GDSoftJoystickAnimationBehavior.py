# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.layer.GDAnimationBehaviorBase import GDAnimationBehaviorBase


@java_inherited_overloads
class GDSoftJoystickAnimationBehavior(GDAnimationBehaviorBase):
    def _java_defaults(self):
        vars(self).setdefault("touchMotionGestureFactory", None)
        vars(self).setdefault("initialX", 0)
        vars(self).setdefault("initialY", 0)

    def _init_fields(self) -> None:
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        if "initialX" not in vars(self): self.initialX: int = 0
        if "initialY" not in vars(self): self.initialY: int = 0

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    def init(self, gdObject: GDObject, animationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface]) -> list[IndexedAnimation]:
        from org.allbinary.animation.Animation import Animation
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation import SimultaneousCompoundIndexedAnimation
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.game.layout.GDObject import GDObject
        indexedAnimationArray: list[IndexedAnimation] = java_super_call(super(), "init", gdObject, animationInterfaceFactoryInterfaceArray)
        simultaneousCompoundIndexedAnimation: SimultaneousCompoundIndexedAnimation = indexedAnimationArray[0]
        animation: Animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1]
        if java_predicate(GDConfig.getInstance(), "isFingerControls"):
            animation.setDx(int(gdObject.width) >> (int(2) & 31))
            animation.setDy(int(gdObject.height) >> (int(2) & 31))
        self.initialX = animation.getDx()
        self.initialY = animation.getDy()
        return indexedAnimationArray
    

    # throws Exception
    def set(self, gameLayer: GDGameLayer, gdObject: GDObject) -> None:
        from org.allbinary.animation.Animation import Animation
        from org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation import SimultaneousCompoundIndexedAnimation
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.graphics.PointFactory import PointFactory
        simultaneousCompoundIndexedAnimation: SimultaneousCompoundIndexedAnimation = gameLayer.getIndexedAnimationInterfaceArray()[0]
        animation: Animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1]
        softJoystickInterface: SoftJoystickInterface = gdObject
        point: GPoint = softJoystickInterface.getPoint()
        if point is PointFactory.getInstance().ZERO_ZERO:
            animation.setDx(self.initialX)
            animation.setDy(self.initialY)
        else:
            animation.setDx(point.getX() - gameLayer.getXP() - (gameLayer.getWidth() >> 2))
            animation.setDy(point.getY() - gameLayer.getYP() - (gameLayer.getHeight() >> 2))
# from org.allbinary.animation.Animation import Animation
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation import SimultaneousCompoundIndexedAnimation
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory


