# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

from __future__ import annotations

from java.lang.Number import Number
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int


class GDContent:

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        if "tilemapJsonFile" not in vars(self): self.tilemapJsonFile: str = None
        if "tilesetJsonFile" not in vars(self): self.tilesetJsonFile: str = None
        if "tilemapAtlasImage" not in vars(self): self.tilemapAtlasImage: str = None
        if "displayMode" not in vars(self): self.displayMode: str = None
        if "layerIndex" not in vars(self): self.layerIndex: int = 0
        if "levelIndex" not in vars(self): self.levelIndex: int = 0
        if "animationSpeedScale" not in vars(self): self.animationSpeedScale: Number = None
        if "animationFps" not in vars(self): self.animationFps: Number = None
        self.directionList: BasicArrayList = BasicArrayListD()
    

    def __init__(self, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        projectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.tilemapJsonFile = jsonObject.getString(projectStrings.TILEMAP_JSON_FILE)
        self.tilesetJsonFile = jsonObject.getString(projectStrings.TILESET_JSON_FILE)
        self.tilemapAtlasImage = jsonObject.getString(projectStrings.TILEMAP_ATLAS_IMAGE)
        self.displayMode = jsonObject.getString(projectStrings.DISPLAY_MODE)
        self.layerIndex = jsonObject.getInt(projectStrings.LAYER_INDEX)
        levelIndex: int = 0
        if jsonObject.has(projectStrings.LEVEL_INDEX):
            levelIndex = jsonObject.getInt(projectStrings.LEVEL_INDEX)
        self.levelIndex = levelIndex
        self.animationSpeedScale = float(jsonObject.getDouble(projectStrings.ANIMATION_SPEED_SCALE))
        self.animationFps = float(jsonObject.getDouble(projectStrings.ANIMATION_FPS))
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.json.JSONObject import JSONObject


