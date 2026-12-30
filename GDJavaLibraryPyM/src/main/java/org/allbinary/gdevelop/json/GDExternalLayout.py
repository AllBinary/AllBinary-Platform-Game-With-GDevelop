# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDExternalLayout:

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        if "name" not in vars(self): self.name: str = None
        self.initialInstanceList: BasicArrayList = BasicArrayListD()
        if "associatedLayout" not in vars(self): self.associatedLayout: str = None
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.gdevelop.json.GDInitialInstance import GDInitialInstance
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.name = jsonObject.getString(gdProjectStrings.NAME)
        initialInstancesJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES)
        size: int = initialInstancesJSONArray.length()
        nextJSONObject: JSONObject = None
        for index in range(0, size):
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index)
            self.initialInstanceList.add(GDInitialInstance(nextJSONObject))
        self.associatedLayout = jsonObject.getString(gdProjectStrings.ASSOCIATED_LAYOUT)
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


