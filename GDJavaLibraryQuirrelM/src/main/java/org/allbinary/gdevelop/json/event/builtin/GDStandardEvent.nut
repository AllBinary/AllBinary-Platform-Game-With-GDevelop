/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

::GDStandardEvent <- class(::GDEvent) {
    static jclassname = "GDStandardEvent";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    conditionList = null;
    actionList = null;
    eventList = null;

    function initFields_GDStandardEvent() {
        this.conditionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.actionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.eventList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDStandardEvent_2(type_, jsonObject) {
        ::GDEvent.jinit_GDEvent_2.call(this, type_, jsonObject);
        this.initFields_GDStandardEvent();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        local eventFactory = ::GDEventFactory.getInstance_0();
        local conditionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.CONDITIIONS);
        local size = ::jcall(conditionJSONArray, "length_0");
        local nextJSONObject = null;
        for (local index = 0; (index < size); index++) {
            nextJSONObject = conditionJSONArray.getJSONObject_1(index);
            this.conditionList.add_1(::GDInstruction().jinit_GDInstruction_1(nextJSONObject));
        }
        local actionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.ACTIONS);
        size = ::jcall(actionJSONArray, "length_0");
        for (local index = 0; (index < size); index++) {
            nextJSONObject = actionJSONArray.getJSONObject_1(index);
            this.actionList.add_1(::GDInstruction().jinit_GDInstruction_1(nextJSONObject));
        }
        if (jsonObject.has_1(gdProjectStrings.EVENTS)) {
            local eventJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.EVENTS);
            size = ::jcall(eventJSONArray, "length_0");
            for (local index = 0; (index < size); index++) {
                nextJSONObject = eventJSONArray.getJSONObject_1(index);
                this.eventList.add_1(eventFactory.create_1(nextJSONObject));
            }
        }
        return this;
    }
}


