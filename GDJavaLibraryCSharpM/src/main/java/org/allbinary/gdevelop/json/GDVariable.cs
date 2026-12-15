/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using org.allbinary.util;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json;

public class GDVariable
{
    public readonly string type;
    public readonly string @string;
    public readonly double value;
    public readonly bool boolValue;
    public readonly ABHashMap<string, GDVariable> childVariableMap = new ABHashMap<string, GDVariable>();
    public readonly BasicArrayList childVariableList = new BasicArrayListD();
    public GDVariable(JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        GDTypeFactory typeFactory = GDTypeFactory.getInstance();
        this.type = typeFactory.get(jsonObject.getString(gdProjectStrings.TYPE));
        string @string = null;
        double value = 0.0;
        bool boolValue = false;
        if (typeFactory.isPrimitive(this.type)) {
            if (this.type == typeFactory.STRING) {
                @string = jsonObject.getString(gdProjectStrings.VALUE);
                value = 0.0;
                boolValue = false;
            } else if (this.type == typeFactory.NUMBER) {
                @string = StringUtil.getInstance().EMPTY_STRING;
                value = jsonObject.getDouble(gdProjectStrings.VALUE);
                boolValue = false;
            } else if (this.type == typeFactory.BOOLEAN) {
                @string = StringUtil.getInstance().EMPTY_STRING;
                value = 0.0;
                boolValue = jsonObject.getBoolean(gdProjectStrings.VALUE);
            } else {
                @string = StringUtil.getInstance().EMPTY_STRING;
                value = 0.0;
                boolValue = false;
            }
        } else {
            @string = StringUtil.getInstance().EMPTY_STRING;
            value = 0.0;
            boolValue = false;
            if (jsonObject.has(gdProjectStrings.CHILDREN)) {
                JSONArray variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.CHILDREN);
                int size = variableJSONArray.length();
                JSONObject childJSONObject = null;
                for (int index = 0; index < size; index++) {
                    childJSONObject = variableJSONArray.getJSONObject(index);
                    if (this.type == typeFactory.STRUCTURE) {
                        this.childVariableMap.put(childJSONObject.getString(gdProjectStrings.NAME), new GDVariable(childJSONObject));
                    } else if (this.type == typeFactory.ARRAY) {
                        this.childVariableList.add(new GDVariable(childJSONObject));
                    }
                }
            }
        }
        this.@string = @string;
        this.value = value;
        this.boolValue = boolValue;
    }

}

