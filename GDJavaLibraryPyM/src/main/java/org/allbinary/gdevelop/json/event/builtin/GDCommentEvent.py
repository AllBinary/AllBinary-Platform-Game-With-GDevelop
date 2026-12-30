# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.gdevelop.json.event.GDEvent import GDEvent


@java_inherited_overloads
class GDCommentEvent(GDEvent):
    def _java_defaults(self):
        vars(self).setdefault("r", 0)
        vars(self).setdefault("g", 0)
        vars(self).setdefault("b", 0)
        vars(self).setdefault("textR", 0)
        vars(self).setdefault("textG", 0)
        vars(self).setdefault("textB", 0)
        vars(self).setdefault("comment1", None)
        vars(self).setdefault("comment2", None)

    def _init_fields(self) -> None:
        if "r" not in vars(self): self.r: int = 0
        if "g" not in vars(self): self.g: int = 0
        if "b" not in vars(self): self.b: int = 0
        if "textR" not in vars(self): self.textR: int = 0
        if "textG" not in vars(self): self.textG: int = 0
        if "textB" not in vars(self): self.textB: int = 0
        if "comment1" not in vars(self): self.comment1: str = None
        if "comment2" not in vars(self): self.comment2: str = None
    

    def __init__(self, type_: str, jsonObject: JSONObject) -> None:
        __class__._java_defaults(self)
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.json.JSONObject import JSONObject
        super().__init__(type_, jsonObject)
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        colorJSONObject: JSONObject = jsonObject.getJSONObject(gdProjectStrings.COLOR)
        self.r = colorJSONObject.getInt(gdProjectStrings.R)
        self.g = colorJSONObject.getInt(gdProjectStrings.G)
        self.b = colorJSONObject.getInt(gdProjectStrings.B)
        self.textR = colorJSONObject.getInt(gdProjectStrings.TEXT_R)
        self.textG = colorJSONObject.getInt(gdProjectStrings.TEXT_G)
        self.textB = colorJSONObject.getInt(gdProjectStrings.TEXT_B)
        self.comment1 = jsonObject.getString(gdProjectStrings.COMMENT)
        if jsonObject.has(gdProjectStrings.COMMENT2):
            self.comment2 = jsonObject.getString(gdProjectStrings.COMMENT2)
        else:
            self.comment2 = StringUtil.getInstance().NULL_STRING
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.json.JSONObject import JSONObject


