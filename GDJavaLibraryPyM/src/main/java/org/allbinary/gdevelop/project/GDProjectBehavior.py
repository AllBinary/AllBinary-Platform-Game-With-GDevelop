# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.project

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDProjectBehavior:
    NULL_GDBEHAVIOR: GDProjectBehavior = None

    def _init_fields(self) -> None:
        if "type_" not in vars(self): self.type_: str = None
    

    def __init__(self, type_: str) -> None:
        __class__._init_fields(self)
        self.type_ = type_
# from org.allbinary.logic.string.StringUtil import StringUtil


def _GDProjectBehavior_NULL_GDBEHAVIOR() -> object:
    from org.allbinary.logic.string.StringUtil import StringUtil
    return GDProjectBehavior(StringUtil.getInstance().NULL_STRING)

lazy_static(GDProjectBehavior, "NULL_GDBEHAVIOR", _GDProjectBehavior_NULL_GDBEHAVIOR)

