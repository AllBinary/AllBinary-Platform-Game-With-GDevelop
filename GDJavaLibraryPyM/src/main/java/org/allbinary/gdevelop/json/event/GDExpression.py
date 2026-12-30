# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDExpression:

    def _init_fields(self) -> None:
        if "plainString" not in vars(self): self.plainString: str = None
    

    def __init__(self, plainString: str) -> None:
        __class__._init_fields(self)
        self.plainString = plainString
    

    def toString(self) -> str:
        return self.plainString

    def __str__(self) -> str:
        return self.toString()


