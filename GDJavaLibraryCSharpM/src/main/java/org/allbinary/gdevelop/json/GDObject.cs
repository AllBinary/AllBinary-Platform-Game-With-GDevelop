/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json;

public class GDObject
{
    public readonly JSONObject jsonObject;
    public readonly string type;
    public readonly string name;
    public readonly string tags = null;
    public readonly BasicArrayList variableList = new BasicArrayListD();
    public readonly BasicArrayList effectsList = new BasicArrayListD();
    public readonly BasicArrayList behaviorContentList = new BasicArrayListD();
    public GDObject(string type, JSONObject jsonObject)
    {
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
        for (int index_swtLocal0 = 0; index_swtLocal0 < size; index_swtLocal0++) {
            this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index_swtLocal0)));
        }
        if (jsonObject.has(gdProjectStrings.EFFECTS)) {
            JSONArray effectsJSONArray = jsonObject.getJSONArray(gdProjectStrings.EFFECTS);
            size = effectsJSONArray.length();
            for (int index_swtLocal1 = 0; index_swtLocal1 < size; index_swtLocal1++) {
                this.effectsList.add(new GDEffect(effectsJSONArray.getJSONObject(index_swtLocal1)));
            }
        }
        JSONArray behaviorsJSONArray = (jsonObject.has(gdProjectStrings.BEHAVIORS) ? jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS) : new JSONArray());
        size = behaviorsJSONArray.length();
        for (int index_swtLocal2 = 0; index_swtLocal2 < size; index_swtLocal2++) {
            this.behaviorContentList.add(new GDBehavior(behaviorsJSONArray.getJSONObject(index_swtLocal2)));
        }
    }

}

