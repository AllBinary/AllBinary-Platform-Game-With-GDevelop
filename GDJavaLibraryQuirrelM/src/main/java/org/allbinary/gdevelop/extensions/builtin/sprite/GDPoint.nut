/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

::GDPoint <- class(::JObject) {
    static jclassname = "GDPoint";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.sprite";
    static jinterfaces = " ";
    logUtil = null;
    name = null;
    automatic = false;
    x = 0;
    y = 0;

    function initFields_GDPoint() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDPoint_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPoint();
        local projectStrings = ::GDProjectStrings.getInstance_0();
        this.name = jsonObject.getString_1(projectStrings.NAME);
        local automatic = false;
        if (jsonObject.has_1(projectStrings.AUTOMATIC)) {
            automatic = jsonObject.getBoolean_1(projectStrings.AUTOMATIC);
        }
        this.automatic = automatic;
        this.x = jsonObject.getInt_1(projectStrings.X);
        this.y = jsonObject.getInt_1(projectStrings.Y);
        return this;
    }
}


