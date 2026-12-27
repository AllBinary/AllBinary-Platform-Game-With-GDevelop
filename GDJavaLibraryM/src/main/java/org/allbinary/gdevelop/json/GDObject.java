/*
 * GDevelop to AllBinary Core
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights
 * reserved. This project is released under the MIT License.
 */

package org.allbinary.gdevelop.json;

import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 *
 * @author User
 */
public class GDObject
{
    public final JSONObject jsonObject;
    
    public final String type;
    public final String name;
    public final String tags;
    
    public final BasicArrayList variableList = new BasicArrayListD();
    
    public final BasicArrayList effectsList = new BasicArrayListD();
    public final BasicArrayList behaviorContentList = new BasicArrayListD();
    
    public GDObject(final String type, final JSONObject jsonObject) {
        
        this.jsonObject = jsonObject;
        
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();

        this.type = type;
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        if(jsonObject.has(gdProjectStrings.TAGS)) {
            this.tags = jsonObject.getString(gdProjectStrings.TAGS);
        } else {
            this.tags = StringUtil.getInstance().EMPTY_STRING;
        }
        
        final JSONArray variableJSONArray = jsonObject.has(gdProjectStrings.VARIABLES)
                ? jsonObject.getJSONArray(gdProjectStrings.VARIABLES) : new JSONArray();
        int size = variableJSONArray.length();
        for(int index = 0; index < size; index++) {
            this.variableList.add(new GDVariable(variableJSONArray.getJSONObject(index)));
        }        
        
        if(jsonObject.has(gdProjectStrings.EFFECTS)) {
            final JSONArray effectsJSONArray = jsonObject.getJSONArray(gdProjectStrings.EFFECTS);
            size = effectsJSONArray.length();
            for (int index = 0; index < size; index++) {
                this.effectsList.add(new GDEffect(effectsJSONArray.getJSONObject(index)));
            }
        }

        final JSONArray behaviorsJSONArray = jsonObject.has(gdProjectStrings.BEHAVIORS)
                ? jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS) : new JSONArray();
        size = behaviorsJSONArray.length();
        for(int index = 0; index < size; index++) {
            this.behaviorContentList.add(new GDBehavior(behaviorsJSONArray.getJSONObject(index)));
        }        
        
    }
    
}
