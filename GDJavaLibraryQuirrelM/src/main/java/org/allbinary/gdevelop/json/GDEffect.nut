/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDEffect <- class(::JObject) {
    static jclassname = "GDEffect";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    name = null;
    effectType = null;
    doubleParameterMap = null;
    stringParameterMap = null;
    booleanParameterMap = null;

    function initFields_GDEffect() {
        ;
        ;
        this.doubleParameterMap = ::ABHashMap().jinit_ABHashMap_0();
        this.stringParameterMap = ::ABHashMap().jinit_ABHashMap_0();
        this.booleanParameterMap = ::ABHashMap().jinit_ABHashMap_0();
    }
    

    function jinit_GDEffect_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDEffect();
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        this.name = jsonObject.getString_1(gdProjectStrings.NAME);
        this.effectType = jsonObject.getString_1(gdProjectStrings.EFFECT_TYPE);
        return this;
    }
}


