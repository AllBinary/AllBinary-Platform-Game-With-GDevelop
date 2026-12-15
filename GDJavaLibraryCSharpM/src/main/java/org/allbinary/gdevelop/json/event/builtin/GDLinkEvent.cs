/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDProjectStrings = org.allbinary.gdevelop.json.GDProjectStrings;
using GDEvent = org.allbinary.gdevelop.json.@event.GDEvent;
using CommonStrings = org.allbinary.@string.CommonStrings;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.@event.builtin;

public class GDLinkEvent : GDEvent
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    public readonly string target;
    public readonly int includeConfig;
    public readonly string eventsGroupName = null;
    public readonly int includeStart;
    public readonly int includeEnd;
    public readonly bool linkWasInvalid;
    public GDLinkEvent(string type, JSONObject jsonObject) : base(type, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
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
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, new Exception());
        }
        this.includeStart = 0;
        this.includeEnd = 0;
        this.linkWasInvalid = false;
    }

}

