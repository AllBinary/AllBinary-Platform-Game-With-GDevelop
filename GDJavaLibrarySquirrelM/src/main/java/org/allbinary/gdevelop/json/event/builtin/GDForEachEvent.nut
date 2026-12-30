/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDForEachEvent extends ::GDStandardEvent {
    static jclassname = "GDForEachEvent";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    objectsToPickExpression = null;
    objectsToPickSelected = false;

    function initFields_GDForEachEvent() {
        ;
        ;
    }
    

    function jinit_GDForEachEvent_2(type, jsonObject) {
        base.jinit_GDStandardEvent_2(type, jsonObject);
        this.initFields_GDForEachEvent();
        this.objectsToPickExpression = ::GDExpression().jinit_GDExpression_1(::StringUtil.getInstance_0().EMPTY_STRING);
        this.objectsToPickSelected = false;
        return this;
    }
}


