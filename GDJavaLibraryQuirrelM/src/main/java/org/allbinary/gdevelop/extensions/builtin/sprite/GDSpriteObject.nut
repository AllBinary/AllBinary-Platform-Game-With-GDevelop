/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

::GDSpriteObject <- class(::GDObject) {
    static jclassname = "GDSpriteObject";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.sprite";
    static jinterfaces = " ";
    animationList = null;

    function initFields_GDSpriteObject() {
        this.animationList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDSpriteObject_2(type_, jsonObject) {
        ::GDObject.jinit_GDObject_2.call(this, type_, jsonObject);
        this.initFields_GDSpriteObject();
        local projectStrings = ::GDProjectStrings.getInstance_0();
        local jsonArray = jsonObject.getJSONArray_1(projectStrings.ANIMATIONS);
        local size = ::jcall(jsonArray, "length_0");
        for (local index = 0; (index < size); index++) {
            this.animationList.add_1(::GDAnimation().jinit_GDAnimation_1(jsonArray.getJSONObject_1(index)));
        }
        return this;
    }
}


