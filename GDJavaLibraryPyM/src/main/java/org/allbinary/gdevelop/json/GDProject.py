# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDProject:

    def _init_fields(self) -> None:
        from org.allbinary.graphics.RectangleFactory import RectangleFactory
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.LOAD: str = "load"
        self.OBJECTS: str = "GDObjects: "
        self.VARIABLES: str = "GDVariables: "
        self.LAYOUTS: str = "GDLayouts: "
        self.EXTERNAL_LAYOUT: str = "GDExternalLayouts: "
        self.gdIde: GDIde = GDIde()
        self.packageName: str = StringUtil.getInstance().EMPTY_STRING
        self.name: str = StringUtil.getInstance().EMPTY_STRING
        self.version: str = StringUtil.getInstance().EMPTY_STRING
        self.gameResolutionSize: Rectangle = RectangleFactory.SINGLETON
        if "maxFPS" not in vars(self): self.maxFPS: int = 0
        if "minFPS" not in vars(self): self.minFPS: int = 0
        if "verticalSyncActivatedByDefault" not in vars(self): self.verticalSyncActivatedByDefault: bool = False
        self.scaleMode: str = StringUtil.getInstance().EMPTY_STRING
        if "adaptGameResolutionAtRuntime" not in vars(self): self.adaptGameResolutionAtRuntime: bool = False
        self.sizeOnStartupMode: str = StringUtil.getInstance().EMPTY_STRING
        self.projectUuid: str = StringUtil.getInstance().EMPTY_STRING
        self.resourcesManager: GDResourcesManager = GDResourcesManager.NULL_GDRESOURCEMANAGER
        self.objectList: BasicArrayList = BasicArrayListD()
        self.variableList: BasicArrayList = BasicArrayListD()
        self.layoutList: BasicArrayList = BasicArrayListD()
        self.externalLayoutList: BasicArrayList = BasicArrayListD()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    # throws JSONException
    def load(self, gameAsConfiguration: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.gdevelop.json.GDResourcesManager import GDResourcesManager
        from org.allbinary.gdevelop.json.GDObjectFactory import GDObjectFactory
        from org.allbinary.gdevelop.json.GDVariable import GDVariable
        from org.allbinary.gdevelop.json.GDLayout import GDLayout
        from org.allbinary.gdevelop.json.GDExternalLayout import GDExternalLayout
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.json.JSONArray import JSONArray
        from org.json.JSONException import JSONException
        from org.json.JSONObject import JSONObject
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.gdIde.load(gameAsConfiguration)
        properties: JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES)
        self.packageName = properties.getString(gdProjectStrings.PACKAGE_NAME)
        self.name = properties.getString(gdProjectStrings.NAME)
        self.version = properties.getString(gdProjectStrings.VERSION)
        width: int = properties.getInt(gdProjectStrings.WINDOW_WIDTH)
        height: int = properties.getInt(gdProjectStrings.WINDOW_HEIGHT)
        self.gameResolutionSize = Rectangle(PointFactory.getInstance().ZERO_ZERO, width, height)
        self.maxFPS = properties.getInt(gdProjectStrings.MAX_FPS)
        self.minFPS = properties.getInt(gdProjectStrings.MIN_FPS)
        self.verticalSyncActivatedByDefault = properties.getBoolean(gdProjectStrings.VERTICAL_SYNC)
        self.scaleMode = properties.getString(gdProjectStrings.SCALE_MODE)
        self.adaptGameResolutionAtRuntime = properties.has(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME) and properties.getBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME)
        self.sizeOnStartupMode = properties.getString(gdProjectStrings.SIZE_ON_STARTUP_MODE)
        self.projectUuid = (properties.getString(gdProjectStrings.PROJECT_UUID) if properties.has(gdProjectStrings.PROJECT_UUID) else StringUtil.getInstance().EMPTY_STRING)
        resourceJSONObject: JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.RESOURCES)
        self.resourcesManager = GDResourcesManager(resourceJSONObject)
        objectFactory: GDObjectFactory = GDObjectFactory.getInstance()
        objectJSONArray: JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECTS)
        size: int = objectJSONArray.length()
        objectJSONObject: JSONObject = None
        for index in range(0, size):
            objectJSONObject = objectJSONArray.getJSONObject(index)
            self.objectList.add(objectFactory.create(objectJSONObject))
        self.logUtil.putF((self.OBJECTS if self.OBJECTS is not None else "null") + str(self.objectList.size()), self, self.LOAD)
        variableJSONArray: JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.VARIABLES)
        size = variableJSONArray.length()
        for index in range(0, size):
            self.variableList.add(GDVariable(variableJSONArray.getJSONObject(index)))
        self.logUtil.putF((self.VARIABLES if self.VARIABLES is not None else "null") + str(self.variableList.size()), self, self.LOAD)
        layoutsJSONArray: JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.LAYOUTS)
        size = layoutsJSONArray.length()
        for index in range(0, size):
            objectJSONObject = layoutsJSONArray.getJSONObject(index)
            self.layoutList.add(GDLayout(objectJSONObject))
        self.logUtil.putF((self.LAYOUTS if self.LAYOUTS is not None else "null") + str(self.layoutList.size()), self, self.LOAD)
        externalLayoutsJSONArray: JSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS)
        size = externalLayoutsJSONArray.length()
        for index in range(0, size):
            objectJSONObject = externalLayoutsJSONArray.getJSONObject(index)
            self.externalLayoutList.add(GDExternalLayout(objectJSONObject))
        self.logUtil.putF((self.EXTERNAL_LAYOUT if self.EXTERNAL_LAYOUT is not None else "null") + str(self.externalLayoutList.size()), self, self.LOAD)
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.RectangleFactory import RectangleFactory
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONException import JSONException
# from org.json.JSONObject import JSONObject
from org.allbinary.gdevelop.json.GDIde import GDIde
from org.allbinary.gdevelop.json.GDResourcesManager import GDResourcesManager


