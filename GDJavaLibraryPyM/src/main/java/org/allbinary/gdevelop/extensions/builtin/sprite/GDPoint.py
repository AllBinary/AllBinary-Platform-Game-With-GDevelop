# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDPoint:

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        if "name" not in vars(self): self.name: str = None
        if "automatic" not in vars(self): self.automatic: bool = False
        if "x" not in vars(self): self.x: int = 0
        if "y" not in vars(self): self.y: int = 0
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        projectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.name = jsonObject.getString(projectStrings.NAME)
        automatic: bool = False
        if jsonObject.has(projectStrings.AUTOMATIC):
            automatic = jsonObject.getBoolean(projectStrings.AUTOMATIC)
        self.automatic = automatic
        self.x = jsonObject.getInt(projectStrings.X)
        self.y = jsonObject.getInt(projectStrings.Y)
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.json.JSONObject import JSONObject


