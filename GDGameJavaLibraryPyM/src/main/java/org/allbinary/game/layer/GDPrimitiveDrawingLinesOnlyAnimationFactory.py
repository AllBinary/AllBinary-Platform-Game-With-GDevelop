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
from java.lang.JavaRuntimeStatic import java_bases
from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface


class GDPrimitiveDrawingLinesOnlyAnimationFactory(*java_bases(AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface)):
    

    # throws Exception
    def getInstance(self, instanceId: int) -> Animation:
        from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly import GDPrimitiveDrawingLinesOnly
        from org.allbinary.animation.Animation import Animation
        return GDPrimitiveDrawingLinesOnly()
    

    # throws Exception
    def getInstanceAnimation(self, animationInterface: Animation) -> Animation:
        from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly import GDPrimitiveDrawingLinesOnly
        from org.allbinary.animation.Animation import Animation
        return GDPrimitiveDrawingLinesOnly()
    

    def setInitialScale(self, scaleProperties: ScaleProperties) -> None:
        from org.allbinary.media.ScaleProperties import ScaleProperties
        pass
# from org.allbinary.animation.Animation import Animation
# from org.allbinary.media.ScaleProperties import ScaleProperties


