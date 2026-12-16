#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.gdevelop.json.event.GDEvent
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.json.JSONObject

# extends GDEvent: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDLinkEvent <: JObject
    logUtil::Any
    target::Any
    includeConfig::Int32
    eventsGroupName::Any
    includeStart::Int32
    includeEnd::Int32
    linkWasInvalid::Bool
    GDLinkEvent() = new(nothing, nothing, Int32(0), nothing, Int32(0), Int32(0), false)
end


function initFieldsGDLinkEvent(this::GDLinkEvent)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    
    
    
    nothing
end


function initGDLinkEvent(this::GDLinkEvent, type_, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDEvent, this, type_, jsonObject)
        initFieldsGDLinkEvent(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        local includeConfigFactory = AllBinary.getInstance(GDIncludeConfigFactory)
        local includeJSONObject = AllBinary.getJSONObject(jsonObject, gdProjectStrings.INCLUDE)
        this.includeConfig = AllBinary.getInt(includeJSONObject, gdProjectStrings.INCLUDE_CONFIG)
        this.target = AllBinary.getString(jsonObject, gdProjectStrings.TARGET)
        if this.includeConfig == includeConfigFactory.INCLUDE_ALL
            this.eventsGroupName = AllBinary.getInstance(StringUtil).NULL_STRING
        elseif this.includeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP
            this.eventsGroupName = AllBinary.getString(includeJSONObject, gdProjectStrings.EVENTS_GROUP)
        else
            this.eventsGroupName = AllBinary.getInstance(StringUtil).NULL_STRING
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, jNewException("Exception", ""))
        end
        this.includeStart = (0 % Int32)
        this.includeEnd = (0 % Int32)
        this.linkWasInvalid = false
        nothing
end

function newGDLinkEvent(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDLinkEvent)
    this = GDLinkEvent()
    initGDLinkEvent(this, type_, jsonObject)
    this
end

