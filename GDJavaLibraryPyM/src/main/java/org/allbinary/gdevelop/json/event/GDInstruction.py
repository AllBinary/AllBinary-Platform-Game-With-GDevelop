# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDInstruction:

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        if "typeValue" not in vars(self): self.typeValue: str = None
        self.parametersExpressionList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.event.GDExpression import GDExpression
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        typeJSONObject: JSONObject = jsonObject.getJSONObject(gdProjectStrings.TYPE)
        self.typeValue = typeJSONObject.getString(gdProjectStrings.VALUE)
        expressionJSONArray: JSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS)
        size: int = expressionJSONArray.length()
        for index in range(0, size):
            self.parametersExpressionList.add(GDExpression(expressionJSONArray.getString(index)))
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


