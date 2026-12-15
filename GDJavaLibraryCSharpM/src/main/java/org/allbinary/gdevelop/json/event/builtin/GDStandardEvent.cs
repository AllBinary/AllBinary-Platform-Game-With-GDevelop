/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDProjectStrings = org.allbinary.gdevelop.json.GDProjectStrings;
using GDEvent = org.allbinary.gdevelop.json.@event.GDEvent;
using GDInstruction = org.allbinary.gdevelop.json.@event.GDInstruction;
//using CommonStrings = org.allbinary.@string.CommonStrings;
//using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.@event.builtin;

public class GDStandardEvent : GDEvent
{
    public readonly BasicArrayList conditionList = new BasicArrayListD();
    public readonly BasicArrayList actionList = new BasicArrayListD();
    public readonly BasicArrayList eventList = new BasicArrayListD();
    public GDStandardEvent(string type, JSONObject jsonObject) : base(type, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        GDEventFactory eventFactory = GDEventFactory.getInstance();
        JSONArray conditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.CONDITIIONS);
        int size = conditionJSONArray.length();
        JSONObject nextJSONObject = null;
        for (int index_swtLocal0 = 0; index_swtLocal0 < size; index_swtLocal0++) {
            nextJSONObject = conditionJSONArray.getJSONObject(index_swtLocal0);
            this.conditionList.add(new GDInstruction(nextJSONObject));
        }
        JSONArray actionJSONArray = jsonObject.getJSONArray(gdProjectStrings.ACTIONS);
        size = actionJSONArray.length();
        for (int index_swtLocal1 = 0; index_swtLocal1 < size; index_swtLocal1++) {
            nextJSONObject = actionJSONArray.getJSONObject(index_swtLocal1);
            this.actionList.add(new GDInstruction(nextJSONObject));
        }
        if (jsonObject.has(gdProjectStrings.EVENTS)) {
            JSONArray eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
            size = eventJSONArray.length();
            for (int index_swtLocal2 = 0; index_swtLocal2 < size; index_swtLocal2++) {
                nextJSONObject = eventJSONArray.getJSONObject(index_swtLocal2);
                this.eventList.add(eventFactory.create(nextJSONObject));
            }
        }
    }

}

