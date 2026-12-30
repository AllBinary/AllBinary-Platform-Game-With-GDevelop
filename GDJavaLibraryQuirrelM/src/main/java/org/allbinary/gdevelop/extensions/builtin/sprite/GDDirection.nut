/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

::GDDirection <- class(::JObject) {
    static jclassname = "GDDirection";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.sprite";
    static jinterfaces = " ";
    logUtil = null;
    looping = false;
    timeBetweenFrames = 0;
    spriteList = null;

    function initFields_GDDirection() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        this.spriteList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDDirection_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDDirection();
        local projectStrings = ::GDProjectStrings.getInstance_0();
        this.looping = jsonObject.getBoolean_1(projectStrings.LOOPING);
        this.timeBetweenFrames = jsonObject.getInt_1(projectStrings.TIME_BETWEEN_FRAMES);
        local jsonArray = jsonObject.getJSONArray_1(projectStrings.SPRITES);
        local size = ::jcall(jsonArray, "length_0");
        for (local index = 0; (index < size); index++) {
            this.spriteList.add_1(::GDSprite().jinit_GDSprite_1(jsonArray.getJSONObject_1(index)));
        }
        return this;
    }
}


