/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDEffect : JObjectBase
{
    string name;
    string effectType;
    ABHashMap@ doubleParameterMap;
    ABHashMap@ stringParameterMap;
    ABHashMap@ booleanParameterMap;

    // Java field initializers run after the super constructor
    void jfields_GDEffect()
    {
    
    
    @this.doubleParameterMap = ABHashMap().jinit_ABHashMap();
    @this.stringParameterMap = ABHashMap().jinit_ABHashMap();
    @this.booleanParameterMap = ABHashMap().jinit_ABHashMap();
    }
    

    GDEffect@ jinit_GDEffect(JSONObject@ jsonObject)
    {
        this.jfields_GDEffect();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.effectType = jsonObject.getString(gdProjectStrings.EFFECT_TYPE);
        return this;
    }
}

