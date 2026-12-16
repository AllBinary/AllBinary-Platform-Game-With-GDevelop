/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_builtin_GDGroupEvent;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_event_GDEvent;
static import org_allbinary_gdevelop_json_event_GDExpression;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_event_builtin_GDEventFactory;

class GDGroupEvent : org_allbinary_gdevelop_json_event_GDEvent.GDEvent
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDEvent = org_allbinary_gdevelop_json_event_GDEvent.GDEvent;
    alias GDExpression = org_allbinary_gdevelop_json_event_GDExpression.GDExpression;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDEventFactory = org_allbinary_gdevelop_json_event_builtin_GDEventFactory.GDEventFactory;
    string name;
    string source;
    int creationTime;
    int colorR;
    int colorG;
    int colorB;
    BasicArrayList parametersExpressionList;
    BasicArrayList eventList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGroupEvent()
{
    this.parametersExpressionList = new BasicArrayListD();
    this.eventList = new BasicArrayListD();
}
    

    this(string type, JSONObject jsonObject)
    {
        super(type, jsonObject);
        this.jfields_GDGroupEvent();
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        GDEventFactory eventFactory = GDEventFactory.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.source = jsonObject.getString(gdProjectStrings.SOURCE);
        this.creationTime = jsonObject.getInt(gdProjectStrings.CREATION_TIME);
        this.colorR = jsonObject.getInt(gdProjectStrings.COLOR_R);
        this.colorG = jsonObject.getInt(gdProjectStrings.COLOR_G);
        this.colorB = jsonObject.getInt(gdProjectStrings.COLOR_B);
        JSONArray expressionJSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS);
        int size = expressionJSONArray.length();
        JSONObject nextJSONObject;
        for (int index = 0; index < size; index++) {
            this.parametersExpressionList.add(new GDExpression(expressionJSONArray.getString(index)));
        }
        JSONArray eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
        size = eventJSONArray.length();
        for (int index = 0; index < size; index++) {
            nextJSONObject = eventJSONArray.getJSONObject(index);
            this.eventList.add(eventFactory.create(nextJSONObject));
        }
    }
}

