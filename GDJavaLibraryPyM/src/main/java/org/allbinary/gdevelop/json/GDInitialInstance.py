# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDInitialInstance:

    def _init_fields(self) -> None:
        from org.allbinary.util.ABHashMap import ABHashMap
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.numberPropertiesMap: ABHashMap[str, float] = ABHashMap()
        self.stringPropertiesMap: ABHashMap[str, str] = ABHashMap()
        if "name" not in vars(self): self.name: str = None
        if "x" not in vars(self): self.x: float = 0.0
        if "y" not in vars(self): self.y: float = 0.0
        if "angle" not in vars(self): self.angle: float = 0.0
        if "zOrder" not in vars(self): self.zOrder: int = 0
        if "layer" not in vars(self): self.layer: str = None
        if "personalizedSize" not in vars(self): self.personalizedSize: bool = False
        if "width" not in vars(self): self.width: float = 0.0
        if "height" not in vars(self): self.height: float = 0.0
        self.initialVariableList: BasicArrayList = BasicArrayListD()
        if "persistentUuid" not in vars(self): self.persistentUuid: str = None
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.gdevelop.json.GDVariable import GDVariable
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.name = jsonObject.getString(gdProjectStrings.NAME)
        self.x = jsonObject.getDouble(gdProjectStrings.X)
        self.y = jsonObject.getDouble(gdProjectStrings.Y)
        self.angle = jsonObject.getDouble(gdProjectStrings.ANGLE)
        self.zOrder = jsonObject.getInt(gdProjectStrings.Z_ORDER)
        self.personalizedSize = jsonObject.getBoolean(gdProjectStrings.CUSTOM_SIZE)
        self.layer = jsonObject.getString(gdProjectStrings.LAYER)
        self.width = (jsonObject.getDouble(gdProjectStrings.WIDTH) if self.personalizedSize or jsonObject.has(gdProjectStrings.WIDTH) else 0)
        self.height = (jsonObject.getDouble(gdProjectStrings.HEIGHT) if self.personalizedSize or jsonObject.has(gdProjectStrings.HEIGHT) else 0)
        self.persistentUuid = (jsonObject.getString(gdProjectStrings.PERSISTED_UUID) if jsonObject.has(gdProjectStrings.PERSISTED_UUID) else "")
        numberPropertiesJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.NUMBER_PROPERTIES)
        size: int = numberPropertiesJSONArray.length()
        nextJSONObject: JSONObject = None
        name: str = None
        valueAsDouble: float = None
        for index in range(0, size):
            nextJSONObject = numberPropertiesJSONArray.getJSONObject(index)
            name = nextJSONObject.getString(gdProjectStrings.NAME)
            valueAsDouble = nextJSONObject.getDouble(gdProjectStrings.VALUE)
            self.numberPropertiesMap.put(name, valueAsDouble)
        stringPropertiesJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.STRING_PROPERTIES)
        size = stringPropertiesJSONArray.length()
        value: str = None
        for index in range(0, size):
            nextJSONObject = stringPropertiesJSONArray.getJSONObject(index)
            name = nextJSONObject.getString(gdProjectStrings.NAME)
            value = nextJSONObject.getString(gdProjectStrings.VALUE)
            self.stringPropertiesMap.put(name, value)
        variableJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.INITIAL_VARIABLE)
        size = variableJSONArray.length()
        for index in range(0, size):
            self.initialVariableList.add(GDVariable(variableJSONArray.getJSONObject(index)))
# from org.allbinary.util.ABHashMap import ABHashMap
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


