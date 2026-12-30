/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

::GDForEachChildVariableEvent <- class(::GDStandardEvent) {
    static jclassname = "GDForEachChildVariableEvent";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    valueIteratorVariableName = null;
    keyIteratorVariableName = null;
    iterableVariableName = null;

    function initFields_GDForEachChildVariableEvent() {
        ;
        ;
        ;
    }
    

    function jinit_GDForEachChildVariableEvent_2(type_, jsonObject) {
        ::GDStandardEvent.jinit_GDStandardEvent_2.call(this, type_, jsonObject);
        this.initFields_GDForEachChildVariableEvent();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.valueIteratorVariableName = jsonObject.getString_1(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME);
        this.keyIteratorVariableName = jsonObject.getString_1(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME);
        this.iterableVariableName = jsonObject.getString_1(gdProjectStrings.ITERABLE_VARIABLE_NAME);
        return this;
    }
}


