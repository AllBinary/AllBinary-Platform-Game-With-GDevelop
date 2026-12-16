/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_builtin_GDStandardEvent;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_event_GDEvent;
static import org_allbinary_gdevelop_json_event_GDInstruction;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_event_builtin_GDEventFactory;

class GDStandardEvent : org_allbinary_gdevelop_json_event_GDEvent.GDEvent
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDEvent = org_allbinary_gdevelop_json_event_GDEvent.GDEvent;
    alias GDInstruction = org_allbinary_gdevelop_json_event_GDInstruction.GDInstruction;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDEventFactory = org_allbinary_gdevelop_json_event_builtin_GDEventFactory.GDEventFactory;
    BasicArrayList conditionList;
    BasicArrayList actionList;
    BasicArrayList eventList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDStandardEvent()
{
    this.conditionList = new BasicArrayListD();
    this.actionList = new BasicArrayListD();
    this.eventList = new BasicArrayListD();
}
    

    this(string type, JSONObject jsonObject)
    {
        super(type, jsonObject);
        this.jfields_GDStandardEvent();
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        GDEventFactory eventFactory = GDEventFactory.getInstance();
        JSONArray conditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.CONDITIIONS);
        int size = conditionJSONArray.length();
        JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            nextJSONObject = conditionJSONArray.getJSONObject(index);
            this.conditionList.add(new GDInstruction(nextJSONObject));
        }
        JSONArray actionJSONArray = jsonObject.getJSONArray(gdProjectStrings.ACTIONS);
        size = actionJSONArray.length();
        for (int index = 0; index < size; index++) {
            nextJSONObject = actionJSONArray.getJSONObject(index);
            this.actionList.add(new GDInstruction(nextJSONObject));
        }
        if (jsonObject.has(gdProjectStrings.EVENTS)) {
            JSONArray eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
            size = eventJSONArray.length();
            for (int index = 0; index < size; index++) {
                nextJSONObject = eventJSONArray.getJSONObject(index);
                this.eventList.add(eventFactory.create(nextJSONObject));
            }
        }
    }
}

