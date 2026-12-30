/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

::GDJsonResource <- class(::GDResource) {
    static jclassname = "GDJsonResource";
    static jpackage = "org.allbinary.gdevelop.json.resource";
    static jinterfaces = " ";
    disablePreload = false;

    function initFields_GDJsonResource() {
        ;
    }
    

    function jinit_GDJsonResource_2(kind, jsonObject) {
        ::GDResource.jinit_GDResource_2.call(this, kind, jsonObject);
        this.initFields_GDJsonResource();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.disablePreload = jsonObject.getBoolean_1(gdProjectStrings.DISABLE_PRELOAD);
        return this;
    }
}


