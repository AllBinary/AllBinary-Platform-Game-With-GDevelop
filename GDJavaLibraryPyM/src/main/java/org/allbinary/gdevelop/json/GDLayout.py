# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDLayout:

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.logUtil: LogUtil = LogUtil.getInstance()
        if "name" not in vars(self): self.name: str = None
        if "basicColor" not in vars(self): self.basicColor: BasicColor = None
        if "title" not in vars(self): self.title: str = None
        if "standardSortMethod" not in vars(self): self.standardSortMethod: bool = False
        if "stopSoundsOnStartup" not in vars(self): self.stopSoundsOnStartup: bool = False
        if "disableInputWhenNotFocused" not in vars(self): self.disableInputWhenNotFocused: bool = False
        self.objectList: BasicArrayList = BasicArrayListD()
        self.initialInstanceList: BasicArrayList = BasicArrayListD()
        self.layerList: BasicArrayList = BasicArrayListD()
        self.variableList: BasicArrayList = BasicArrayListD()
        self.behaviorContentList: BasicArrayList = BasicArrayListD()
        self.eventList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.gdevelop.json.GDObjectFactory import GDObjectFactory
        from org.allbinary.gdevelop.json.GDInitialInstance import GDInitialInstance
        from org.allbinary.gdevelop.json.GDVariable import GDVariable
        from org.allbinary.gdevelop.json.GDLayer import GDLayer
        from org.allbinary.gdevelop.json.GDBehavior import GDBehavior
        from org.allbinary.gdevelop.json.event.GDEvent import GDEvent
        from org.allbinary.gdevelop.json.event.builtin.GDEventFactory import GDEventFactory
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.name = jsonObject.getString(gdProjectStrings.NAME)
        self.basicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.R), jsonObject.getInt(gdProjectStrings.G_V), jsonObject.getInt(gdProjectStrings.B), self.name)
        if jsonObject.has(gdProjectStrings.TITLE):
            self.title = jsonObject.getString(gdProjectStrings.TITLE)
        else:
            self.title = StringUtil.getInstance().EMPTY_STRING
        self.standardSortMethod = jsonObject.getBoolean(gdProjectStrings.STANDARD_SORT_METHOD)
        self.stopSoundsOnStartup = jsonObject.getBoolean(gdProjectStrings.STOP_SOUNDS_ON_STARTUP)
        self.disableInputWhenNotFocused = jsonObject.getBoolean(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED)
        objectFactory: GDObjectFactory = GDObjectFactory.getInstance()
        objectJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.OBJECTS)
        size: int = objectJSONArray.length()
        nextJSONObject: JSONObject = None
        for index in range(0, size):
            nextJSONObject = objectJSONArray.getJSONObject(index)
            self.objectList.add(objectFactory.create(nextJSONObject))
        initialInstancesJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES)
        size = initialInstancesJSONArray.length()
        for index in range(0, size):
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index)
            self.initialInstanceList.add(GDInitialInstance(nextJSONObject))
        variableJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.VARIABLES)
        size = variableJSONArray.length()
        for index in range(0, size):
            self.variableList.add(GDVariable(variableJSONArray.getJSONObject(index)))
        layersJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.LAYERS)
        size = layersJSONArray.length()
        for index in range(0, size):
            nextJSONObject = layersJSONArray.getJSONObject(index)
            self.layerList.add(GDLayer(nextJSONObject))
        behaviorsJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA)
        size = behaviorsJSONArray.length()
        for index in range(0, size):
            nextJSONObject = behaviorsJSONArray.getJSONObject(index)
            self.behaviorContentList.add(GDBehavior(nextJSONObject))
        eventFactory: GDEventFactory = GDEventFactory.getInstance()
        eventJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
        size = eventJSONArray.length()
        event: GDEvent = None
        for index in range(0, size):
            event = eventFactory.create(eventJSONArray.getJSONObject(index))
            if event is not GDEvent.NULL_GDEVENT:
                self.eventList.add(event)
            else:
                commonStrings: CommonStrings = CommonStrings.getInstance()
                self.logUtil.put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, Exception())
# from org.allbinary.gdevelop.json.event.GDEvent import GDEvent
# from org.allbinary.gdevelop.json.event.builtin.GDEventFactory import GDEventFactory
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


