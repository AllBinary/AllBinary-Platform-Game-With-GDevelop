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

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layer.GDAnimationBehaviorBase import GDAnimationBehaviorBase


@java_inherited_overloads
class GDSingleAnimationBehavior(GDAnimationBehaviorBase):
    instance: GDSingleAnimationBehavior = None
    def _java_defaults(self):
        vars(self).setdefault("elapsedTime", 0)

    def _init_fields(self) -> None:
        self.elapsedTime: int = 0

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDSingleAnimationBehavior:
        return GDSingleAnimationBehavior.instance
    

    def animate(self, gdObject: GDObject, initIndexedAnimationInterfaceArray: list[IndexedAnimation], timeDelta: long) -> None:
        from org.allbinary.animation.IndexedAnimation import IndexedAnimation
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.string.CommonStrings import CommonStrings
        try:
            self.elapsedTime = (_jw if (_jw := self.elapsedTime + timeDelta) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
            if self.elapsedTime > 200:
                self.elapsedTime = (_jw if (_jw := self.elapsedTime - 200) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000)
                initIndexedAnimationInterfaceArray[gdObject.animation].nextFrame()
        except Exception as e:
            commonStrings: CommonStrings = CommonStrings.getInstance()
            self.logUtil.put(commonStrings.EXCEPTION, self, "animate", e)
# from org.allbinary.animation.IndexedAnimation import IndexedAnimation
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.string.CommonStrings import CommonStrings


def _GDSingleAnimationBehavior_instance() -> object:
    return GDSingleAnimationBehavior()

lazy_static(GDSingleAnimationBehavior, "instance", _GDSingleAnimationBehavior_instance)

