# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDDirection:

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.logUtil: LogUtil = LogUtil.getInstance()
        if "looping" not in vars(self): self.looping: bool = False
        if "timeBetweenFrames" not in vars(self): self.timeBetweenFrames: int = 0
        self.spriteList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite import GDSprite
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONArray import JSONArray
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        projectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.looping = jsonObject.getBoolean(projectStrings.LOOPING)
        self.timeBetweenFrames = jsonObject.getInt(projectStrings.TIME_BETWEEN_FRAMES)
        jsonArray: JSONArray = jsonObject.getJSONArray(projectStrings.SPRITES)
        size: int = jsonArray.length()
        for index in range(0, size):
            self.spriteList.add(GDSprite(jsonArray.getJSONObject(index)))
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONArray import JSONArray
# from org.json.JSONObject import JSONObject


