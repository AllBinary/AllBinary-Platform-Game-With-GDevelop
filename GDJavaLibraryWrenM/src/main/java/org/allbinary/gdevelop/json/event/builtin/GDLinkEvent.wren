/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../org/allbinary/gdevelop/json/event/GDEvent" for GDEvent

class GDLinkEvent is GDEvent {
  javaClassName { "org.allbinary.gdevelop.json.event.builtin.GDLinkEvent" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  target { _target }
  target=(value) { _target = value }
  includeConfig { _includeConfig }
  includeConfig=(value) { _includeConfig = value }
  eventsGroupName { _eventsGroupName }
  eventsGroupName=(value) { _eventsGroupName = value }
  includeStart { _includeStart }
  includeStart=(value) { _includeStart = value }
  includeEnd { _includeEnd }
  includeEnd=(value) { _includeEnd = value }
  linkWasInvalid { _linkWasInvalid }
  linkWasInvalid=(value) { _linkWasInvalid = value }

  initZeroes_GDLinkEvent() {
    _logUtil = null
    _target = null
    _includeConfig = 0
    _eventsGroupName = null
    _includeStart = 0
    _includeEnd = 0
    _linkWasInvalid = false
  }
  initFields_GDLinkEvent() {
        _logUtil = LogUtil.getInstance()
        
        
        
        
        
        
  }
    
    construct new(type, jsonObject) {
    initZeroes_GDLinkEvent()
        super(type, jsonObject)
        initFields_GDLinkEvent()
        var gdProjectStrings = GDProjectStrings.getInstance()
        var includeConfigFactory = GDIncludeConfigFactory.getInstance()
        var includeJSONObject = jsonObject.getJSONObject(gdProjectStrings.INCLUDE)
        _includeConfig = includeJSONObject.getInt(gdProjectStrings.INCLUDE_CONFIG)
        _target = jsonObject.getString(gdProjectStrings.TARGET)
        if ((_includeConfig == includeConfigFactory.INCLUDE_ALL)) {
            _eventsGroupName = StringUtil.getInstance().NULL_STRING
        } else if ((_includeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP)) {
            _eventsGroupName = includeJSONObject.getString(gdProjectStrings.EVENTS_GROUP)
        } else {
            _eventsGroupName = StringUtil.getInstance().NULL_STRING
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, JR.exception("Exception", ""))
        }
        _includeStart = 0
        _includeEnd = 0
        _linkWasInvalid = false
    }
}

import "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings
import "../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "./GDIncludeConfigFactory" for GDIncludeConfigFactory

