# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDResourceFolder:
    RESOURCES: str = "Resources: "

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.logUtil: LogUtil = LogUtil.getInstance()
        if "name" not in vars(self): self.name: str = None
        self.resourceList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.name = jsonObject.getString(gdProjectStrings.NAME)
        jsonArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES)
        size: int = jsonArray.length()
        nextJSONObject: JSONObject = None
        for index in range(0, size):
            nextJSONObject = jsonArray.getJSONObject(index)
            self.resourceList.add(nextJSONObject.getString(gdProjectStrings.NAME))
        commonStrings: CommonStrings = CommonStrings.getInstance()
        self.logUtil.putF((GDResourceFolder.RESOURCES if GDResourceFolder.RESOURCES is not None else "null") + str(self.resourceList.size()), self, commonStrings.CONSTRUCTOR)
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


