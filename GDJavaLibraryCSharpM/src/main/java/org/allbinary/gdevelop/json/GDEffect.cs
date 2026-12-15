/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using org.allbinary.util;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json;

public class GDEffect
{
    public readonly string name;
    public readonly string effectType;
    public readonly ABHashMap<string, double?> doubleParameterMap = new ABHashMap<string, double?>();
    public readonly ABHashMap<string, string> stringParameterMap = new ABHashMap<string, string>();
    public readonly ABHashMap<string, bool?> booleanParameterMap = new ABHashMap<string, bool?>();
    public GDEffect(JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.effectType = jsonObject.getString(gdProjectStrings.EFFECT_TYPE);
    }

}

