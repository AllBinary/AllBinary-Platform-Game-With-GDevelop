/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

class GDImageResource extends ::GDResource {
    static jclassname = "GDImageResource";
    static jpackage = "org.allbinary.gdevelop.json.resource";
    static jinterfaces = " ";
    smooth = false;

    function initFields_GDImageResource() {
        ;
    }
    

    function jinit_GDImageResource_2(kind, jsonObject) {
        base.jinit_GDResource_2(kind, jsonObject);
        this.initFields_GDImageResource();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.smooth = jsonObject.optBoolean_2(gdProjectStrings.SMOOTHED, false);
        return this;
    }
}


