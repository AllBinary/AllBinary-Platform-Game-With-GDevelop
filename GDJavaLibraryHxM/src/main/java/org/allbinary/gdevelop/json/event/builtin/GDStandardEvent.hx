/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.event.builtin;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.gdevelop.json.event.GDEvent;
import org.allbinary.gdevelop.json.event.GDInstruction;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDStandardEvent extends GDEvent {
    public final conditionList : BasicArrayList;
    public final actionList : BasicArrayList;
    public final eventList : BasicArrayList;
    public function new(type : String, jsonObject : JSONObject) {
        super(type, jsonObject);
        this.conditionList = new BasicArrayListD();
        this.actionList = new BasicArrayListD();
        this.eventList = new BasicArrayListD();
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final eventFactory : GDEventFactory = GDEventFactory.getInstance();
        final conditionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.CONDITIIONS);
        var size : Int = conditionJSONArray.length();
        var nextJSONObject : JSONObject = null;
        for (index in 0...size) {
            nextJSONObject = conditionJSONArray.getJSONObject(index);
            this.conditionList.add(new GDInstruction(nextJSONObject));
        }
        final actionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.ACTIONS);
        size = actionJSONArray.length();
        for (index in 0...size) {
            nextJSONObject = actionJSONArray.getJSONObject(index);
            this.actionList.add(new GDInstruction(nextJSONObject));
        }
        if (jsonObject.has(gdProjectStrings.EVENTS)) {
            final eventJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
            size = eventJSONArray.length();
            for (index in 0...size) {
                nextJSONObject = eventJSONArray.getJSONObject(index);
                this.eventList.add(eventFactory.create(nextJSONObject));
            }
        }
    }

}

