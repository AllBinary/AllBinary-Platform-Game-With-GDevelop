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
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDGameLayerStrings:
    instance: GDGameLayerStrings = None

    def _init_fields(self) -> None:
        self.ADD_FORCE_AL: str = "AddForceUsingPolarCoordinates"
        self.LENGTH: str = "length: "
        self.MULTIPLE_TIMES: str = "Attempting to add to cache more than 1 time: "

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDGameLayerStrings:
        return GDGameLayerStrings.instance


def _GDGameLayerStrings_instance() -> object:
    return GDGameLayerStrings()

lazy_static(GDGameLayerStrings, "instance", _GDGameLayerStrings_instance)

