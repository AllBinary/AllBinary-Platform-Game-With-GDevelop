/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDInitialInstance;

import jall;
static import org_allbinary_util_ABHashMap;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_GDVariable;

class GDInitialInstance : JObjectBase
{
    alias ABHashMap = org_allbinary_util_ABHashMap.ABHashMap;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDVariable = org_allbinary_gdevelop_json_GDVariable.GDVariable;
    ABHashMap numberPropertiesMap; alias numberPropertiesMap_jfield = numberPropertiesMap;
    ABHashMap stringPropertiesMap; alias stringPropertiesMap_jfield = stringPropertiesMap;
    string name; alias name_jfield = name;
    double x = 0; alias x_jfield = x;
    double y = 0; alias y_jfield = y;
    double angle = 0; alias angle_jfield = angle;
    int zOrder; alias zOrder_jfield = zOrder;
    string layer; alias layer_jfield = layer;
    bool personalizedSize; alias personalizedSize_jfield = personalizedSize;
    double width = 0; alias width_jfield = width;
    double height = 0; alias height_jfield = height;
    BasicArrayList initialVariableList; alias initialVariableList_jfield = initialVariableList;
    string persistentUuid; alias persistentUuid_jfield = persistentUuid;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDInitialInstance()
{
    this.numberPropertiesMap = new ABHashMap();
    this.stringPropertiesMap = new ABHashMap();
    this.initialVariableList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDInitialInstance();
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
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
        JSONArray numberPropertiesJSONArray = jsonObject.getJSONArray(gdProjectStrings.NUMBER_PROPERTIES);
        int size = numberPropertiesJSONArray.length();
        JSONObject nextJSONObject;
        string name;
        Double valueAsDouble;
        for (int index = 0; index < size; index++) {
            nextJSONObject = numberPropertiesJSONArray.getJSONObject(index);
            name = nextJSONObject.getString(gdProjectStrings.NAME);
            valueAsDouble = Double.valueOf(nextJSONObject.getDouble(gdProjectStrings.VALUE));
            this.numberPropertiesMap.put(jbox(name), valueAsDouble);
        }
        JSONArray stringPropertiesJSONArray = jsonObject.getJSONArray(gdProjectStrings.STRING_PROPERTIES);
        size = stringPropertiesJSONArray.length();
        string value;
        for (int index = 0; index < size; index++) {
            nextJSONObject = stringPropertiesJSONArray.getJSONObject(index);
            name = nextJSONObject.getString(gdProjectStrings.NAME);
            value = nextJSONObject.getString(gdProjectStrings.VALUE);
            this.stringPropertiesMap.put(jbox(name), jbox(value));
        }
        JSONArray variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.INITIAL_VARIABLE);
        size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.initialVariableList.add(new GDVariable(variableJSONArray.getJSONObject(index)));
        }
    }
}

