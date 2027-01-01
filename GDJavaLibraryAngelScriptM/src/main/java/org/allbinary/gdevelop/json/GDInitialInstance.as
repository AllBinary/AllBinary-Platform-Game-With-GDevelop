/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDInitialInstance : JObjectBase
{
    ABHashMap@ numberPropertiesMap;
    ABHashMap@ stringPropertiesMap;
    string name;
    double x;
    double y;
    double angle;
    int zOrder;
    string layer;
    bool personalizedSize;
    double width;
    double height;
    BasicArrayList@ initialVariableList;
    string persistentUuid;

    // Java field initializers run after the super constructor
    void jfields_GDInitialInstance()
    {
    @this.numberPropertiesMap = ABHashMap().jinit_ABHashMap();
    @this.stringPropertiesMap = ABHashMap().jinit_ABHashMap();
    
    
    
    
    
    
    
    
    
    @this.initialVariableList = BasicArrayListD().jinit_BasicArrayListD();
    
    }
    

    GDInitialInstance@ jinit_GDInitialInstance(JSONObject@ jsonObject)
    {
        this.jfields_GDInitialInstance();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.x = jsonObject.getDouble(gdProjectStrings.X);
        this.y = jsonObject.getDouble(gdProjectStrings.Y);
        this.angle = jsonObject.getDouble(gdProjectStrings.ANGLE);
        this.zOrder = jsonObject.getInt(gdProjectStrings.Z_ORDER);
        this.personalizedSize = jsonObject.getBoolean(gdProjectStrings.CUSTOM_SIZE);
        this.layer = jsonObject.getString(gdProjectStrings.LAYER);
        this.width = (this.personalizedSize || jsonObject.has(gdProjectStrings.WIDTH) ? jsonObject.getDouble(gdProjectStrings.WIDTH) : 0);
        this.height = (this.personalizedSize || jsonObject.has(gdProjectStrings.HEIGHT) ? jsonObject.getDouble(gdProjectStrings.HEIGHT) : 0);
        this.persistentUuid = (jsonObject.has(gdProjectStrings.PERSISTED_UUID) ? jsonObject.getString(gdProjectStrings.PERSISTED_UUID) : "");
        JSONArray@ numberPropertiesJSONArray = jsonObject.getJSONArray(gdProjectStrings.NUMBER_PROPERTIES);
        int size = numberPropertiesJSONArray.length();
        JSONObject@ nextJSONObject;
        string name = "";
        JDouble@ valueAsDouble;
        for (int index = 0; index < size; index++) {
            @nextJSONObject = numberPropertiesJSONArray.getJSONObject(index);
            name = nextJSONObject.getString(gdProjectStrings.NAME);
            @valueAsDouble = Double::valueOf(nextJSONObject.getDouble(gdProjectStrings.VALUE));
            this.numberPropertiesMap.put(jbox(name), valueAsDouble);
        }
        JSONArray@ stringPropertiesJSONArray = jsonObject.getJSONArray(gdProjectStrings.STRING_PROPERTIES);
        size = stringPropertiesJSONArray.length();
        string value = "";
        for (int index = 0; index < size; index++) {
            @nextJSONObject = stringPropertiesJSONArray.getJSONObject(index);
            name = nextJSONObject.getString(gdProjectStrings.NAME);
            value = nextJSONObject.getString(gdProjectStrings.VALUE);
            this.stringPropertiesMap.put(jbox(name), jbox(value));
        }
        JSONArray@ variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.INITIAL_VARIABLE);
        size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.initialVariableList.add(GDVariable().jinit_GDVariable(variableJSONArray.getJSONObject(index)));
        }
        return this;
    }
}

