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
# package org.allbinary.game.layer.behavior

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDBehaviorUtil:
    instance: GDBehaviorUtil = None

    def _init_fields(self) -> None:
        self.PATHFINDING_BEHAVIOR_INDEX: int = 0
        self.DRAGGABLE_BEHAVIOR_INDEX: int = 1
        self.PHYSICS2_BEHAVIOR_INDEX: int = 2
        self.TOPDOWNMOVEMENT_BEHAVIOR_INDEX: int = ((((self.PHYSICS2_BEHAVIOR_INDEX + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.SPRITEPROJECTION_BEHAVIOR_INDEX: int = ((((self.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.MAX: int = ((((self.SPRITEPROJECTION_BEHAVIOR_INDEX + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance_j0() -> GDBehaviorUtil:
        return GDBehaviorUtil.instance
    

    def getInstance_j1(self, index: int) -> GDBehavior:
        from org.allbinary.game.layer.behavior.DraggableBehavior import DraggableBehavior
        from org.allbinary.game.layer.behavior.PathFindingBehavior import PathFindingBehavior
        if index == self.PATHFINDING_BEHAVIOR_INDEX:
            return PathFindingBehavior.getInstance()
        elif index == self.DRAGGABLE_BEHAVIOR_INDEX:
            return DraggableBehavior.getInstance()
        else:
            raise RuntimeError()

    def getInstance(self=None, *args):
        if self is None and not args: return __class__.getInstance_j0()
        implementation = __class__.__dict__.get("getInstance_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().getInstance(*args)


def _GDBehaviorUtil_instance() -> object:
    return GDBehaviorUtil()

lazy_static(GDBehaviorUtil, "instance", _GDBehaviorUtil_instance)

