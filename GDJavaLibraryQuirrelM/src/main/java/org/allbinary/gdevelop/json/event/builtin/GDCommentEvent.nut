/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

::GDCommentEvent <- class(::GDEvent) {
    static jclassname = "GDCommentEvent";
    static jpackage = "org.allbinary.gdevelop.json.event.builtin";
    static jinterfaces = " ";
    r = 0;
    g = 0;
    b = 0;
    textR = 0;
    textG = 0;
    textB = 0;
    comment1 = null;
    comment2 = null;

    function initFields_GDCommentEvent() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDCommentEvent_2(type_, jsonObject) {
        ::GDEvent.jinit_GDEvent_2.call(this, type_, jsonObject);
        this.initFields_GDCommentEvent();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        local colorJSONObject = jsonObject.getJSONObject_1(gdProjectStrings.COLOR);
        this.r = colorJSONObject.getInt_1(gdProjectStrings.R);
        this.g = colorJSONObject.getInt_1(gdProjectStrings.G);
        this.b = colorJSONObject.getInt_1(gdProjectStrings.B);
        this.textR = colorJSONObject.getInt_1(gdProjectStrings.TEXT_R);
        this.textG = colorJSONObject.getInt_1(gdProjectStrings.TEXT_G);
        this.textB = colorJSONObject.getInt_1(gdProjectStrings.TEXT_B);
        this.comment1 = jsonObject.getString_1(gdProjectStrings.COMMENT);
        if (jsonObject.has_1(gdProjectStrings.COMMENT2)) {
            this.comment2 = jsonObject.getString_1(gdProjectStrings.COMMENT2);
        } else {
            this.comment2 = ::StringUtil.getInstance_0().NULL_STRING;
        }
        return this;
    }
}


