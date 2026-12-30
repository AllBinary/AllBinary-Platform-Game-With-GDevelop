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
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layer.GDAnimationBehaviorBase import GDAnimationBehaviorBase


@java_inherited_overloads
class GDIndividualAnimationBehavior(GDAnimationBehaviorBase):
    instance: GDIndividualAnimationBehavior = None

    def __init__(self) -> None:
        super().__init__()
    

    @staticmethod
    def getInstance() -> GDIndividualAnimationBehavior:
        return GDIndividualAnimationBehavior.instance
    

    @staticmethod
    def hasAnimationEnded(current: IndexedAnimation) -> bool:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.animation.IndexedAnimationBehavior import IndexedAnimationBehavior
        if not (java_predicate(current, "isLastFrame")) or not (isinstance(current.getAnimationBehavior(), IndexedAnimationBehavior)):
            return False
        behavior: IndexedAnimationBehavior = current.getAnimationBehavior()
        return behavior.loopTotal >= 0 and behavior.elapsedTime >= behavior.frameDelayTime
    

    def animate(self, gdObject: GDObject, initIndexedAnimationInterfaceArray: list[IndexedAnimation], timeDelta: long) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.animation.IndexedAnimationBehavior import IndexedAnimationBehavior
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.string.CommonStrings import CommonStrings
        try:
            if timeDelta <= 0 or gdObject.timeScale == 0.0:
                return
            indexedAnimation: IndexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation]
            expected: int = gdObject.animationFrameCount()
            if expected > 0 and expected != indexedAnimation.getSize():
                return
            timing: IndexedAnimationBehavior = indexedAnimation.getAnimationBehavior()
            forward: bool = gdObject.timeScale > 0.0
            looping: bool = timing.loopTotal < 0
            delay: int = timing.frameDelayTime
            scaledDelta: int = java_round(float(timeDelta) * abs(gdObject.timeScale))
            elapsed: int = (_jw if (_jw := min(timing.elapsedTime, (_jw if (_jw := 9223372036854775807 - scaledDelta) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)) + scaledDelta) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
            steps: int = (java_ldiv(elapsed, delay) if delay > 0 else 1)
            timing.elapsedTime = (java_irem(elapsed, delay) if delay > 0 else 0)
            size: int = indexedAnimation.getSize()
            if looping and size > 0:
                steps = java_irem(steps, size)
            else:
                steps = min(steps, max(1, size))
            while steps > 0:
                if not (looping) and forward and java_predicate(indexedAnimation, "isLastFrame"):
                    timing.elapsedTime = delay
                    break
                if forward:
                    indexedAnimation.nextFrame()
                else:
                    indexedAnimation.previousFrame()
                steps = steps - 1 if steps != -9223372036854775808 else 9223372036854775807
        except Exception as e:
            commonStrings: CommonStrings = CommonStrings.getInstance()
            self.logUtil.put(commonStrings.EXCEPTION, self, "animate", e)
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.animation.IndexedAnimationBehavior import IndexedAnimationBehavior
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.string.CommonStrings import CommonStrings


def _GDIndividualAnimationBehavior_instance() -> object:
    return GDIndividualAnimationBehavior()

lazy_static(GDIndividualAnimationBehavior, "instance", _GDIndividualAnimationBehavior_instance)

