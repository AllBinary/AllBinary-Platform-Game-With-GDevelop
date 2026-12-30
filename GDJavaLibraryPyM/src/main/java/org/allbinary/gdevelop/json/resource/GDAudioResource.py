# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.gdevelop.json.resource.GDResource import GDResource


@java_inherited_overloads
class GDAudioResource(GDResource):
    def _java_defaults(self):
        vars(self).setdefault("preloadAsSound", False)
        vars(self).setdefault("preloadAsMusic", False)

    def _init_fields(self) -> None:
        if "preloadAsSound" not in vars(self): self.preloadAsSound: bool = False
        if "preloadAsMusic" not in vars(self): self.preloadAsMusic: bool = False
    

    def __init__(self, kind: str, jsonObject: JSONObject) -> None:
        __class__._java_defaults(self)
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.json.JSONObject import JSONObject
        super().__init__(kind, jsonObject)
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.preloadAsSound = jsonObject.has(gdProjectStrings.PRELOAD_AS_SOUND) and jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_SOUND)
        self.preloadAsMusic = jsonObject.has(gdProjectStrings.PRELOAD_AS_MUSIC) and jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_MUSIC)
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.json.JSONObject import JSONObject


