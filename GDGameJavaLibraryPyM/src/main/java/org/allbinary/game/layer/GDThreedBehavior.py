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

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.layer.GDTwodBehavior import GDTwodBehavior


@java_inherited_overloads
class GDThreedBehavior(GDTwodBehavior):
    def _java_defaults(self):
        vars(self).setdefault("rotationAnimationInterfaceArray", None)
        vars(self).setdefault("rotationRemainderZ", 0.0)

    def _init_fields(self) -> None:
        if "rotationAnimationInterfaceArray" not in vars(self): self.rotationAnimationInterfaceArray: list[RotationAnimation] = None
        if "rotationRemainderZ" not in vars(self): self.rotationRemainderZ: float = 0.0
    

    def __init__(self, animationBehavior: GDAnimationBehaviorBase, rotationAnimationInterfaceArray: list[RotationAnimation]) -> None:
        __class__._java_defaults(self)
        from org.allbinary.animation.RotationAnimation import RotationAnimation
        super().__init__(animationBehavior)
        __class__._init_fields(self)
        self.rotationAnimationInterfaceArray = rotationAnimationInterfaceArray
    

    # throws Exception
    def reset(self, gameLayer: GDGameLayer, gdObject: GDObject) -> None:
        from org.allbinary.game.layout.GDObject import GDObject
        java_super_call(super(), "reset", gameLayer, gdObject)
        self.rotationRemainderZ = 0.0
    

    def updateRotation(self, gameLayer: GDGameLayer, timeDelta: long) -> None:
        from org.allbinary.game.layout.GDObject import GDObject
        java_super_call(super(), "updateRotation", gameLayer, timeDelta)
        gdObject: GDObject = gameLayer.gdObject
        newPortion: float = (gdObject.rotationZP * float(timeDelta) / 1000.0)
        self.rotationRemainderZ = self.rotationRemainderZ + newPortion
        angleAdjustment: int = ((java_d2i(self.rotationRemainderZ) + 32768) % 65536 - 32768)
        if angleAdjustment != 0:
            gdObject.angleP = ((int((gdObject.angleP + angleAdjustment)) + 32768) % 65536 - 32768)
            self.setRotationZ(gdObject, angleAdjustment)
            self.rotationRemainderZ -= float(angleAdjustment)
        else:
            pass
    

    def setRotationZ(self, gdObject: GDObject, angleAdjustment: int) -> None:
        from org.allbinary.animation.RotationAnimation import RotationAnimation
        from org.allbinary.game.layout.GDObject import GDObject
        rotationAnimation: RotationAnimation = self.rotationAnimationInterfaceArray[gdObject.animation]
        if angleAdjustment > 0:
            value: int = angleAdjustment
            while value > 0:
                rotationAnimation.nextRotationZ()
                value = value - 1 if value != -32768 else 32767
        else:
            value: int = angleAdjustment
            while value < 0:
                rotationAnimation.previousRotationZ()
                value = value + 1 if value != 32767 else -32768
# from org.allbinary.animation.RotationAnimation import RotationAnimation
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.logic.string.StringMaker import StringMaker


