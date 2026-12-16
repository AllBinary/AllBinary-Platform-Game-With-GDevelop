/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDLinkEvent : GDEvent
{
    LogUtil@ logUtil;
    string target;
    int includeConfig;
    string eventsGroupName;
    int includeStart;
    int includeEnd;
    bool linkWasInvalid;

    // Java field initializers run after the super constructor
    void jfields_GDLinkEvent()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    
    
    
    
    }
    

    GDLinkEvent@ jinit_GDLinkEvent(string type, JSONObject@ jsonObject)
    {
        this.jinit_GDEvent(type, jsonObject);
        this.jfields_GDLinkEvent();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        GDIncludeConfigFactory@ includeConfigFactory = GDIncludeConfigFactory::getInstance();
        JSONObject@ includeJSONObject = jsonObject.getJSONObject(gdProjectStrings.INCLUDE);
        this.includeConfig = includeJSONObject.getInt(gdProjectStrings.INCLUDE_CONFIG);
        this.target = jsonObject.getString(gdProjectStrings.TARGET);
        if (this.includeConfig == includeConfigFactory.INCLUDE_ALL) {
            this.eventsGroupName = StringUtil::getInstance().NULL_STRING;
        } else if (this.includeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP) {
            this.eventsGroupName = includeJSONObject.getString(gdProjectStrings.EVENTS_GROUP);
        } else {
            this.eventsGroupName = StringUtil::getInstance().NULL_STRING;
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, Exception().jinit_Exception());
        }
        this.includeStart = 0;
        this.includeEnd = 0;
        this.linkWasInvalid = false;
        return this;
    }
}

