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

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layer.ResetAnimationBehavior import ResetAnimationBehavior


@java_inherited_overloads
class ResetRotationAnimationBehavior(ResetAnimationBehavior):
    instance: ResetRotationAnimationBehavior = None
    def _java_defaults(self):
        vars(self).setdefault("frameUtil", None)

    def _init_fields(self) -> None:
        from org.allbinary.math.FrameUtil import FrameUtil
        self.frameUtil: FrameUtil = FrameUtil.getInstance()

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> ResetRotationAnimationBehavior:
        return ResetRotationAnimationBehavior.instance
    

    def resetAnimation(self, indexedAnimationInterfaceArray: list[IndexedAnimation], animationIndex: int) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        indexedAnimationInterfaceArray[animationIndex].setFrame(self.frameUtil.getFrameForAngle(((int(0) + 32768) % 65536 - 32768), 1))
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.math.FrameUtil import FrameUtil


def _ResetRotationAnimationBehavior_instance() -> object:
    return ResetRotationAnimationBehavior()

lazy_static(ResetRotationAnimationBehavior, "instance", _ResetRotationAnimationBehavior_instance)

