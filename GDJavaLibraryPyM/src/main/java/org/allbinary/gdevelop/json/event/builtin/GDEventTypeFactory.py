# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDEventTypeFactory:
    instance: GDEventTypeFactory = None

    def _init_fields(self) -> None:
        self.COMMENT: str = "BuiltinCommonInstructions::Comment"
        self.FOR_EACH: str = "BuiltinCommonInstructions::ForEach"
        self.FOR_EACH_CHILD: str = "BuiltinCommonInstructions::ForEachChild"
        self.GROUP: str = "BuiltinCommonInstructions::Group"
        self.LINK: str = "BuiltinCommonInstructions::Link"
        self.REPEAT: str = "BuiltinCommonInstructions::Repeat"
        self.STANDARD: str = "BuiltinCommonInstructions::Standard"
        self.WHILE: str = "BuiltinCommonInstructions::While"

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDEventTypeFactory:
        return GDEventTypeFactory.instance
    

    def get(self, type_: str) -> str:
        from org.allbinary.logic.string.StringUtil import StringUtil
        if java_compare_to(type_, self.COMMENT) == 0:
            return self.COMMENT
        elif java_compare_to(type_, self.FOR_EACH) == 0:
            return self.FOR_EACH
        elif java_equals(self.FOR_EACH_CHILD, type_) or java_equals("BuiltinCommonInstructions::ForEachChildVariable", type_):
            return self.FOR_EACH_CHILD
        elif java_compare_to(type_, self.GROUP) == 0:
            return self.GROUP
        elif java_compare_to(type_, self.LINK) == 0:
            return self.LINK
        elif java_compare_to(type_, self.REPEAT) == 0:
            return self.REPEAT
        elif java_compare_to(type_, self.STANDARD) == 0:
            return self.STANDARD
        elif java_compare_to(type_, self.WHILE) == 0:
            return self.WHILE
        return StringUtil.getInstance().NULL_STRING
# from org.allbinary.logic.string.StringUtil import StringUtil


def _GDEventTypeFactory_instance() -> object:
    return GDEventTypeFactory()

lazy_static(GDEventTypeFactory, "instance", _GDEventTypeFactory_instance)

