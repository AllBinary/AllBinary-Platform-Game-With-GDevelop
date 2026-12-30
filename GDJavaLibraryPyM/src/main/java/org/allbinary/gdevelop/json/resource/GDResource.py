# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDResource:

    def _init_fields(self) -> None:
        if "kind" not in vars(self): self.kind: str = None
        if "name" not in vars(self): self.name: str = None
        if "metadata" not in vars(self): self.metadata: str = None
        if "originName" not in vars(self): self.originName: str = None
        if "originIdentifier" not in vars(self): self.originIdentifier: str = None
        if "userAdded" not in vars(self): self.userAdded: bool = False
        if "fileAsString" not in vars(self): self.fileAsString: str = None
    

    def __init__(self, kind: str, jsonObject: JSONObject) -> None:
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.json.JSONObject import JSONObject
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        self.kind = kind
        self.name = jsonObject.getString(gdProjectStrings.NAME)
        self.metadata = jsonObject.getString(gdProjectStrings.METADATA)
        self.userAdded = jsonObject.getBoolean(gdProjectStrings.USER_ADDED)
        if jsonObject.has(gdProjectStrings.ORIGIN):
            originJSONObject: JSONObject = jsonObject.getJSONObject(gdProjectStrings.ORIGIN)
            self.originName = originJSONObject.getString(gdProjectStrings.NAME)
            self.originIdentifier = originJSONObject.getString(gdProjectStrings.IDENTIFIER)
        else:
            self.originName = StringUtil.getInstance().NULL_STRING
            self.originIdentifier = StringUtil.getInstance().NULL_STRING
        self.fileAsString = jsonObject.getString(gdProjectStrings.FILE)
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.json.JSONObject import JSONObject


