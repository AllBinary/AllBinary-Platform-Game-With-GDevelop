/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

import "../../../../../../allbinary_java" for JObject, JException, JR

class GDEventFactory is JObject {
  javaClassName { "org.allbinary.gdevelop.json.event.builtin.GDEventFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDEventFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDEventFactory() {
  }
  initFields_GDEventFactory() {
  }

  construct new() {
    initZeroes_GDEventFactory()
    super()
    initFields_GDEventFactory()
  }
    

    static getInstance() {
        return GDEventFactory.instance
    }
    

    create(jsonObject) {
        var gdProjectStrings = GDProjectStrings.getInstance()
        var eventTypeFactory = GDEventTypeFactory.getInstance()
        var type = jsonObject.getString(gdProjectStrings.TYPE)
        if (JR.objectEquals("BuiltinCommonInstructions::JsCode", type)) {
            return GDEvent.new(type, jsonObject)
        }
        type = eventTypeFactory.get(type)
        if ((type == eventTypeFactory.COMMENT)) {
            return GDCommentEvent.new(type, jsonObject)
        } else if ((type == eventTypeFactory.FOR_EACH)) {
            return GDForEachEvent.new(type, jsonObject)
        } else if ((type == eventTypeFactory.FOR_EACH_CHILD)) {
            return GDForEachChildVariableEvent.new(type, jsonObject)
        } else if ((type == eventTypeFactory.GROUP)) {
            return GDGroupEvent.new(type, jsonObject)
        } else if ((type == eventTypeFactory.LINK)) {
            return GDLinkEvent.new(type, jsonObject)
        } else if ((type == eventTypeFactory.REPEAT)) {
            return GDRepeatEvent.new(type, jsonObject)
        } else if ((type == eventTypeFactory.STANDARD)) {
            return GDStandardEvent.new(type, jsonObject)
        } else if ((type == eventTypeFactory.WHILE)) {
            return GDWhileEvent.new(type, jsonObject)
        }
        return GDEvent.NULL_GDEVENT
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/gdevelop/json/event/GDEvent" for GDEvent
import "./GDEventTypeFactory" for GDEventTypeFactory
import "./GDWhileEvent" for GDWhileEvent
import "./GDStandardEvent" for GDStandardEvent
import "./GDRepeatEvent" for GDRepeatEvent
import "./GDLinkEvent" for GDLinkEvent
import "./GDGroupEvent" for GDGroupEvent
import "./GDForEachChildVariableEvent" for GDForEachChildVariableEvent
import "./GDForEachEvent" for GDForEachEvent
import "./GDCommentEvent" for GDCommentEvent

