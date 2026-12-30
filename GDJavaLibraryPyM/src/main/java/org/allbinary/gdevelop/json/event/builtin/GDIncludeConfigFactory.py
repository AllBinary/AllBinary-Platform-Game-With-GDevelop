# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDIncludeConfigFactory:
    instance: GDIncludeConfigFactory = None

    def _init_fields(self) -> None:
        self.INCLUDE_ALL: int = 0
        self.INCLUDE_EVENTS_GROUP: int = 1

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDIncludeConfigFactory:
        return GDIncludeConfigFactory.instance


def _GDIncludeConfigFactory_instance() -> object:
    return GDIncludeConfigFactory()

lazy_static(GDIncludeConfigFactory, "instance", _GDIncludeConfigFactory_instance)

