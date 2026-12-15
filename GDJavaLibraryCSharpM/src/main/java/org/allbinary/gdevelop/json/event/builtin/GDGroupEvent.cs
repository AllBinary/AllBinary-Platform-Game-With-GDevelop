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
using GDExpression = org.allbinary.gdevelop.json.@event.GDExpression;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using JSONArray = org.json.JSONArray;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.@event.builtin;

public class GDGroupEvent : GDEvent
{
    public readonly string name;
    public readonly string source;
    public readonly int creationTime;
    public readonly int colorR;
    public readonly int colorG;
    public readonly int colorB;
    public readonly BasicArrayList parametersExpressionList = new BasicArrayListD();
    public readonly BasicArrayList eventList = new BasicArrayListD();
    public GDGroupEvent(string type, JSONObject jsonObject) : base(type, jsonObject)
    {
        // Constructor invocation emitted in the initializer.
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
        JSONObject nextJSONObject = null;
        for (int index_swtLocal0 = 0; index_swtLocal0 < size; index_swtLocal0++) {
            this.parametersExpressionList.add(new GDExpression(expressionJSONArray.getString(index_swtLocal0)));
        }
        JSONArray eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
        size = eventJSONArray.length();
        for (int index_swtLocal1 = 0; index_swtLocal1 < size; index_swtLocal1++) {
            nextJSONObject = eventJSONArray.getJSONObject(index_swtLocal1);
            this.eventList.add(eventFactory.create(nextJSONObject));
        }
    }

}

