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
class GDGroupEvent(GDEvent):
    def _java_defaults(self):
        vars(self).setdefault("name", None)
        vars(self).setdefault("source", None)
        vars(self).setdefault("creationTime", 0)
        vars(self).setdefault("colorR", 0)
        vars(self).setdefault("colorG", 0)
        vars(self).setdefault("colorB", 0)
        vars(self).setdefault("parametersExpressionList", None)
        vars(self).setdefault("eventList", None)

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        if "name" not in vars(self): self.name: str = None
        if "source" not in vars(self): self.source: str = None
        if "creationTime" not in vars(self): self.creationTime: int = 0
        if "colorR" not in vars(self): self.colorR: int = 0
        if "colorG" not in vars(self): self.colorG: int = 0
        if "colorB" not in vars(self): self.colorB: int = 0
        self.parametersExpressionList: BasicArrayList = BasicArrayListD()
        self.eventList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, type_: str, jsonObject: JSONObject) -> None:
        __class__._java_defaults(self)
        from org.allbinary.gdevelop.json.event.builtin.GDEventFactory import GDEventFactory
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.gdevelop.json.event.GDExpression import GDExpression
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        super().__init__(type_, jsonObject)
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        eventFactory: GDEventFactory = GDEventFactory.getInstance()
        self.name = jsonObject.getString(gdProjectStrings.NAME)
        self.source = jsonObject.getString(gdProjectStrings.SOURCE)
        self.creationTime = jsonObject.getInt(gdProjectStrings.CREATION_TIME)
        self.colorR = jsonObject.getInt(gdProjectStrings.COLOR_R)
        self.colorG = jsonObject.getInt(gdProjectStrings.COLOR_G)
        self.colorB = jsonObject.getInt(gdProjectStrings.COLOR_B)
        expressionJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS)
        size: int = expressionJSONArray.length()
        nextJSONObject: JSONObject = None
        for index in range(0, size):
            self.parametersExpressionList.add(GDExpression(expressionJSONArray.getString(index)))
        eventJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
        size = eventJSONArray.length()
        for index in range(0, size):
            nextJSONObject = eventJSONArray.getJSONObject(index)
            self.eventList.add(eventFactory.create(nextJSONObject))
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.gdevelop.json.event.GDExpression import GDExpression
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


