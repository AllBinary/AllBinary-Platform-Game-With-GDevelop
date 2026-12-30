# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.gdevelop.json.event.GDEvent import GDEvent


@java_inherited_overloads
class GDLinkEvent(GDEvent):
    def _java_defaults(self):
        vars(self).setdefault("logUtil", None)
        vars(self).setdefault("target", None)
        vars(self).setdefault("includeConfig", 0)
        vars(self).setdefault("eventsGroupName", None)
        vars(self).setdefault("includeStart", 0)
        vars(self).setdefault("includeEnd", 0)
        vars(self).setdefault("linkWasInvalid", False)

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        if "target" not in vars(self): self.target: str = None
        if "includeConfig" not in vars(self): self.includeConfig: int = 0
        if "eventsGroupName" not in vars(self): self.eventsGroupName: str = None
        if "includeStart" not in vars(self): self.includeStart: int = 0
        if "includeEnd" not in vars(self): self.includeEnd: int = 0
        if "linkWasInvalid" not in vars(self): self.linkWasInvalid: bool = False
    

    def __init__(self, type_: str, jsonObject: JSONObject) -> None:
        __class__._java_defaults(self)
        from org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory import GDIncludeConfigFactory
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.json.JSONObject import JSONObject
        super().__init__(type_, jsonObject)
        __class__._init_fields(self)
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        includeConfigFactory: GDIncludeConfigFactory = GDIncludeConfigFactory.getInstance()
        includeJSONObject: JSONObject = jsonObject.getJSONObject(gdProjectStrings.INCLUDE)
        self.includeConfig = includeJSONObject.getInt(gdProjectStrings.INCLUDE_CONFIG)
        self.target = jsonObject.getString(gdProjectStrings.TARGET)
        if self.includeConfig == includeConfigFactory.INCLUDE_ALL:
            self.eventsGroupName = StringUtil.getInstance().NULL_STRING
        elif self.includeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP:
            self.eventsGroupName = includeJSONObject.getString(gdProjectStrings.EVENTS_GROUP)
        else:
            self.eventsGroupName = StringUtil.getInstance().NULL_STRING
            commonStrings: CommonStrings = CommonStrings.getInstance()
            self.logUtil.put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, Exception())
        self.includeStart = 0
        self.includeEnd = 0
        self.linkWasInvalid = False
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.json.JSONObject import JSONObject


