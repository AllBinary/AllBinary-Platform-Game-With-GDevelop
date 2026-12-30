/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

::GDTileMapObject <- class(::GDObject) {
    static jclassname = "GDTileMapObject";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.sprite";
    static jinterfaces = " ";
    content = null;

    function initFields_GDTileMapObject() {
        ;
    }
    

    function jinit_GDTileMapObject_2(type_, jsonObject) {
        ::GDObject.jinit_GDObject_2.call(this, type_, jsonObject);
        this.initFields_GDTileMapObject();
        local projectStrings = ::GDProjectStrings.getInstance_0();
        local contentJSONObject = jsonObject.getJSONObject_1(projectStrings.CONTENT);
        this.content = ::GDContent().jinit_GDContent_1(contentJSONObject);
        return this;
    }
}


