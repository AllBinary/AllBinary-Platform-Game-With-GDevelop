/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDObject {
    public final jsonObject : JSONObject;
    public final type : String;
    public final name : String;
    public final tags : String = null;
    public final variableList : BasicArrayList = new BasicArrayListD();
    public final effectsList : BasicArrayList = new BasicArrayListD();
    public final behaviorContentList : BasicArrayList = new BasicArrayListD();
    public function new(type : String, jsonObject : JSONObject) {
        this.jsonObject = jsonObject;
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        this.type = type;
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        if (jsonObject.has(gdProjectStrings.TAGS)) {
            this.tags = jsonObject.getString(gdProjectStrings.TAGS);
        } else {
            this.tags = StringUtil.getInstance().EMPTY_STRING;
        }
        final variableJSONArray : JSONArray = (jsonObject.has(gdProjectStrings.VARIABLES) ? jsonObject.getJSONArray(gdProjectStrings.VARIABLES) : new JSONArray());
        var size : Int = variableJSONArray.length();
        for (index in 0...size) {
            this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index)));
        }
        if (jsonObject.has(gdProjectStrings.EFFECTS)) {
            final effectsJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.EFFECTS);
            size = effectsJSONArray.length();
            for (index in 0...size) {
                this.effectsList.add(new GDEffect(effectsJSONArray.getJSONObject(index)));
            }
        }
        final behaviorsJSONArray : JSONArray = (jsonObject.has(gdProjectStrings.BEHAVIORS) ? jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS) : new JSONArray());
        size = behaviorsJSONArray.length();
        for (index in 0...size) {
            this.behaviorContentList.add(new GDBehavior(behaviorsJSONArray.getJSONObject(index)));
        }
    }

}

