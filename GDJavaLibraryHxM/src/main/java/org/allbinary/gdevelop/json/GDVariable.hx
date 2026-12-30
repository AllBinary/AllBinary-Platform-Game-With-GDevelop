/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.ABHashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDVariable {
    public final type : String;
    public final string : String;
    public final value : Float;
    public final boolValue : Bool;
    public final childVariableMap : ABHashMap<String, GDVariable> = new ABHashMap<String, GDVariable>();
    public final childVariableList : BasicArrayList = new BasicArrayListD();
    public function new(jsonObject : JSONObject) {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final typeFactory : GDTypeFactory = GDTypeFactory.getInstance();
        this.type = typeFactory.get(jsonObject.getString(gdProjectStrings.TYPE));
        var string : String = null;
        var value : Float = 0.0;
        var boolValue : Bool = false;
        if (typeFactory.isPrimitive(this.type)) {
            if (this.type == typeFactory.STRING) {
                string = jsonObject.getString(gdProjectStrings.VALUE);
                value = 0.0;
                boolValue = false;
            } else if (this.type == typeFactory.NUMBER) {
                string = StringUtil.getInstance().EMPTY_STRING;
                value = jre.lang.JavaNumber.toFloat(jsonObject.getDouble(gdProjectStrings.VALUE));
                boolValue = false;
            } else if (this.type == typeFactory.BOOLEAN) {
                string = StringUtil.getInstance().EMPTY_STRING;
                value = 0.0;
                boolValue = jsonObject.getBoolean(gdProjectStrings.VALUE);
            } else {
                string = StringUtil.getInstance().EMPTY_STRING;
                value = 0.0;
                boolValue = false;
            }
        } else {
            string = StringUtil.getInstance().EMPTY_STRING;
            value = 0.0;
            boolValue = false;
            if (jsonObject.has(gdProjectStrings.CHILDREN)) {
                final variableJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.CHILDREN);
                final size : Int = variableJSONArray.length();
                var childJSONObject : JSONObject = null;
                for (index in 0...size) {
                    childJSONObject = variableJSONArray.getJSONObject(index);
                    if (this.type == typeFactory.STRUCTURE) {
                        this.childVariableMap.put(childJSONObject.getString(gdProjectStrings.NAME), new GDVariable(childJSONObject));
                    } else if (this.type == typeFactory.ARRAY) {
                        this.childVariableList.add(new GDVariable(childJSONObject));
                    }
                }
            }
        }
        this.string = string;
        this.value = value;
        this.boolValue = boolValue;
    }

}

