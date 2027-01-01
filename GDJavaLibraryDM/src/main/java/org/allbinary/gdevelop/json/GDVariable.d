/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDVariable;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_ABHashMap;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_GDTypeFactory;

class GDVariable : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ABHashMap = org_allbinary_util_ABHashMap.ABHashMap;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDTypeFactory = org_allbinary_gdevelop_json_GDTypeFactory.GDTypeFactory;
    string type; alias type_jfield = type;
    string string_; alias string__jfield = string_;
    double value = 0; alias value_jfield = value;
    bool boolValue; alias boolValue_jfield = boolValue;
    ABHashMap childVariableMap; alias childVariableMap_jfield = childVariableMap;
    BasicArrayList childVariableList; alias childVariableList_jfield = childVariableList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDVariable()
{
    this.childVariableMap = new ABHashMap();
    this.childVariableList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDVariable();
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        GDTypeFactory typeFactory = GDTypeFactory.getInstance();
        this.type = typeFactory.get(jsonObject.getString(gdProjectStrings.TYPE));
        string string_;
        double value;
        bool boolValue;
        if (typeFactory.isPrimitive(this.type)) {
            if (this.type == typeFactory.STRING) {
                string_ = jsonObject.getString(gdProjectStrings.VALUE);
                value = 0.0;
                boolValue = false;
            } else if (this.type == typeFactory.NUMBER) {
                string_ = StringUtil.getInstance().EMPTY_STRING;
                value = jsonObject.getDouble(gdProjectStrings.VALUE);
                boolValue = false;
            } else if (this.type == typeFactory.BOOLEAN) {
                string_ = StringUtil.getInstance().EMPTY_STRING;
                value = 0.0;
                boolValue = jsonObject.getBoolean(gdProjectStrings.VALUE);
            } else {
                string_ = StringUtil.getInstance().EMPTY_STRING;
                value = 0.0;
                boolValue = false;
            }
        } else {
            string_ = StringUtil.getInstance().EMPTY_STRING;
            value = 0.0;
            boolValue = false;
            if (jsonObject.has(gdProjectStrings.CHILDREN)) {
                JSONArray variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.CHILDREN);
                int size = variableJSONArray.length();
                JSONObject childJSONObject;
                for (int index = 0; index < size; index++) {
                    childJSONObject = variableJSONArray.getJSONObject(index);
                    if (this.type == typeFactory.STRUCTURE) {
                        this.childVariableMap.put(jbox(childJSONObject.getString(gdProjectStrings.NAME)), new GDVariable(childJSONObject));
                    } else if (this.type == typeFactory.ARRAY) {
                        this.childVariableList.add(new GDVariable(childJSONObject));
                    }
                }
            }
        }
        this.string_ = string_;
        this.value = value;
        this.boolValue = boolValue;
    }
}

