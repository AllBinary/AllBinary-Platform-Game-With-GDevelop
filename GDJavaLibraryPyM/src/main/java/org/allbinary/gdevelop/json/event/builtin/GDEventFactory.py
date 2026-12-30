# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDEventFactory:
    instance: GDEventFactory = None
    

    @staticmethod
    def getInstance() -> GDEventFactory:
        return GDEventFactory.instance
    

    def create(self, jsonObject: JSONObject) -> GDEvent:
        from org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory import GDEventTypeFactory
        from org.allbinary.gdevelop.json.event.builtin.GDWhileEvent import GDWhileEvent
        from org.allbinary.gdevelop.json.event.builtin.GDStandardEvent import GDStandardEvent
        from org.allbinary.gdevelop.json.event.builtin.GDRepeatEvent import GDRepeatEvent
        from org.allbinary.gdevelop.json.event.builtin.GDLinkEvent import GDLinkEvent
        from org.allbinary.gdevelop.json.event.builtin.GDGroupEvent import GDGroupEvent
        from org.allbinary.gdevelop.json.event.builtin.GDForEachChildVariableEvent import GDForEachChildVariableEvent
        from org.allbinary.gdevelop.json.event.builtin.GDForEachEvent import GDForEachEvent
        from org.allbinary.gdevelop.json.event.builtin.GDCommentEvent import GDCommentEvent
        from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
        from org.allbinary.gdevelop.json.event.GDEvent import GDEvent
        from org.json.JSONObject import JSONObject
        gdProjectStrings: GDProjectStrings = GDProjectStrings.getInstance()
        eventTypeFactory: GDEventTypeFactory = GDEventTypeFactory.getInstance()
        type_: str = jsonObject.getString(gdProjectStrings.TYPE)
        if java_equals("BuiltinCommonInstructions::JsCode", type_):
            return GDEvent(type_, jsonObject)
        type_ = eventTypeFactory.get(type_)
        if type_ == eventTypeFactory.COMMENT:
            return GDCommentEvent(type_, jsonObject)
        elif type_ == eventTypeFactory.FOR_EACH:
            return GDForEachEvent(type_, jsonObject)
        elif type_ == eventTypeFactory.FOR_EACH_CHILD:
            return GDForEachChildVariableEvent(type_, jsonObject)
        elif type_ == eventTypeFactory.GROUP:
            return GDGroupEvent(type_, jsonObject)
        elif type_ == eventTypeFactory.LINK:
            return GDLinkEvent(type_, jsonObject)
        elif type_ == eventTypeFactory.REPEAT:
            return GDRepeatEvent(type_, jsonObject)
        elif type_ == eventTypeFactory.STANDARD:
            return GDStandardEvent(type_, jsonObject)
        elif type_ == eventTypeFactory.WHILE:
            return GDWhileEvent(type_, jsonObject)
        return GDEvent.NULL_GDEVENT
# from org.allbinary.gdevelop.json.GDProjectStrings import GDProjectStrings
# from org.allbinary.gdevelop.json.event.GDEvent import GDEvent
# from org.json.JSONObject import JSONObject


def _GDEventFactory_instance() -> object:
    return GDEventFactory()

lazy_static(GDEventFactory, "instance", _GDEventFactory_instance)

