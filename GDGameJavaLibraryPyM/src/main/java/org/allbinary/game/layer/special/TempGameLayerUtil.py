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
# package org.allbinary.game.layer.special

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class TempGameLayerUtil:
    instance: TempGameLayerUtil = None

    def _init_fields(self) -> None:
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        self.gameLayerArray: list[CollidableCompositeLayer] = [None] * (5)

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> TempGameLayerUtil:
        return TempGameLayerUtil.instance
    

    def clear(self) -> None:
        for index in range(0, 5):
            self.gameLayerArray[index] = None
    

    def clear2(self) -> None:
        self.clear()
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer


def _TempGameLayerUtil_instance() -> object:
    return TempGameLayerUtil()

lazy_static(TempGameLayerUtil, "instance", _TempGameLayerUtil_instance)

