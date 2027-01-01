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
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json;

public class GDInitialInstance
{
    public readonly ABHashMap<string, double?> numberPropertiesMap = new ABHashMap<string, double?>();
    public readonly ABHashMap<string, string> stringPropertiesMap = new ABHashMap<string, string>();
    public readonly string name;
    public readonly double x;
    public readonly double y;
    public readonly double angle;
    public readonly int zOrder;
    public readonly string layer;
    public readonly bool personalizedSize;
    public readonly double width;
    public readonly double height;
    public readonly BasicArrayList initialVariableList = new BasicArrayListD();
    public readonly string persistentUuid;
    public GDInitialInstance(JSONObject jsonObject)
    {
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
        JSONObject nextJSONObject = null;
        string name = null;
        double? valueAsDouble = null;
        for (int index_swtLocal0 = 0; index_swtLocal0 < size; index_swtLocal0++) {
            nextJSONObject = numberPropertiesJSONArray.getJSONObject(index_swtLocal0);
            name = nextJSONObject.getString(gdProjectStrings.NAME);
            valueAsDouble = nextJSONObject.getDouble(gdProjectStrings.VALUE);
            this.numberPropertiesMap.put(name, valueAsDouble);
        }
        JSONArray stringPropertiesJSONArray = jsonObject.getJSONArray(gdProjectStrings.STRING_PROPERTIES);
        size = stringPropertiesJSONArray.length();
        string value = null;
        for (int index_swtLocal1 = 0; index_swtLocal1 < size; index_swtLocal1++) {
            nextJSONObject = stringPropertiesJSONArray.getJSONObject(index_swtLocal1);
            name = nextJSONObject.getString(gdProjectStrings.NAME);
            value = nextJSONObject.getString(gdProjectStrings.VALUE);
            this.stringPropertiesMap.put(name, value);
        }
        JSONArray variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.INITIAL_VARIABLE);
        size = variableJSONArray.length();
        for (int index_swtLocal2 = 0; index_swtLocal2 < size; index_swtLocal2++) {
            this.initialVariableList.add(new GDVariable(variableJSONArray.getJSONObject(index_swtLocal2)));
        }
    }

}

