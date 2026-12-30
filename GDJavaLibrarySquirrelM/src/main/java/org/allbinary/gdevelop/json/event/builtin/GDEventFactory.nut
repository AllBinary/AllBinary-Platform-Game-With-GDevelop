/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDEventFactory extends ::JObject {
    static jclassname = "GDEventFactory";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDEventFactory"];

    function initFields_GDEventFactory() {
    }

    function jinit_GDEventFactory_0() {
        if (::GDEventFactory.jclinitstate[0] != 3) jclinit(::GDEventFactory);
        base.jinit_JObject_0();
        this.initFields_GDEventFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDEventFactory.jclinitstate[0] != 3) {
            jclinit(::GDEventFactory);
            if (!("GDEventFactory.instance" in ::jstatic)) {
                ::jstatic["GDEventFactory.instance"] <- null;
                ::jstatic["GDEventFactory.instance"] <- ::GDEventFactory().jinit_GDEventFactory_0();
            }
        }
        return ::jstatic["GDEventFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDEventFactory.jclinitstate[0] != 3) jclinit(::GDEventFactory);
        ::jstatic["GDEventFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        jstaticfields(::GDEventFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDEventFactory.staticGet_instance();
    }
    

    function create_1(jsonObject) {
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        local eventTypeFactory = ::GDEventTypeFactory.getInstance_0();
        local type = jsonObject.getString_1(gdProjectStrings.TYPE);
        if ("BuiltinCommonInstructions::JsCode".equals_1(type)) {
            return ::GDEvent().jinit_GDEvent_2(type, jsonObject);
        }
        type = eventTypeFactory.get_1(type);
        if ((type == eventTypeFactory.COMMENT)) {
            return ::GDCommentEvent().jinit_GDCommentEvent_2(type, jsonObject);
        } else if ((type == eventTypeFactory.FOR_EACH)) {
            return ::GDForEachEvent().jinit_GDForEachEvent_2(type, jsonObject);
        } else if ((type == eventTypeFactory.FOR_EACH_CHILD)) {
            return ::GDForEachChildVariableEvent().jinit_GDForEachChildVariableEvent_2(type, jsonObject);
        } else if ((type == eventTypeFactory.GROUP)) {
            return ::GDGroupEvent().jinit_GDGroupEvent_2(type, jsonObject);
        } else if ((type == eventTypeFactory.LINK)) {
            return ::GDLinkEvent().jinit_GDLinkEvent_2(type, jsonObject);
        } else if ((type == eventTypeFactory.REPEAT)) {
            return ::GDRepeatEvent().jinit_GDRepeatEvent_2(type, jsonObject);
        } else if ((type == eventTypeFactory.STANDARD)) {
            return ::GDStandardEvent().jinit_GDStandardEvent_2(type, jsonObject);
        } else if ((type == eventTypeFactory.WHILE)) {
            return ::GDWhileEvent().jinit_GDWhileEvent_2(type, jsonObject);
        }
        return ::GDEvent.staticGet_NULL_GDEVENT();
    }
}


