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

from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDTwodBehavior:

    def _init_fields(self) -> None:
        if "animationBehavior" not in vars(self): self.animationBehavior: GDAnimationBehaviorBase = None
        if "rotationRemainder" not in vars(self): self.rotationRemainder: float = 0.0
    

    def __init__(self, animationBehavior: GDAnimationBehaviorBase) -> None:
        __class__._init_fields(self)
        self.animationBehavior = animationBehavior
    

    def process(self, gdObject: GDObject, rotationAnimation: RotationAnimation) -> None:
        from org.allbinary.animation.RotationAnimation import RotationAnimation
        from org.allbinary.game.layout.GDObject import GDObject
        pass
    

    # throws Exception
    def reset(self, gameLayer: GDGameLayer, gdObject: GDObject) -> None:
        from org.allbinary.game.layout.GDObject import GDObject
        self.rotationRemainder = 0.0
        self.animationBehavior.set(gameLayer, gdObject)
    

    def updateRotation(self, gameLayer: GDGameLayer, timeDelta: long) -> None:
        from org.allbinary.game.layout.GDObject import GDObject
        gdObject: GDObject = gameLayer.gdObject
        newPortion: float = (gdObject.rotationP * float(timeDelta) / 1000.0)
        self.rotationRemainder = self.rotationRemainder + newPortion
        angleAdjustment: int = ((java_d2i(self.rotationRemainder) + 32768) % 65536 - 32768)
        if angleAdjustment != 0:
            adjustedAngle2: int = gdObject.angleP + angleAdjustment
            while adjustedAngle2 > 359:
                adjustedAngle2 = adjustedAngle2 - 360 if adjustedAngle2 >= -2147483288 else adjustedAngle2 + 4294966936
            while adjustedAngle2 < 0:
                adjustedAngle2 = adjustedAngle2 + 360 if adjustedAngle2 <= 2147483287 else adjustedAngle2 - 4294966936
            gdObject.setAngle(((int(adjustedAngle2) + 32768) % 65536 - 32768))
            gdObject.angleP = ((int(adjustedAngle2) + 32768) % 65536 - 32768)
            self.getAnimationBehavior().setRotation(gameLayer, angleAdjustment)
            self.rotationRemainder -= float(angleAdjustment)
        else:
            pass
    

    def getAnimationBehavior(self) -> GDAnimationBehaviorBase:
        return self.animationBehavior
# from org.allbinary.animation.RotationAnimation import RotationAnimation
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker


