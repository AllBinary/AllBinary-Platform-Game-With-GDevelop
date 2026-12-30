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
class GDWhileEvent(GDStandardEvent):
    def _java_defaults(self):
        vars(self).setdefault("whileConditionInstructionList", None)
        vars(self).setdefault("infiniteLoopWarning", False)
        vars(self).setdefault("justCreatedByTheUser", False)

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.whileConditionInstructionList: BasicArrayList = BasicArrayListD()
        if "infiniteLoopWarning" not in vars(self): self.infiniteLoopWarning: bool = False
        if "justCreatedByTheUser" not in vars(self): self.justCreatedByTheUser: bool = False
    

    def __init__(self, type_: str, jsonObject: JSONObject) -> None:
        __class__._java_defaults(self)
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.gdevelop.json.event.GDInstruction import GDInstruction
        from org.json.JSONObject import JSONObject
        from org.json.JSONArray import JSONArray
        super().__init__(type_, jsonObject)
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.justCreatedByTheUser = False
        self.infiniteLoopWarning = jsonObject.getBoolean(gdProjectStrings.INFINITE_LOOP_WARNING)
        whileConditionJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.WHILE_CONDITIONS)
        size: int = whileConditionJSONArray.length()
        nextJSONObject: JSONObject = None
        for index in range(0, size):
            nextJSONObject = whileConditionJSONArray.getJSONObject(index)
            self.whileConditionInstructionList.add(GDInstruction(nextJSONObject))
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.gdevelop.json.event.GDExpression import GDExpression
# from org.allbinary.gdevelop.json.event.GDInstruction import GDInstruction
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONObject import JSONObject
# from org.json.JSONArray import JSONArray


