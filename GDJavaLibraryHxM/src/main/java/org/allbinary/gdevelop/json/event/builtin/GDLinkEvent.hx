/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.event.builtin;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.gdevelop.json.event.GDEvent;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.json.JSONObject;

class GDLinkEvent extends GDEvent {
    public final logUtil : LogUtil;
    public final target : String;
    public final includeConfig : Int;
    public final eventsGroupName : String = null;
    public final includeStart : Int;
    public final includeEnd : Int;
    public final linkWasInvalid : Bool;
    public function new(type : String, jsonObject : JSONObject) {
        super(type, jsonObject);
        this.logUtil = LogUtil.getInstance();
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final includeConfigFactory : GDIncludeConfigFactory = GDIncludeConfigFactory.getInstance();
        final includeJSONObject : JSONObject = jsonObject.getJSONObject(gdProjectStrings.INCLUDE);
        this.includeConfig = includeJSONObject.getInt(gdProjectStrings.INCLUDE_CONFIG);
        this.target = jsonObject.getString(gdProjectStrings.TARGET);
        if (this.includeConfig == includeConfigFactory.INCLUDE_ALL) {
            this.eventsGroupName = StringUtil.getInstance().NULL_STRING;
        } else if (this.includeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP) {
            this.eventsGroupName = includeJSONObject.getString(gdProjectStrings.EVENTS_GROUP);
        } else {
            this.eventsGroupName = StringUtil.getInstance().NULL_STRING;
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, new jre.lang.JavaException());
        }
        this.includeStart = 0;
        this.includeEnd = 0;
        this.linkWasInvalid = false;
    }

}

