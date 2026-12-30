/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDBehavior <- class(::JObject) {
    static jclassname = "GDBehavior";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    name = null;
    type_ = null;
    jsonObject = null;

    function initFields_GDBehavior() {
        ;
        ;
        ;
    }
    

    function jinit_GDBehavior_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDBehavior();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.type_ = jsonObject.getString_1(gdProjectStrings.TYPE);
        this.name = jsonObject.getString_1(gdProjectStrings.NAME);
        this.jsonObject = jsonObject;
        return this;
    }
}


