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
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.Number import Number
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


class GDVariableNameUtil:
    instance: GDVariableNameUtil = None

    def _init_fields(self) -> None:
        from org.allbinary.logic.NullUtil import NullUtil
        self.NOT_FOUND: object = NullUtil.getInstance().NULL_OBJECT
    

    @staticmethod
    def getInstance() -> GDVariableNameUtil:
        return GDVariableNameUtil.instance
    

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def convert_j2_1(self, old: int, value: object) -> int:
        return (int((value)) if isinstance(value, Number) else old)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def convert_j2_2(self, old: long, value: object) -> int:
        return (int((value)) if isinstance(value, Number) else old)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def convert_j2_3(self, old: float, value: object) -> float:
        return (float((value)) if isinstance(value, Number) else old)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def convert_j2_4(self, old: float, value: object) -> float:
        return (float((value)) if isinstance(value, Number) else old)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def convert_j2_5(self, old: bool, value: object) -> bool:
        return ((value) if isinstance(value, bool) else old)
    

    def arrayValue(self, current: T, value: object) -> T:
        if value is not None and type(current) == type(value):
            return value
        return current
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def convert_j2_6(self, old: str, value: object) -> str:
        return str(value)

    def convert(self, *args):
        if len(args) == 2 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["convert_j2_1"].__get__(self, __class__)(*args)
        if len(args) == 2 and True and isinstance(args[0], bool):
            return __class__.__dict__["convert_j2_5"].__get__(self, __class__)(*args)
        if len(args) == 2 and True and (args[0] is None or isinstance(args[0], str)):
            return __class__.__dict__["convert_j2_6"].__get__(self, __class__)(*args)
        if len(args) == 2 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["convert_j2_2"].__get__(self, __class__)(*args)
        if len(args) == 2 and True and isinstance(args[0], (int, float)) and not isinstance(args[0], bool):
            return __class__.__dict__["convert_j2_3"].__get__(self, __class__)(*args)
        if len(args) == 2:
            return __class__.__dict__["convert_j2_4"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("convert_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().convert(*args)
# from org.allbinary.logic.NullUtil import NullUtil


def _GDVariableNameUtil_instance() -> object:
    return GDVariableNameUtil()

lazy_static(GDVariableNameUtil, "instance", _GDVariableNameUtil_instance)

