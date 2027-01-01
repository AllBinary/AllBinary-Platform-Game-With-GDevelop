/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDVariable : JObjectBase
{
    string type;
    string string_;
    double value;
    bool boolValue;
    ABHashMap@ childVariableMap;
    BasicArrayList@ childVariableList;

    // Java field initializers run after the super constructor
    void jfields_GDVariable()
    {
    
    
    
    
    @this.childVariableMap = ABHashMap().jinit_ABHashMap();
    @this.childVariableList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDVariable@ jinit_GDVariable(JSONObject@ jsonObject)
    {
        this.jfields_GDVariable();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        GDTypeFactory@ typeFactory = GDTypeFactory::getInstance();
        this.type = typeFactory.get(jsonObject.getString(gdProjectStrings.TYPE));
        string string_ = "";
        double value = 0.0;
        bool boolValue = false;
        if (typeFactory.isPrimitive(this.type)) {
            if (this.type == typeFactory.STRING) {
                string_ = jsonObject.getString(gdProjectStrings.VALUE);
                value = 0.0;
                boolValue = false;
            } else if (this.type == typeFactory.NUMBER) {
                string_ = StringUtil::getInstance().EMPTY_STRING;
                value = jsonObject.getDouble(gdProjectStrings.VALUE);
                boolValue = false;
            } else if (this.type == typeFactory.BOOLEAN) {
                string_ = StringUtil::getInstance().EMPTY_STRING;
                value = 0.0;
                boolValue = jsonObject.getBoolean(gdProjectStrings.VALUE);
            } else {
                string_ = StringUtil::getInstance().EMPTY_STRING;
                value = 0.0;
                boolValue = false;
            }
        } else {
            string_ = StringUtil::getInstance().EMPTY_STRING;
            value = 0.0;
            boolValue = false;
            if (jsonObject.has(gdProjectStrings.CHILDREN)) {
                JSONArray@ variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.CHILDREN);
                int size = variableJSONArray.length();
                JSONObject@ childJSONObject;
                for (int index = 0; index < size; index++) {
                    @childJSONObject = variableJSONArray.getJSONObject(index);
                    if (this.type == typeFactory.STRUCTURE) {
                        auto jo1 = jbox(childJSONObject.getString(gdProjectStrings.NAME)); this.childVariableMap.put(jo1, GDVariable().jinit_GDVariable(childJSONObject));
                    } else if (this.type == typeFactory.ARRAY) {
                        this.childVariableList.add(GDVariable().jinit_GDVariable(childJSONObject));
                    }
                }
            }
        }
        this.string_ = string_;
        this.value = value;
        this.boolValue = boolValue;
        return this;
    }
}

