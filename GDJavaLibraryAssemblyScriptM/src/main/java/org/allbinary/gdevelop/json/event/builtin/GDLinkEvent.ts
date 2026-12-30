/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.allbinary.gdevelop.json.event.GDEvent
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringUtil
// import org.json.JSONObject

@global export class GDLinkEvent extends GDEvent {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.builtin.GDLinkEvent";
    }
    logUtil: LogUtil | null = null;
    target: string | null = null;
    includeConfig: i32 = 0;
    eventsGroupName: string | null = null;
    includeStart: i32 = 0;
    includeEnd: i32 = 0;
    linkWasInvalid: bool = false;

    jfields_GDLinkEvent(): void {
    this.logUtil = LogUtil.getInstance();
    
    
    this.eventsGroupName = null;
    
    
    
    }
    

    jinit_GDLinkEvent_2(type: string | null, jsonObject: JSONObject | null): GDLinkEvent {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDEvent_2(type, jsonObject);
        this.jfields_GDLinkEvent();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        let includeConfigFactory: GDIncludeConfigFactory | null = GDIncludeConfigFactory.getInstance(); if (JThrowable.pending !== null) return this;
        let includeJSONObject: JSONObject | null = jsonObject!.getJSONObject(gdProjectStrings!.INCLUDE); if (JThrowable.pending !== null) return this;
        { const jt = includeJSONObject!.getInt(gdProjectStrings!.INCLUDE_CONFIG); if (JThrowable.pending !== null) return this; this.includeConfig = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.TARGET); if (JThrowable.pending !== null) return this; this.target = jt; }; if (JThrowable.pending !== null) return this;
        if (this.includeConfig == includeConfigFactory!.INCLUDE_ALL) {
            { const jt = jnp(StringUtil.getInstance()).NULL_STRING; if (JThrowable.pending !== null) return this; this.eventsGroupName = jt; }; if (JThrowable.pending !== null) return this;
        } else if (this.includeConfig == includeConfigFactory!.INCLUDE_EVENTS_GROUP) {
            { const jt = includeJSONObject!.getString(gdProjectStrings!.EVENTS_GROUP); if (JThrowable.pending !== null) return this; this.eventsGroupName = jt; }; if (JThrowable.pending !== null) return this;
        } else {
            { const jt = jnp(StringUtil.getInstance()).NULL_STRING; if (JThrowable.pending !== null) return this; this.eventsGroupName = jt; }; if (JThrowable.pending !== null) return this;
            let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return this;
            this.logUtil!.put(commonStrings!.EXCEPTION, this, commonStrings!.CONSTRUCTOR, new JException().jinit_JException_0()); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.includeStart = 0;
        this.includeEnd = 0;
        this.linkWasInvalid = false;
        return this;
    }
}

