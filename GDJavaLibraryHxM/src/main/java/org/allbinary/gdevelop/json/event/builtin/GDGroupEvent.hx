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
import org.allbinary.gdevelop.json.event.GDExpression;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

class GDGroupEvent extends GDEvent {
    public final name : String;
    public final source : String;
    public final creationTime : Int;
    public final colorR : Int;
    public final colorG : Int;
    public final colorB : Int;
    public final parametersExpressionList : BasicArrayList;
    public final eventList : BasicArrayList;
    public function new(type : String, jsonObject : JSONObject) {
        super(type, jsonObject);
        this.parametersExpressionList = new BasicArrayListD();
        this.eventList = new BasicArrayListD();
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final eventFactory : GDEventFactory = GDEventFactory.getInstance();
        this.name = jsonObject.getString(gdProjectStrings.NAME);
        this.source = jsonObject.getString(gdProjectStrings.SOURCE);
        this.creationTime = jsonObject.getInt(gdProjectStrings.CREATION_TIME);
        this.colorR = jsonObject.getInt(gdProjectStrings.COLOR_R);
        this.colorG = jsonObject.getInt(gdProjectStrings.COLOR_G);
        this.colorB = jsonObject.getInt(gdProjectStrings.COLOR_B);
        final expressionJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS);
        var size : Int = expressionJSONArray.length();
        var nextJSONObject : JSONObject = null;
        for (index in 0...size) {
            this.parametersExpressionList.add(new GDExpression(expressionJSONArray.getString(index)));
        }
        final eventJSONArray : JSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS);
        size = eventJSONArray.length();
        for (index in 0...size) {
            nextJSONObject = eventJSONArray.getJSONObject(index);
            this.eventList.add(eventFactory.create(nextJSONObject));
        }
    }

}

