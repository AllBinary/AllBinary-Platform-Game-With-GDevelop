# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDPolygon2d:

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.pointList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, jsonArray: JSONArray) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        pointFactory: PointFactory = PointFactory.getInstance()
        projectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        size: int = jsonArray.length()
        jsonObject: JSONObject = None
        for index in range(0, size):
            jsonObject = jsonArray.getJSONObject(index)
            self.pointList.add(pointFactory.createXY(jsonObject.getInt(projectStrings.X), jsonObject.getInt(projectStrings.Y)))
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


