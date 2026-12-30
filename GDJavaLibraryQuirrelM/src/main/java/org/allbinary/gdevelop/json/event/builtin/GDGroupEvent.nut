/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

::GDGroupEvent <- class(::GDEvent) {
    static jclassname = "GDGroupEvent";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    name = null;
    source = null;
    creationTime = 0;
    colorR = 0;
    colorG = 0;
    colorB = 0;
    parametersExpressionList = null;
    eventList = null;

    function initFields_GDGroupEvent() {
        ;
        ;
        ;
        ;
        ;
        ;
        this.parametersExpressionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.eventList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDGroupEvent_2(type_, jsonObject) {
        ::GDEvent.jinit_GDEvent_2.call(this, type_, jsonObject);
        this.initFields_GDGroupEvent();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        local eventFactory = ::GDEventFactory.getInstance_0();
        this.name = jsonObject.getString_1(gdProjectStrings.NAME);
        this.source = jsonObject.getString_1(gdProjectStrings.SOURCE);
        this.creationTime = jsonObject.getInt_1(gdProjectStrings.CREATION_TIME);
        this.colorR = jsonObject.getInt_1(gdProjectStrings.COLOR_R);
        this.colorG = jsonObject.getInt_1(gdProjectStrings.COLOR_G);
        this.colorB = jsonObject.getInt_1(gdProjectStrings.COLOR_B);
        local expressionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.PARAMETERS);
        local size = ::jcall(expressionJSONArray, "length_0");
        local nextJSONObject = null;
        for (local index = 0; (index < size); index++) {
            this.parametersExpressionList.add_1(::GDExpression().jinit_GDExpression_1(expressionJSONArray.getString_1(index)));
        }
        local eventJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.EVENTS);
        size = ::jcall(eventJSONArray, "length_0");
        for (local index = 0; (index < size); index++) {
            nextJSONObject = eventJSONArray.getJSONObject_1(index);
            this.eventList.add_1(eventFactory.create_1(nextJSONObject));
        }
        return this;
    }
}


