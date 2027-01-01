/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDObject : JObjectBase
{
    JSONObject@ jsonObject;
    string type;
    string name;
    string tags;
    BasicArrayList@ variableList;
    BasicArrayList@ effectsList;
    BasicArrayList@ behaviorContentList;

    // Java field initializers run after the super constructor
    void jfields_GDObject()
    {
    
    
    
    
    @this.variableList = BasicArrayListD().jinit_BasicArrayListD();
    @this.effectsList = BasicArrayListD().jinit_BasicArrayListD();
    @this.behaviorContentList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDObject@ jinit_GDObject(string type, JSONObject@ jsonObject)
    {
        this.jfields_GDObject();
        @this.jsonObject = jsonObject;
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        this.type = type;
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        if (jsonObject.has(gdProjectStrings.TAGS)) {
            this.tags = jsonObject.getString(gdProjectStrings.TAGS);
        } else {
            this.tags = StringUtil::getInstance().EMPTY_STRING;
        }
        JSONArray@ variableJSONArray = (jsonObject.has(gdProjectStrings.VARIABLES) ? jsonObject.getJSONArray(gdProjectStrings.VARIABLES) : JSONArray().jinit_JSONArray());
        int size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.variableList.add(GDVariable().jinit_GDVariable(variableJSONArray.getJSONObject(index)));
        }
        if (jsonObject.has(gdProjectStrings.EFFECTS)) {
            JSONArray@ effectsJSONArray = jsonObject.getJSONArray(gdProjectStrings.EFFECTS);
            size = effectsJSONArray.length();
            for (int index = 0; index < size; index++) {
                this.effectsList.add(GDEffect().jinit_GDEffect(effectsJSONArray.getJSONObject(index)));
            }
        }
        JSONArray@ behaviorsJSONArray = (jsonObject.has(gdProjectStrings.BEHAVIORS) ? jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS) : JSONArray().jinit_JSONArray());
        size = behaviorsJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.behaviorContentList.add(GDBehavior().jinit_GDBehavior(behaviorsJSONArray.getJSONObject(index)));
        }
        return this;
    }
}

