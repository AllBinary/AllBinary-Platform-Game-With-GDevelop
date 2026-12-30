# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDLayer:

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        if "name" not in vars(self): self.name: str = None
        if "isVisible" not in vars(self): self.isVisible: bool = False
        if "isLightingLayer" not in vars(self): self.isLightingLayer: bool = False
        if "followBaseLayerCamera" not in vars(self): self.followBaseLayerCamera: bool = False
        if "ambientLightBasicColor" not in vars(self): self.ambientLightBasicColor: BasicColor = None
        self.cameraList: BasicArrayList = BasicArrayListD()
        self.effectsList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.graphics.color.BasicColor import BasicColor
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        name: str = None
        if jsonObject.has(gdProjectStrings.NAME):
            name = jsonObject.getString(gdProjectStrings.NAME)
        else:
            name = format((hash(self)) & 0xFFFFFFFF, "x")
        self.name = name
        isVisible: bool = False
        if jsonObject.has(gdProjectStrings.VISIBILITY):
            isVisible = jsonObject.getBoolean(gdProjectStrings.VISIBILITY)
        else:
            isVisible = False
        self.isVisible = isVisible
        isLightingLayer: bool = False
        if jsonObject.has(gdProjectStrings.IS_LIGHTING_LAYER):
            isLightingLayer = jsonObject.getBoolean(gdProjectStrings.IS_LIGHTING_LAYER)
        else:
            isLightingLayer = False
        self.isLightingLayer = isLightingLayer
        followBaseLayerCamera: bool = False
        if jsonObject.has(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA):
            followBaseLayerCamera = jsonObject.getBoolean(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
        else:
            followBaseLayerCamera = False
        self.followBaseLayerCamera = followBaseLayerCamera
        ambientLightBasicColor: BasicColor = None
        if jsonObject.has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R):
            ambientLightBasicColor = BasicColorFactory.getInstance().createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), self.name)
        else:
            ambientLightBasicColor = BasicColorFactory.getInstance().BLACK
        self.ambientLightBasicColor = ambientLightBasicColor
        if jsonObject.has(gdProjectStrings.CAMERAS):
            camerasJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.CAMERAS)
            size: int = camerasJSONArray.length()
            nextJSONObject: JSONObject = None
            for index in range(0, size):
                nextJSONObject = camerasJSONArray.getJSONObject(index)
                self.cameraList.add(GDLayer(nextJSONObject))
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


