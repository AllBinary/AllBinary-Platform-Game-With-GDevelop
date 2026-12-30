# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDSprite:

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        if "hasCustomCollisionMask" not in vars(self): self.hasCustomCollisionMask: bool = False
        if "imageAsString" not in vars(self): self.imageAsString: str = None
        self.pointList: BasicArrayList = BasicArrayListD()
        if "originPoint" not in vars(self): self.originPoint: GDPoint = None
        if "centerPoint" not in vars(self): self.centerPoint: GDPoint = None
        self.polygon2dList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint import GDPoint
        from org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint import GDPoint
        from org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint import GDPoint
        from org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d import GDPolygon2d
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        projectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.hasCustomCollisionMask = jsonObject.getBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK)
        self.imageAsString = jsonObject.getString(projectStrings.IMAGE)
        jsonArray: JSONArray = jsonObject.getJSONArray(projectStrings.POINTS)
        size: int = jsonArray.length()
        for index in range(0, size):
            self.pointList.add(GDPoint(jsonArray.getJSONObject(index)))
        self.originPoint = GDPoint(jsonObject.getJSONObject(projectStrings.ORIGIN_POINTS))
        self.centerPoint = GDPoint(jsonObject.getJSONObject(projectStrings.CENTER_POINTS))
        polygon2dJSONArray: JSONArray = jsonObject.getJSONArray(projectStrings.CUSTOM_COLLISION_MASK)
        size2: int = polygon2dJSONArray.length()
        for index in range(0, size2):
            self.polygon2dList.add(GDPolygon2d(polygon2dJSONArray.getJSONArray(index)))
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


