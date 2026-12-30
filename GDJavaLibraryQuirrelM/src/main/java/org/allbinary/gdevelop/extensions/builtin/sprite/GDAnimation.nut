/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

::GDAnimation <- class(::JObject) {
    static jclassname = "GDAnimation";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.sprite";
    static jinterfaces = " ";
    name = null;
    useMultipleDirections = false;
    directionList = null;

    function initFields_GDAnimation() {
        ;
        ;
        this.directionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDAnimation_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDAnimation();
        local projectStrings = ::GDProjectStrings.getInstance_0();
        this.name = jsonObject.getString_1(projectStrings.NAME);
        this.useMultipleDirections = jsonObject.getBoolean_1(projectStrings.USE_MULTIPLE_DIRECTIONS);
        local jsonArray = jsonObject.getJSONArray_1(projectStrings.DIRECTIONS);
        local size = ::jcall(jsonArray, "length_0");
        for (local index = 0; (index < size); index++) {
            this.directionList.add_1(::GDDirection().jinit_GDDirection_1(jsonArray.getJSONObject_1(index)));
        }
        return this;
    }
}


