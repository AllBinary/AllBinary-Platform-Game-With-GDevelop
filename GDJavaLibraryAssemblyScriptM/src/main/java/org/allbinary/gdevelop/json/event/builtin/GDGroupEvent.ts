/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.allbinary.gdevelop.json.event.GDEvent
// import org.allbinary.gdevelop.json.event.GDExpression
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDGroupEvent extends GDEvent {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.builtin.GDGroupEvent";
    }
    name: string | null = null;
    source: string | null = null;
    creationTime: i32 = 0;
    colorR: i32 = 0;
    colorG: i32 = 0;
    colorB: i32 = 0;
    parametersExpressionList: BasicArrayList | null = null;
    eventList: BasicArrayList | null = null;

    jfields_GDGroupEvent(): void {
    
    
    
    
    
    
    this.parametersExpressionList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.eventList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDGroupEvent_2(type: string | null, jsonObject: JSONObject | null): GDGroupEvent {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDEvent_2(type, jsonObject);
        this.jfields_GDGroupEvent();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        let eventFactory: GDEventFactory | null = GDEventFactory.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.SOURCE); if (JThrowable.pending !== null) return this; this.source = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getInt(gdProjectStrings!.CREATION_TIME); if (JThrowable.pending !== null) return this; this.creationTime = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getInt(gdProjectStrings!.COLOR_R); if (JThrowable.pending !== null) return this; this.colorR = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getInt(gdProjectStrings!.COLOR_G); if (JThrowable.pending !== null) return this; this.colorG = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getInt(gdProjectStrings!.COLOR_B); if (JThrowable.pending !== null) return this; this.colorB = jt; }; if (JThrowable.pending !== null) return this;
        let expressionJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.PARAMETERS); if (JThrowable.pending !== null) return this;
        let size: i32 = expressionJSONArray!.length(); if (JThrowable.pending !== null) return this;
        let nextJSONObject: JSONObject | null = null;
        for (let index: i32 = 0; index < size; index++) {
            this.parametersExpressionList!.add(new GDExpression().jinit_GDExpression_1(expressionJSONArray!.getString(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let eventJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.EVENTS); if (JThrowable.pending !== null) return this;
        { const jt = eventJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = eventJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            this.eventList!.add(eventFactory!.create(nextJSONObject)); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

