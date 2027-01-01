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
    JSONObject jsonObject; alias jsonObject_jfield = jsonObject;
    string type; alias type_jfield = type;
    string name; alias name_jfield = name;
    string tags; alias tags_jfield = tags;
    BasicArrayList variableList; alias variableList_jfield = variableList;
    BasicArrayList effectsList; alias effectsList_jfield = effectsList;
    BasicArrayList behaviorContentList; alias behaviorContentList_jfield = behaviorContentList;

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
        JSONArray variableJSONArray = (jsonObject.has(gdProjectStrings.VARIABLES) ? jsonObject.getJSONArray(gdProjectStrings.VARIABLES) : new JSONArray());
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
        JSONArray behaviorsJSONArray = (jsonObject.has(gdProjectStrings.BEHAVIORS) ? jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS) : new JSONArray());
        size = behaviorsJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.behaviorContentList.add(new GDBehavior(behaviorsJSONArray.getJSONObject(index)));
        }
    }
}

