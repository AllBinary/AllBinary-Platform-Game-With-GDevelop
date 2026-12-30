# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDParameterMetadata:

    def _init_fields(self) -> None:
        from org.allbinary.logic.string.StringUtil import StringUtil
        if "type_" not in vars(self): self.type_: str = None
        if "supplementaryInformation" not in vars(self): self.supplementaryInformation: str = None
        if "optional" not in vars(self): self.optional: bool = False
        if "description" not in vars(self): self.description: str = None
        if "codeOnly" not in vars(self): self.codeOnly: bool = False
        self.longDescription: str = StringUtil.getInstance().EMPTY_STRING
        self.defaultValue: str = StringUtil.getInstance().EMPTY_STRING
        self.name: str = StringUtil.getInstance().EMPTY_STRING
    

    def __init__(self, type_: str, supplementaryInformation: str, optional: bool, description: str, codeOnly: bool) -> None:
        __class__._init_fields(self)
        self.type_ = type_
        self.supplementaryInformation = supplementaryInformation
        self.optional = optional
        self.description = description
        self.codeOnly = codeOnly
    

    def setLongDescription(self, longDescription: str) -> GDParameterMetadata:
        self.longDescription = longDescription
        return self
    

    def setDefaultValue(self, defaultValue: str) -> GDParameterMetadata:
        self.defaultValue = defaultValue
        return self
# from org.allbinary.logic.string.StringUtil import StringUtil


