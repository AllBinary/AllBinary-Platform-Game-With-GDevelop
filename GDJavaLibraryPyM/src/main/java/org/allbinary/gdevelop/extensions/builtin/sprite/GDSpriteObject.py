# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.gdevelop.json.GDObject import GDObject


@java_inherited_overloads
class GDSpriteObject(GDObject):
    def _java_defaults(self):
        vars(self).setdefault("animationList", None)

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.animationList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, type_: str, jsonObject: JSONObject) -> None:
        __class__._java_defaults(self)
        from org.allbinary.gdevelop.extensions.builtin.sprite.GDAnimation import GDAnimation
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        super().__init__(type_, jsonObject)
        __class__._init_fields(self)
        projectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        jsonArray: JSONArray = jsonObject.getJSONArray(projectStrings.ANIMATIONS)
        size: int = jsonArray.length()
        for index in range(0, size):
            self.animationList.add(GDAnimation(jsonArray.getJSONObject(index)))
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


