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
# package org.allbinary.game.layout

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDStrings:
    instance: GDStrings = None

    def _init_fields(self) -> None:
        self.CANVAS_NEW: str = "Canvas is to new to process this action: "
        self.SCENE_NEW: str = "Scene is to new to process this action: "
        self.LONG_RUNNING_WHILE_LOOP: str = " Long Running While Loop: "

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDStrings:
        return GDStrings.instance


def _GDStrings_instance() -> object:
    return GDStrings()

lazy_static(GDStrings, "instance", _GDStrings_instance)

