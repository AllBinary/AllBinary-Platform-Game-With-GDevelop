# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDIde:

    def _init_fields(self) -> None:
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        if "major" not in vars(self): self.major: int = 0
        if "minor" not in vars(self): self.minor: int = 0
        if "build" not in vars(self): self.build: int = 0
        if "revision" not in vars(self): self.revision: int = 0
        self.author: str = StringUtil.getInstance().EMPTY_STRING
        self.packageName: str = StringUtil.getInstance().EMPTY_STRING
        self.orientation: str = StringUtil.getInstance().EMPTY_STRING
        if "folderProject" not in vars(self): self.folderProject: bool = False
        self.latestCompilationDirectory: str = StringUtil.getInstance().EMPTY_STRING
        self.platformSpecificAssets: JSONObject = JSONObject.NULL_JSONOBJECT
        self.loadingScreen: JSONObject = JSONObject.NULL_JSONOBJECT
        self.extensionProperties: JSONArray = JSONArray.NULL_JSONARRAY
        self.currentPlatformName: str = StringUtil.getInstance().EMPTY_STRING
        self.platforms: JSONArray = JSONArray.NULL_JSONARRAY
        self.objectsGroups: JSONArray = JSONArray.NULL_JSONARRAY
        self.externalEvents: JSONArray = JSONArray.NULL_JSONARRAY
        self.eventsFunctionsExtensions: JSONArray = JSONArray.NULL_JSONARRAY

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    # throws JSONException
    def load(self, gameAsConfiguration: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONArray import JSONArray
        from org.json.JSONException import JSONException
        from org.json.JSONObject import JSONObject
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        versionJSONObject: JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.GD_VERSION)
        self.major = versionJSONObject.getInt(gdProjectStrings.MAJOR)
        self.minor = versionJSONObject.getInt(gdProjectStrings.MINOR)
        self.build = versionJSONObject.getInt(gdProjectStrings.BUILD)
        self.revision = versionJSONObject.getInt(gdProjectStrings.REVISION)
        propertiesJSONObject: JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES)
        self.author = propertiesJSONObject.getString(gdProjectStrings.AUTHOR)
        self.packageName = propertiesJSONObject.getString(gdProjectStrings.PACKAGE_NAME)
        self.orientation = propertiesJSONObject.getString(gdProjectStrings.ORIENTATION)
        self.folderProject = propertiesJSONObject.getBoolean(gdProjectStrings.FOLDER_PROJECT)
        self.latestCompilationDirectory = propertiesJSONObject.getString(gdProjectStrings.LATEST_COMPILATION_DIRECTORY)
        self.platformSpecificAssets = propertiesJSONObject.getJSONObject(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS)
        self.loadingScreen = propertiesJSONObject.getJSONObject(gdProjectStrings.LOADING_SCREEN)
        self.extensionProperties = (propertiesJSONObject.getJSONArray(gdProjectStrings.EXTENSION_PROPERTIES) if propertiesJSONObject.has(gdProjectStrings.EXTENSION_PROPERTIES) else JSONArray.NULL_JSONARRAY)
        self.currentPlatformName = propertiesJSONObject.getString(gdProjectStrings.CURRENT_PLATFORM)
        self.platforms = propertiesJSONObject.getJSONArray(gdProjectStrings.PLATFORMS)
        self.objectsGroups = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECT_GROUPS)
        self.externalEvents = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_EVENTS)
        self.eventsFunctionsExtensions = gameAsConfiguration.getJSONArray(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS)
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.json.JSONArray import JSONArray
# from org.json.JSONException import JSONException
# from org.json.JSONObject import JSONObject


