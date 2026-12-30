#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layer.behavior.GDBehavior import GDBehavior


@java_inherited_overloads
class DraggableBehavior(GDBehavior):
    instance: DraggableBehavior = None
    

    @staticmethod
    def getInstance() -> DraggableBehavior:
        return DraggableBehavior.instance
    

    def __init__(self) -> None:
        super().__init__()
    

    def process(self, gameLayerList: BasicArrayList, index: int, graphics: Graphics) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.util.BasicArrayList import BasicArrayList
        return False
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.util.BasicArrayList import BasicArrayList


def _DraggableBehavior_instance() -> object:
    return DraggableBehavior()

lazy_static(DraggableBehavior, "instance", _DraggableBehavior_instance)

