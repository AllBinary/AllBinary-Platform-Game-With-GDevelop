/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

::GDEventFactory <- class(::JObject) {
    static jclassname = "GDEventFactory";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDEventFactory"];

    function initFields_GDEventFactory() {
    }

    function jinit_GDEventFactory_0() {
        if (::GDEventFactory.jclinitstate[0] != 3) ::jclinit(::GDEventFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDEventFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDEventFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDEventFactory);
            if (!("GDEventFactory.instance" in ::jstatic)) {
                ::jstatic["GDEventFactory.instance"] <- null;
                ::jstatic["GDEventFactory.instance"] <- ::GDEventFactory().jinit_GDEventFactory_0();
            }
        }
        return ::jstatic["GDEventFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDEventFactory.jclinitstate[0] != 3) ::jclinit(::GDEventFactory);
        ::jstatic["GDEventFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDEventFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDEventFactory.staticGet_instance();
    }
    

    function create_1(jsonObject) {
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        local eventTypeFactory = ::GDEventTypeFactory.getInstance_0();
        local type_ = jsonObject.getString_1(gdProjectStrings.TYPE);
        if (::jcall("BuiltinCommonInstructions::JsCode", "equals_1", type_)) {
            return ::GDEvent().jinit_GDEvent_2(type_, jsonObject);
        }
        type_ = eventTypeFactory.get_1(type_);
        if ((type_ == eventTypeFactory.COMMENT)) {
            return ::GDCommentEvent().jinit_GDCommentEvent_2(type_, jsonObject);
        } else if ((type_ == eventTypeFactory.FOR_EACH)) {
            return ::GDForEachEvent().jinit_GDForEachEvent_2(type_, jsonObject);
        } else if ((type_ == eventTypeFactory.FOR_EACH_CHILD)) {
            return ::GDForEachChildVariableEvent().jinit_GDForEachChildVariableEvent_2(type_, jsonObject);
        } else if ((type_ == eventTypeFactory.GROUP)) {
            return ::GDGroupEvent().jinit_GDGroupEvent_2(type_, jsonObject);
        } else if ((type_ == eventTypeFactory.LINK)) {
            return ::GDLinkEvent().jinit_GDLinkEvent_2(type_, jsonObject);
        } else if ((type_ == eventTypeFactory.REPEAT)) {
            return ::GDRepeatEvent().jinit_GDRepeatEvent_2(type_, jsonObject);
        } else if ((type_ == eventTypeFactory.STANDARD)) {
            return ::GDStandardEvent().jinit_GDStandardEvent_2(type_, jsonObject);
        } else if ((type_ == eventTypeFactory.WHILE)) {
            return ::GDWhileEvent().jinit_GDWhileEvent_2(type_, jsonObject);
        }
        return ::GDEvent.staticGet_NULL_GDEVENT();
    }
}


