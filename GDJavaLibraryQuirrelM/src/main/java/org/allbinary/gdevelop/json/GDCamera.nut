/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDCamera <- class(::JObject) {
    static jclassname = "GDCamera";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    defaultSize = false;
    defaultViewport = false;
    x1 = 0.0;
    y1 = 0.0;
    x2 = 0.0;
    y2 = 0.0;
    width = 0.0;
    height = 0.0;

    function initFields_GDCamera() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDCamera_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDCamera();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.defaultSize = jsonObject.getBoolean_1(gdProjectStrings.DEFAULT_SIZE);
        this.defaultViewport = jsonObject.getBoolean_1(gdProjectStrings.DEFAULT_VIEWPORT);
        this.width = jsonObject.getDouble_1(gdProjectStrings.WIDTH);
        this.height = jsonObject.getDouble_1(gdProjectStrings.HEIGHT);
        this.x1 = jsonObject.getDouble_1(gdProjectStrings.VIEWPORT_LEFT);
        this.y1 = jsonObject.getDouble_1(gdProjectStrings.VIEWPORT_TOP);
        this.x2 = jsonObject.getDouble_1(gdProjectStrings.VIEWPORT_RIGHT);
        this.y2 = jsonObject.getDouble_1(gdProjectStrings.VIEWPORT_BOTTOM);
        return this;
    }
}


