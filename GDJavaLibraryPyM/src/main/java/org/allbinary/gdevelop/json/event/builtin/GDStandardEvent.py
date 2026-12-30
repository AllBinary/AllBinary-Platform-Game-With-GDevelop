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
class GDStandardEvent(GDEvent):
    def _java_defaults(self):
        vars(self).setdefault("conditionList", None)
        vars(self).setdefault("actionList", None)
        vars(self).setdefault("eventList", None)

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.conditionList: BasicArrayList = BasicArrayListD()
        self.actionList: BasicArrayList = BasicArrayListD()
        self.eventList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, type_: str, jsonObject: JSONObject) -> None:
        __class__._java_defaults(self)
        from org.allbinary.gdevelop.json.event.builtin.GDEventFactory import GDEventFactory
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.gdevelop.json.event.GDInstruction import GDInstruction
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        super().__init__(type_, jsonObject)
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        eventFactory: GDEventFactory = GDEventFactory.getInstance()
        conditionJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.CONDITIIONS)
        size: int = conditionJSONArray.length()
        nextJSONObject: JSONObject = None
        for index in range(0, size):
            nextJSONObject = conditionJSONArray.getJSONObject(index)
            self.conditionList.add(GDInstruction(nextJSONObject))
        actionJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.ACTIONS)
        size = actionJSONArray.length()
        for index in range(0, size):
            nextJSONObject = actionJSONArray.getJSONObject(index)
            self.actionList.add(GDInstruction(nextJSONObject))
        if jsonObject.has(gdProjectStrings.EVENTS):
            eventJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
            size = eventJSONArray.length()
            for index in range(0, size):
                nextJSONObject = eventJSONArray.getJSONObject(index)
                self.eventList.add(eventFactory.create(nextJSONObject))
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.gdevelop.json.event.GDInstruction import GDInstruction
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


