/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDObject;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_GDVariable;
static import org_allbinary_gdevelop_json_GDEffect;
static import org_allbinary_gdevelop_json_GDBehavior;

class GDObject : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDVariable = org_allbinary_gdevelop_json_GDVariable.GDVariable;
    alias GDEffect = org_allbinary_gdevelop_json_GDEffect.GDEffect;
    alias GDBehavior = org_allbinary_gdevelop_json_GDBehavior.GDBehavior;
    JSONObject jsonObject;
    string type;
    string name;
    string tags;
    BasicArrayList variableList;
    BasicArrayList effectsList;
    BasicArrayList behaviorContentList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDObject()
{
    this.variableList = new BasicArrayListD();
    this.effectsList = new BasicArrayListD();
    this.behaviorContentList = new BasicArrayListD();
}
    

    this(string type, JSONObject jsonObject)
    {
        this.jfields_GDObject();
        this.jsonObject = jsonObject;
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.type = type;
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        if (jsonObject.has(gdProjectStrings.TAGS)) {
            this.tags = jsonObject.getString(gdProjectStrings.TAGS);
        } else {
            this.tags = StringUtil.getInstance().EMPTY_STRING;
        }
        JSONArray variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.VARIABLES);
        int size = variableJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index)));
        }
        if (jsonObject.has(gdProjectStrings.EFFECTS)) {
            JSONArray effectsJSONArray = jsonObject.getJSONArray(gdProjectStrings.EFFECTS);
            size = effectsJSONArray.length();
            for (int index = 0; index < size; index++) {
                this.effectsList.add(new GDEffect(effectsJSONArray.getJSONObject(index)));
            }
        }
        JSONArray behaviorsJSONArray = jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS);
        size = behaviorsJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.behaviorContentList.add(new GDBehavior(behaviorsJSONArray.getJSONObject(index)));
        }
    }
}

