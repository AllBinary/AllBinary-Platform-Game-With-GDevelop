/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDStandardEvent : GDEvent
{
    BasicArrayList@ conditionList;
    BasicArrayList@ actionList;
    BasicArrayList@ eventList;

    // Java field initializers run after the super constructor
    void jfields_GDStandardEvent()
    {
    @this.conditionList = BasicArrayListD().jinit_BasicArrayListD();
    @this.actionList = BasicArrayListD().jinit_BasicArrayListD();
    @this.eventList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDStandardEvent@ jinit_GDStandardEvent(string type, JSONObject@ jsonObject)
    {
        this.jinit_GDEvent(type, jsonObject);
        this.jfields_GDStandardEvent();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        GDEventFactory@ eventFactory = GDEventFactory::getInstance();
        JSONArray@ conditionJSONArray = jsonObject.getJSONArray(gdProjectStrings.CONDITIIONS);
        int size = conditionJSONArray.length();
        JSONObject@ nextJSONObject;
        for (int index = 0; index < size; index++) {
            @nextJSONObject = conditionJSONArray.getJSONObject(index);
            this.conditionList.add(GDInstruction().jinit_GDInstruction(nextJSONObject));
        }
        JSONArray@ actionJSONArray = jsonObject.getJSONArray(gdProjectStrings.ACTIONS);
        size = actionJSONArray.length();
        for (int index = 0; index < size; index++) {
            @nextJSONObject = actionJSONArray.getJSONObject(index);
            this.actionList.add(GDInstruction().jinit_GDInstruction(nextJSONObject));
        }
        if (jsonObject.has(gdProjectStrings.EVENTS)) {
            JSONArray@ eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
            size = eventJSONArray.length();
            for (int index = 0; index < size; index++) {
                @nextJSONObject = eventJSONArray.getJSONObject(index);
                this.eventList.add(eventFactory.create(nextJSONObject));
            }
        }
        return this;
    }
}

