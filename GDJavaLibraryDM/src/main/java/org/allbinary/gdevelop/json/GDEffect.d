/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDEffect;

import jall;
static import org_allbinary_util_ABHashMap;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;

class GDEffect : JObjectBase
{
    alias ABHashMap = org_allbinary_util_ABHashMap.ABHashMap;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    string name; alias name_jfield = name;
    string effectType; alias effectType_jfield = effectType;
    ABHashMap doubleParameterMap; alias doubleParameterMap_jfield = doubleParameterMap;
    ABHashMap stringParameterMap; alias stringParameterMap_jfield = stringParameterMap;
    ABHashMap booleanParameterMap; alias booleanParameterMap_jfield = booleanParameterMap;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDEffect()
{
    this.doubleParameterMap = new ABHashMap();
    this.stringParameterMap = new ABHashMap();
    this.booleanParameterMap = new ABHashMap();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDEffect();
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.effectType = jsonObject.getString(gdProjectStrings.EFFECT_TYPE);
    }
}

