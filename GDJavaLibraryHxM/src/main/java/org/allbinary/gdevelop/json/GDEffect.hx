/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.util.ABHashMap;
import org.json.JSONObject;

class GDEffect {
    public final name : String;
    public final effectType : String;
    public final doubleParameterMap : ABHashMap<String, Null<Float>> = new ABHashMap<String, Null<Float>>();
    public final stringParameterMap : ABHashMap<String, String> = new ABHashMap<String, String>();
    public final booleanParameterMap : ABHashMap<String, Null<Bool>> = new ABHashMap<String, Null<Bool>>();
    public function new(jsonObject : JSONObject) {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.effectType = jsonObject.getString(gdProjectStrings.EFFECT_TYPE);
    }

}

