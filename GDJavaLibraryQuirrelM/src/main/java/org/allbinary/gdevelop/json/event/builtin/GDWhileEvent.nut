/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

::GDWhileEvent <- class(::GDStandardEvent) {
    static jclassname = "GDWhileEvent";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    whileConditionInstructionList = null;
    infiniteLoopWarning = false;
    justCreatedByTheUser = false;

    function initFields_GDWhileEvent() {
        this.whileConditionInstructionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        ;
    }
    

    function jinit_GDWhileEvent_2(type_, jsonObject) {
        ::GDStandardEvent.jinit_GDStandardEvent_2.call(this, type_, jsonObject);
        this.initFields_GDWhileEvent();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.justCreatedByTheUser = false;
        this.infiniteLoopWarning = jsonObject.getBoolean_1(gdProjectStrings.INFINITE_LOOP_WARNING);
        local whileConditionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.WHILE_CONDITIONS);
        local size = ::jcall(whileConditionJSONArray, "length_0");
        local nextJSONObject = null;
        for (local index = 0; (index < size); index++) {
            nextJSONObject = whileConditionJSONArray.getJSONObject_1(index);
            this.whileConditionInstructionList.add_1(::GDInstruction().jinit_GDInstruction_1(nextJSONObject));
        }
        return this;
    }
}


