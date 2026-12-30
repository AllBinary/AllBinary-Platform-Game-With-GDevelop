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
// import org.allbinary.gdevelop.json.event.GDInstruction
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDStandardEvent extends GDEvent {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.builtin.GDStandardEvent";
    }
    conditionList: BasicArrayList | null = null;
    actionList: BasicArrayList | null = null;
    eventList: BasicArrayList | null = null;

    jfields_GDStandardEvent(): void {
    this.conditionList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.actionList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.eventList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDStandardEvent_2(type: string | null, jsonObject: JSONObject | null): GDStandardEvent {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDEvent_2(type, jsonObject);
        this.jfields_GDStandardEvent();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        let eventFactory: GDEventFactory | null = GDEventFactory.getInstance(); if (JThrowable.pending !== null) return this;
        let conditionJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.CONDITIIONS); if (JThrowable.pending !== null) return this;
        let size: i32 = conditionJSONArray!.length(); if (JThrowable.pending !== null) return this;
        let nextJSONObject: JSONObject | null = null;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = conditionJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            this.conditionList!.add(new GDInstruction().jinit_GDInstruction_1(nextJSONObject)); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let actionJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.ACTIONS); if (JThrowable.pending !== null) return this;
        { const jt = actionJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = actionJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            this.actionList!.add(new GDInstruction().jinit_GDInstruction_1(nextJSONObject)); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        if (jsonObject!.has(gdProjectStrings!.EVENTS)) { if (JThrowable.pending !== null) return this;
            let eventJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.EVENTS); if (JThrowable.pending !== null) return this;
            { const jt = eventJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
            for (let index: i32 = 0; index < size; index++) {
                { const jt = eventJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
                this.eventList!.add(eventFactory!.create(nextJSONObject)); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

