# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.gdevelop.json.event.builtin.GDStandardEvent import GDStandardEvent


@java_inherited_overloads
class GDForEachEvent(GDStandardEvent):
    def _java_defaults(self):
        vars(self).setdefault("objectsToPickExpression", None)
        vars(self).setdefault("objectsToPickSelected", False)

    def _init_fields(self) -> None:
        if "objectsToPickExpression" not in vars(self): self.objectsToPickExpression: GDExpression = None
        if "objectsToPickSelected" not in vars(self): self.objectsToPickSelected: bool = False
    

    def __init__(self, type_: str, jsonObject: JSONObject) -> None:
        __class__._java_defaults(self)
        from org.allbinary.gdevelop.json.event.GDExpression import GDExpression
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.json.JSONObject import JSONObject
        super().__init__(type_, jsonObject)
        __class__._init_fields(self)
        self.objectsToPickExpression = GDExpression(StringUtil.getInstance().EMPTY_STRING)
        self.objectsToPickSelected = False
# from org.allbinary.gdevelop.json.event.GDExpression import GDExpression
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.json.JSONObject import JSONObject


