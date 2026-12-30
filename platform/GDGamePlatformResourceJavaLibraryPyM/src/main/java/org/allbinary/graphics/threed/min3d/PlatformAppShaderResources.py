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
# package org.allbinary.graphics.threed.min3d

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class PlatformAppShaderResources:
    instance: PlatformAppShaderResources = None
    

    @staticmethod
    def getInstance() -> PlatformAppShaderResources:
        return PlatformAppShaderResources.instance
    

    def add(self) -> None:
        pass


def _PlatformAppShaderResources_instance() -> object:
    return PlatformAppShaderResources()

lazy_static(PlatformAppShaderResources, "instance", _PlatformAppShaderResources_instance)

