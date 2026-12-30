/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

::GDRepeatEvent <- class(::GDStandardEvent) {
    static jclassname = "GDRepeatEvent";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    repeatNumberExpression = null;
    repeatNumberExpressionSelected = false;

    function initFields_GDRepeatEvent() {
        ;
        this.repeatNumberExpressionSelected = false;
    }
    

    function jinit_GDRepeatEvent_2(type_, jsonObject) {
        ::GDStandardEvent.jinit_GDStandardEvent_2.call(this, type_, jsonObject);
        this.initFields_GDRepeatEvent();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.repeatNumberExpression = ::GDExpression().jinit_GDExpression_1(jsonObject.getString_1(gdProjectStrings.REPEAT_EXPRESSION));
        return this;
    }
}


