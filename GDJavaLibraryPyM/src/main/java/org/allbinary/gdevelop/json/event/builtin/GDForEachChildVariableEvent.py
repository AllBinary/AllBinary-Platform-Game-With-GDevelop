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
class GDForEachChildVariableEvent(GDStandardEvent):
    def _java_defaults(self):
        vars(self).setdefault("valueIteratorVariableName", None)
        vars(self).setdefault("keyIteratorVariableName", None)
        vars(self).setdefault("iterableVariableName", None)

    def _init_fields(self) -> None:
        if "valueIteratorVariableName" not in vars(self): self.valueIteratorVariableName: str = None
        if "keyIteratorVariableName" not in vars(self): self.keyIteratorVariableName: str = None
        if "iterableVariableName" not in vars(self): self.iterableVariableName: str = None
    

    def __init__(self, type_: str, jsonObject: JSONObject) -> None:
        __class__._java_defaults(self)
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONObject import JSONObject
        super().__init__(type_, jsonObject)
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.valueIteratorVariableName = jsonObject.getString(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME)
        self.keyIteratorVariableName = jsonObject.getString(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME)
        self.iterableVariableName = jsonObject.getString(gdProjectStrings.ITERABLE_VARIABLE_NAME)
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.gdevelop.json.event.GDEvent import GDEvent
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


