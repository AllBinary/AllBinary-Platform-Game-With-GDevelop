# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDResourceFactory:
    instance: GDResourceFactory = None

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.KIND: str = "kind"
        self.IMAGE: str = "image"
        self.AUDIO: str = "audio"
        self.ATLAS: str = "atlas"
        self.SPINE: str = "spine"
        self.MODEL_3D: str = "model3D"
        self.FONT: str = "font"
        self.VIDEO: str = "video"
        self.JSON: str = "json"
        self.BITMAP_FONT: str = "bitmapFont"
        self.TILE_MAP: str = "tilemap"
        self.TILE_SET: str = "tileset"

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDResourceFactory:
        return GDResourceFactory.instance
    

    def get(self, kind: str) -> str:
        from org.allbinary.string.CommonStrings import CommonStrings
        if java_equals(self.ATLAS, kind):
            return self.ATLAS
        if java_equals(self.SPINE, kind):
            return self.SPINE
        if java_equals(self.MODEL_3D, kind):
            return self.MODEL_3D
        if java_compare_to(kind, self.IMAGE) == 0:
            return self.IMAGE
        elif java_compare_to(kind, self.AUDIO) == 0:
            return self.AUDIO
        elif java_compare_to(kind, self.FONT) == 0:
            return self.FONT
        elif java_compare_to(kind, self.VIDEO) == 0:
            return self.VIDEO
        elif java_compare_to(kind, self.JSON) == 0:
            return self.JSON
        elif java_compare_to(kind, self.TILE_MAP) == 0:
            return self.TILE_MAP
        elif java_compare_to(kind, self.TILE_SET) == 0:
            return self.TILE_SET
        elif java_compare_to(kind, self.BITMAP_FONT) == 0:
            return self.BITMAP_FONT
        else:
            commonStrings: CommonStrings = CommonStrings.getInstance()
            self.logUtil.putF(kind, self, commonStrings.CONSTRUCTOR)
            raise RuntimeError(kind)
    

    def create(self, jsonObject: JSONObject) -> GDResource:
        from org.allbinary.gdevelop.json.resource.GDResource import GDResource
        from org.allbinary.gdevelop.json.resource.GDBitmapFontResource import GDBitmapFontResource
        from org.allbinary.gdevelop.json.resource.GDJsonResource import GDJsonResource
        from org.allbinary.gdevelop.json.resource.GDJsonResource import GDJsonResource
        from org.allbinary.gdevelop.json.resource.GDJsonResource import GDJsonResource
        from org.allbinary.gdevelop.json.resource.GDVideoResource import GDVideoResource
        from org.allbinary.gdevelop.json.resource.GDFontResource import GDFontResource
        from org.allbinary.gdevelop.json.resource.GDAudioResource import GDAudioResource
        from org.allbinary.gdevelop.json.resource.GDImageResource import GDImageResource
        from org.json.JSONObject import JSONObject
        kind: str = self.get(jsonObject.getString(self.KIND))
        if kind == self.ATLAS or kind == self.SPINE or kind == self.MODEL_3D:
            return GDResource(kind, jsonObject)
        if kind == self.IMAGE:
            return GDImageResource(kind, jsonObject)
        elif kind == self.AUDIO:
            return GDAudioResource(kind, jsonObject)
        elif kind == self.FONT:
            return GDFontResource(kind, jsonObject)
        elif kind == self.VIDEO:
            return GDVideoResource(kind, jsonObject)
        elif kind == self.JSON:
            return GDJsonResource(kind, jsonObject)
        elif kind == self.TILE_MAP:
            return GDJsonResource(kind, jsonObject)
        elif kind == self.TILE_SET:
            return GDJsonResource(kind, jsonObject)
        elif kind == self.BITMAP_FONT:
            return GDBitmapFontResource(kind, jsonObject)
        else:
            raise RuntimeError(kind)
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.json.JSONObject import JSONObject


def _GDResourceFactory_instance() -> object:
    return GDResourceFactory()

lazy_static(GDResourceFactory, "instance", _GDResourceFactory_instance)

