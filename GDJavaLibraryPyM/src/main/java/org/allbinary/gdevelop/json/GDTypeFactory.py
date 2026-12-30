# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDTypeFactory:
    instance: GDTypeFactory = None

    def _init_fields(self) -> None:
        self.STRING: str = "String"
        self.NUMBER: str = "Number"
        self.BOOLEAN: str = "Boolean"
        self.STRUCTURE: str = "Structure"
        self.ARRAY: str = "Array"

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDTypeFactory:
        return GDTypeFactory.instance
    

    def get(self, type_: str) -> str:
        from org.allbinary.logic.string.StringUtil import StringUtil
        if java_compare_to(self.STRING, type_) == 0:
            return self.STRING
        elif java_compare_to(self.NUMBER, type_) == 0:
            return self.NUMBER
        elif java_compare_to(self.BOOLEAN, type_) == 0:
            return self.BOOLEAN
        elif java_compare_to(self.STRUCTURE, type_) == 0:
            return self.STRUCTURE
        elif java_compare_to(self.ARRAY, type_) == 0:
            return self.ARRAY
        return StringUtil.getInstance().NULL_STRING
    

    def isPrimitive(self, type_: str) -> bool:
        if self.STRING == type_:
            return True
        elif self.NUMBER == type_:
            return True
        elif self.BOOLEAN == type_:
            return True
        return False
# from org.allbinary.logic.string.StringUtil import StringUtil


def _GDTypeFactory_instance() -> object:
    return GDTypeFactory()

lazy_static(GDTypeFactory, "instance", _GDTypeFactory_instance)

