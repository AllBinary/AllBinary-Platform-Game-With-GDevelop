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

import math
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import java_bases
from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface


class GDPrimitiveDrawingAnimationFactory(*java_bases(AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface)):

    def _init_fields(self) -> None:
        if "clearBetweenFrames" not in vars(self): self.clearBetweenFrames: bool = False
        if "absolute" not in vars(self): self.absolute: bool = False
        if "filled" not in vars(self): self.filled: bool = False
        if "outlineSize" not in vars(self): self.outlineSize: int = 0
        if "outlineColor" not in vars(self): self.outlineColor: int = 0
        if "fillColor" not in vars(self): self.fillColor: int = 0

    def __init__(self, *args) -> None:
        if len(args) == 0:
            __class__._constructor0(self, *args)
        elif len(args) == 5:
            __class__._constructor5(self, *args)
        elif len(args) == 6:
            __class__._constructor6(self, *args)
    

    def _constructor0(self) -> None:
        __class__._constructor5(self, False, True, 1, 0, 0xffffff)
    

    def _constructor5(self, absolute: bool, filled: bool, outlineSize: int, outlineColor: int, fillColor: int) -> None:
        __class__._constructor6(self, absolute, filled, outlineSize, outlineColor, fillColor, True)
    

    def _constructor6(self, absolute: bool, filled: bool, outlineSize: int, outlineColor: int, fillColor: int, clearBetweenFrames: bool) -> None:
        __class__._init_fields(self)
        self.clearBetweenFrames = clearBetweenFrames
        self.absolute = absolute
        self.filled = filled
        self.outlineSize = max(0, outlineSize)
        self.outlineColor = outlineColor
        self.fillColor = fillColor
    

    def drawing(self) -> GDPrimitiveDrawing:
        from org.allbinary.game.layer.GDPrimitiveDrawing import GDPrimitiveDrawing
        drawing: GDPrimitiveDrawing = GDPrimitiveDrawing()
        drawing.clearBetweenFrames = self.clearBetweenFrames
        drawing.absolute = self.absolute
        drawing.filled = self.filled
        drawing.outlineSize = self.outlineSize
        drawing.color(False, self.outlineColor)
        drawing.color(True, self.fillColor)
        return drawing
    

    # throws Exception
    def getInstance(self, instanceId: int) -> Animation:
        from org.allbinary.animation.Animation import Animation
        return self.drawing()
    

    # throws Exception
    def getInstanceAnimation(self, animationInterface: Animation) -> Animation:
        from org.allbinary.animation.Animation import Animation
        return self.drawing()
    

    def setInitialScale(self, scaleProperties: ScaleProperties) -> None:
        from org.allbinary.media.ScaleProperties import ScaleProperties
        pass
# from org.allbinary.animation.Animation import Animation
# from org.allbinary.media.ScaleProperties import ScaleProperties


