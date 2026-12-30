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
from java.lang.JavaRuntimeStatic import lazy_static


class ResetAnimationBehavior:
    instance: ResetAnimationBehavior = None
    

    @staticmethod
    def getInstance() -> ResetAnimationBehavior:
        return ResetAnimationBehavior.instance
    

    def resetAnimation(self, indexedAnimationInterfaceArray: list[IndexedAnimation], animationIndex: int) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        indexedAnimationInterfaceArray[animationIndex].setFrame(0)
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.math.FrameUtil import FrameUtil
# from org.allbinary.string.CommonStrings import CommonStrings


def _ResetAnimationBehavior_instance() -> object:
    return ResetAnimationBehavior()

lazy_static(ResetAnimationBehavior, "instance", _ResetAnimationBehavior_instance)

