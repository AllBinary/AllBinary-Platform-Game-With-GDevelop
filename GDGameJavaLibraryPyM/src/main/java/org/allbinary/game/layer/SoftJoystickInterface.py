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

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


# Java interface
class SoftJoystickInterface:
    

    def setId(self, id: int) -> None:
        raise NotImplementedError()
    

    def getId(self) -> int:
        raise NotImplementedError()
    

    def setPoint(self, point: GPoint) -> None:
        from org.allbinary.graphics.GPoint import GPoint
        raise NotImplementedError()
    

    def getPoint(self) -> GPoint:
        from org.allbinary.graphics.GPoint import GPoint
        raise NotImplementedError()
    

    def setStickForceX(self, stickForceX: float) -> None:
        raise NotImplementedError()
    

    def setStickForceY(self, stickForceY: float) -> None:
        raise NotImplementedError()
    

    def StickForceX(self) -> float:
        raise NotImplementedError()
    

    def StickForceY(self) -> float:
        raise NotImplementedError()
# from org.allbinary.graphics.GPoint import GPoint


