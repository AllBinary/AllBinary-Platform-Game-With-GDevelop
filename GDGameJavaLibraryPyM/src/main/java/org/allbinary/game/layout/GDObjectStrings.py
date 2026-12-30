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
# package org.allbinary.game.layout

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDObjectStrings:
    instance: GDObjectStrings = None

    def _init_fields(self) -> None:
        self.GDOBJECT: str = "GDObject"
        self.NAME: str = "name"
        self.GD_GAME_LAYER_WAS_NULL: str = "GDGameLayer was null"
        self.CALLING_GDNODE: str = " calling GDNode: "

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDObjectStrings:
        return GDObjectStrings.instance


def _GDObjectStrings_instance() -> object:
    return GDObjectStrings()

lazy_static(GDObjectStrings, "instance", _GDObjectStrings_instance)

