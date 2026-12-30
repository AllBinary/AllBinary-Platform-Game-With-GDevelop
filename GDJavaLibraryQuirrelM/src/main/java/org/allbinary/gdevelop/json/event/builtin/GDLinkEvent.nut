/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

::GDLinkEvent <- class(::GDEvent) {
    static jclassname = "GDLinkEvent";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    logUtil = null;
    target = null;
    includeConfig = 0;
    eventsGroupName = null;
    includeStart = 0;
    includeEnd = 0;
    linkWasInvalid = false;

    function initFields_GDLinkEvent() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDLinkEvent_2(type_, jsonObject) {
        ::GDEvent.jinit_GDEvent_2.call(this, type_, jsonObject);
        this.initFields_GDLinkEvent();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        local includeConfigFactory = ::GDIncludeConfigFactory.getInstance_0();
        local includeJSONObject = jsonObject.getJSONObject_1(gdProjectStrings.INCLUDE);
        this.includeConfig = includeJSONObject.getInt_1(gdProjectStrings.INCLUDE_CONFIG);
        this.target = jsonObject.getString_1(gdProjectStrings.TARGET);
        if ((this.includeConfig == includeConfigFactory.INCLUDE_ALL)) {
            this.eventsGroupName = ::StringUtil.getInstance_0().NULL_STRING;
        } else if ((this.includeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP)) {
            this.eventsGroupName = includeJSONObject.getString_1(gdProjectStrings.EVENTS_GROUP);
        } else {
            this.eventsGroupName = ::StringUtil.getInstance_0().NULL_STRING;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, ::Exception().jinit_Exception_0());
        }
        this.includeStart = 0;
        this.includeEnd = 0;
        this.linkWasInvalid = false;
        return this;
    }
}


