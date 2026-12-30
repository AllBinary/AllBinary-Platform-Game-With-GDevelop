# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDObject:

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        if "jsonObject" not in vars(self): self.jsonObject: JSONObject = None
        if "type_" not in vars(self): self.type_: str = None
        if "name" not in vars(self): self.name: str = None
        if "tags" not in vars(self): self.tags: str = None
        self.variableList: BasicArrayList = BasicArrayListD()
        self.effectsList: BasicArrayList = BasicArrayListD()
        self.behaviorContentList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, type_: str, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.gdevelop.json.GDVariable import GDVariable
        from org.allbinary.gdevelop.json.GDEffect import GDEffect
        from org.allbinary.gdevelop.json.GDBehavior import GDBehavior
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        self.jsonObject = jsonObject
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.type_ = type_
        self.name = jsonObject.getString(gdProjectStrings.NAME)
        if jsonObject.has(gdProjectStrings.TAGS):
            self.tags = jsonObject.getString(gdProjectStrings.TAGS)
        else:
            self.tags = StringUtil.getInstance().EMPTY_STRING
        variableJSONArray: JSONArray = (jsonObject.getJSONArray(gdProjectStrings.VARIABLES) if jsonObject.has(gdProjectStrings.VARIABLES) else JSONArray())
        size: int = variableJSONArray.length()
        for index in range(0, size):
            self.variableList.add(GDVariable(variableJSONArray.getJSONObject(index)))
        if jsonObject.has(gdProjectStrings.EFFECTS):
            effectsJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.EFFECTS)
            size = effectsJSONArray.length()
            for index in range(0, size):
                self.effectsList.add(GDEffect(effectsJSONArray.getJSONObject(index)))
        behaviorsJSONArray: JSONArray = (jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS) if jsonObject.has(gdProjectStrings.BEHAVIORS) else JSONArray())
        size = behaviorsJSONArray.length()
        for index in range(0, size):
            self.behaviorContentList.add(GDBehavior(behaviorsJSONArray.getJSONObject(index)))
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


