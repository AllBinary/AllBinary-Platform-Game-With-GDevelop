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
# package org.allbinary.game.layer.form

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_bases
from org.allbinary.game.layer.form.GDItemAnimationBehavior import GDItemAnimationBehavior
from org.allbinary.game.layer.form.GDGameLayerItemStateListener import GDGameLayerItemStateListener


@java_inherited_overloads
class GDTextInputAnimationBehavior(*java_bases(GDItemAnimationBehavior, GDGameLayerItemStateListener)):
    

    def __init__(self) -> None:
        super().__init__()
    

    def init(self, gdObject: GDObject, animationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface]) -> list[IndexedAnimation]:
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.game.layout.GDObject import GDObject
        raise RuntimeError()
    

    def setAnimationArray(self, animationArray: list[IndexedAnimation]) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        pass
    

    def add(self, gameLayer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        pass
    

    def itemStateChanged(self, gameLayerAsItem: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        pass
    

    def onMotionGestureEvent(self, motionGestureEvent: MotionGestureEvent) -> None:
        from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
        pass
    

    def keyPressed(self, keyCode: int) -> None:
        pass
    

    def setFocus(self, hasFocus: bool) -> None:
        pass
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent


