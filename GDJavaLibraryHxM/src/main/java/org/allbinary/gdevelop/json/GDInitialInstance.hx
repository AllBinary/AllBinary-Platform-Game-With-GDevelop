/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.util.ABHashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDInitialInstance {
    public final numberPropertiesMap : ABHashMap<String, Null<Float>> = new ABHashMap<String, Null<Float>>();
    public final stringPropertiesMap : ABHashMap<String, String> = new ABHashMap<String, String>();
    public final name : String;
    public final x : Float;
    public final y : Float;
    public final angle : Float;
    public final zOrder : Int;
    public final layer : String;
    public final personalizedSize : Bool;
    public final width : Float;
    public final height : Float;
    public final initialVariableList : BasicArrayList = new BasicArrayListD();
    public final persistentUuid : String;
    public function new(jsonObject : JSONObject) {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.x = jre.lang.JavaNumber.toFloat(jsonObject.getDouble(gdProjectStrings.X));
        this.y = jre.lang.JavaNumber.toFloat(jsonObject.getDouble(gdProjectStrings.Y));
        this.angle = jre.lang.JavaNumber.toFloat(jsonObject.getDouble(gdProjectStrings.ANGLE));
        this.zOrder = jsonObject.getInt(gdProjectStrings.Z_ORDER);
        this.personalizedSize = jsonObject.getBoolean(gdProjectStrings.CUSTOM_SIZE);
        this.layer = jsonObject.getString(gdProjectStrings.LAYER);
        this.width = (this.personalizedSize || jsonObject.has(gdProjectStrings.WIDTH) ? jsonObject.getDouble(gdProjectStrings.WIDTH) : 0);
        this.height = (this.personalizedSize || jsonObject.has(gdProjectStrings.HEIGHT) ? jsonObject.getDouble(gdProjectStrings.HEIGHT) : 0);
        this.persistentUuid = (jsonObject.has(gdProjectStrings.PERSISTED_UUID) ? jsonObject.getString(gdProjectStrings.PERSISTED_UUID) : "");
        final numberPropertiesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.NUMBER_PROPERTIES);
        var size : Int = numberPropertiesJSONArray.length();
        var nextJSONObject : JSONObject = null;
        var name : String = null;
        var valueAsDouble : Null<Float> = null;
        for (index in 0...size) {
            nextJSONObject = numberPropertiesJSONArray.getJSONObject(index);
            name = nextJSONObject.getString(gdProjectStrings.NAME);
            valueAsDouble = nextJSONObject.getDouble(gdProjectStrings.VALUE);
            this.numberPropertiesMap.put(name, valueAsDouble);
        }
        final stringPropertiesJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.STRING_PROPERTIES);
        size = stringPropertiesJSONArray.length();
        var value : String = null;
        for (index in 0...size) {
            nextJSONObject = stringPropertiesJSONArray.getJSONObject(index);
            name = nextJSONObject.getString(gdProjectStrings.NAME);
            value = nextJSONObject.getString(gdProjectStrings.VALUE);
            this.stringPropertiesMap.put(name, value);
        }
        final variableJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.INITIAL_VARIABLE);
        size = variableJSONArray.length();
        for (index in 0...size) {
            this.initialVariableList.add(new GDVariable(variableJSONArray.getJSONObject(index)));
        }
    }

}

