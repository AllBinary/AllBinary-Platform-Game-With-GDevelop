/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

::GDEvent <- class(::JObject) {
    static jclassname = "GDEvent";
    static jpackage = "org.allbinary.gdevelop.json.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDEvent"];
    type_ = null;

    function initFields_GDEvent() {
        ;
    }
    function staticGet_NULL_GDEVENT() {
        if (::GDEvent.jclinitstate[0] != 3) {
            ::jclinit(::GDEvent);
            if (!("GDEvent.NULL_GDEVENT" in ::jstatic)) {
                ::jstatic["GDEvent.NULL_GDEVENT"] <- null;
                ::jstatic["GDEvent.NULL_GDEVENT"] <- ::GDEvent().jinit_GDEvent_2(::StringUtil.getInstance_0().NULL_STRING, ::JSONObject.staticGet_NULL_JSONOBJECT());
            }
        }
        return ::jstatic["GDEvent.NULL_GDEVENT"];
    }
    function staticSet_NULL_GDEVENT(value) {
        if (::GDEvent.jclinitstate[0] != 3) ::jclinit(::GDEvent);
        ::jstatic["GDEvent.NULL_GDEVENT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDEvent, ["NULL_GDEVENT"]);
    }
    

    function jinit_GDEvent_2(type_, jsonObject) {
        if (::GDEvent.jclinitstate[0] != 3) ::jclinit(::GDEvent);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDEvent();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.type_ = type_;
        return this;
    }
}


