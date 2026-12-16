/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin

class GDGroupEvent : GDEvent
{
    string name;
    string source;
    int creationTime;
    int colorR;
    int colorG;
    int colorB;
    BasicArrayList@ parametersExpressionList;
    BasicArrayList@ eventList;

    // Java field initializers run after the super constructor
    void jfields_GDGroupEvent()
    {
    
    
    
    
    
    
    @this.parametersExpressionList = BasicArrayListD().jinit_BasicArrayListD();
    @this.eventList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDGroupEvent@ jinit_GDGroupEvent(string type, JSONObject@ jsonObject)
    {
        this.jinit_GDEvent(type, jsonObject);
        this.jfields_GDGroupEvent();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        GDEventFactory@ eventFactory = GDEventFactory::getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.source = jsonObject.getString(gdProjectStrings.SOURCE);
        this.creationTime = jsonObject.getInt(gdProjectStrings.CREATION_TIME);
        this.colorR = jsonObject.getInt(gdProjectStrings.COLOR_R);
        this.colorG = jsonObject.getInt(gdProjectStrings.COLOR_G);
        this.colorB = jsonObject.getInt(gdProjectStrings.COLOR_B);
        JSONArray@ expressionJSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS);
        int size = expressionJSONArray.length();
        JSONObject@ nextJSONObject;
        for (int index = 0; index < size; index++) {
            this.parametersExpressionList.add(GDExpression().jinit_GDExpression(expressionJSONArray.getString(index)));
        }
        JSONArray@ eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
        size = eventJSONArray.length();
        for (int index = 0; index < size; index++) {
            @nextJSONObject = eventJSONArray.getJSONObject(index);
            this.eventList.add(eventFactory.create(nextJSONObject));
        }
        return this;
    }
}

