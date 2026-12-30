# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDBehavior:

    def _init_fields(self) -> None:
        if "name" not in vars(self): self.name: str = None
        if "type_" not in vars(self): self.type_: str = None
        if "jsonObject" not in vars(self): self.jsonObject: JSONObject = None
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.type_ = jsonObject.getString(gdProjectStrings.TYPE)
        self.name = jsonObject.getString(gdProjectStrings.NAME)
        self.jsonObject = jsonObject
# from org.json.JSONObject import JSONObject


