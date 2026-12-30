# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDEffect:

    def _init_fields(self) -> None:
        from org.allbinary.util.ABHashMap import ABHashMap
        if "name" not in vars(self): self.name: str = None
        if "effectType" not in vars(self): self.effectType: str = None
        self.doubleParameterMap: ABHashMap[str, float] = ABHashMap()
        self.stringParameterMap: ABHashMap[str, str] = ABHashMap()
        self.booleanParameterMap: ABHashMap[str, bool] = ABHashMap()
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.name = jsonObject.getString(gdProjectStrings.NAME)
        self.effectType = jsonObject.getString(gdProjectStrings.EFFECT_TYPE)
# from org.allbinary.util.ABHashMap import ABHashMap
# from org.json.JSONObject import JSONObject


