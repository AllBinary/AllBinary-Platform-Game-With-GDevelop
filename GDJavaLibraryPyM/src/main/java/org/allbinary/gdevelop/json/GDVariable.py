# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDVariable:

    def _init_fields(self) -> None:
        from org.allbinary.util.ABHashMap import ABHashMap
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        if "type_" not in vars(self): self.type_: str = None
        if "string" not in vars(self): self.string: str = None
        if "value" not in vars(self): self.value: float = 0.0
        if "boolValue" not in vars(self): self.boolValue: bool = False
        self.childVariableMap: ABHashMap[str, GDVariable] = ABHashMap()
        self.childVariableList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.gdevelop.json.GDTypeFactory import GDTypeFactory
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        typeFactory: GDTypeFactory = GDTypeFactory.getInstance()
        self.type_ = typeFactory.get(jsonObject.getString(gdProjectStrings.TYPE))
        string: str = None
        value: float = 0.0
        boolValue: bool = False
        if typeFactory.isPrimitive(self.type_):
            if self.type_ == typeFactory.STRING:
                string = jsonObject.getString(gdProjectStrings.VALUE)
                value = 0.0
                boolValue = False
            elif self.type_ == typeFactory.NUMBER:
                string = StringUtil.getInstance().EMPTY_STRING
                value = jsonObject.getDouble(gdProjectStrings.VALUE)
                boolValue = False
            elif self.type_ == typeFactory.BOOLEAN:
                string = StringUtil.getInstance().EMPTY_STRING
                value = 0.0
                boolValue = jsonObject.getBoolean(gdProjectStrings.VALUE)
            else:
                string = StringUtil.getInstance().EMPTY_STRING
                value = 0.0
                boolValue = False
        else:
            string = StringUtil.getInstance().EMPTY_STRING
            value = 0.0
            boolValue = False
            if jsonObject.has(gdProjectStrings.CHILDREN):
                variableJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.CHILDREN)
                size: int = variableJSONArray.length()
                childJSONObject: JSONObject = None
                for index in range(0, size):
                    childJSONObject = variableJSONArray.getJSONObject(index)
                    if self.type_ == typeFactory.STRUCTURE:
                        self.childVariableMap.put(childJSONObject.getString(gdProjectStrings.NAME), GDVariable(childJSONObject))
                    elif self.type_ == typeFactory.ARRAY:
                        self.childVariableList.add(GDVariable(childJSONObject))
        self.string = string
        self.value = value
        self.boolValue = boolValue
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.util.ABHashMap import ABHashMap
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


