# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDCamera:

    def _init_fields(self) -> None:
        if "defaultSize" not in vars(self): self.defaultSize: bool = False
        if "defaultViewport" not in vars(self): self.defaultViewport: bool = False
        if "x1" not in vars(self): self.x1: float = 0.0
        if "y1" not in vars(self): self.y1: float = 0.0
        if "x2" not in vars(self): self.x2: float = 0.0
        if "y2" not in vars(self): self.y2: float = 0.0
        if "width" not in vars(self): self.width: float = 0.0
        if "height" not in vars(self): self.height: float = 0.0
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.defaultSize = jsonObject.getBoolean(gdProjectStrings.DEFAULT_SIZE)
        self.defaultViewport = jsonObject.getBoolean(gdProjectStrings.DEFAULT_VIEWPORT)
        self.width = jsonObject.getDouble(gdProjectStrings.WIDTH)
        self.height = jsonObject.getDouble(gdProjectStrings.HEIGHT)
        self.x1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_LEFT)
        self.y1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_TOP)
        self.x2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_RIGHT)
        self.y2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_BOTTOM)
# from org.json.JSONObject import JSONObject


