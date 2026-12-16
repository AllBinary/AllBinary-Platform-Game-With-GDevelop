/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_builtin_GDLinkEvent;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_event_GDEvent;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_event_builtin_GDIncludeConfigFactory;

class GDLinkEvent : org_allbinary_gdevelop_json_event_GDEvent.GDEvent
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDEvent = org_allbinary_gdevelop_json_event_GDEvent.GDEvent;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDIncludeConfigFactory = org_allbinary_gdevelop_json_event_builtin_GDIncludeConfigFactory.GDIncludeConfigFactory;
    LogUtil logUtil;
    string target;
    int includeConfig;
    string eventsGroupName;
    int includeStart;
    int includeEnd;
    bool linkWasInvalid;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDLinkEvent()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(string type, JSONObject jsonObject)
    {
        super(type, jsonObject);
        this.jfields_GDLinkEvent();
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        GDIncludeConfigFactory includeConfigFactory = GDIncludeConfigFactory.getInstance();
        JSONObject includeJSONObject = jsonObject.getJSONObject(gdProjectStrings.INCLUDE);
        this.includeConfig = includeJSONObject.getInt(gdProjectStrings.INCLUDE_CONFIG);
        this.target = jsonObject.getString(gdProjectStrings.TARGET);
        if (this.includeConfig == includeConfigFactory.INCLUDE_ALL) {
            this.eventsGroupName = StringUtil.getInstance().NULL_STRING;
        } else if (this.includeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP) {
            this.eventsGroupName = includeJSONObject.getString(gdProjectStrings.EVENTS_GROUP);
        } else {
            this.eventsGroupName = StringUtil.getInstance().NULL_STRING;
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, new JException());
        }
        this.includeStart = 0;
        this.includeEnd = 0;
        this.linkWasInvalid = false;
    }
}

