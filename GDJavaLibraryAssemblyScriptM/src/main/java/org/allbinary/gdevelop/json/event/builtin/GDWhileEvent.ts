/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.allbinary.gdevelop.json.event.GDExpression
// import org.allbinary.gdevelop.json.event.GDInstruction
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONObject
// import org.json.JSONArray

@global export class GDWhileEvent extends GDStandardEvent {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.builtin.GDWhileEvent";
    }
    whileConditionInstructionList: BasicArrayList | null = null;
    infiniteLoopWarning: bool = false;
    justCreatedByTheUser: bool = false;

    jfields_GDWhileEvent(): void {
    this.whileConditionInstructionList = new BasicArrayListD().jinit_BasicArrayListD_0();
    
    
    }
    

    jinit_GDWhileEvent_2(type: string | null, jsonObject: JSONObject | null): GDWhileEvent {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDStandardEvent_2(type, jsonObject);
        this.jfields_GDWhileEvent();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        this.justCreatedByTheUser = false;
        { const jt = jsonObject!.getBoolean(gdProjectStrings!.INFINITE_LOOP_WARNING); if (JThrowable.pending !== null) return this; this.infiniteLoopWarning = jt; }; if (JThrowable.pending !== null) return this;
        let whileConditionJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.WHILE_CONDITIONS); if (JThrowable.pending !== null) return this;
        let size: i32 = whileConditionJSONArray!.length(); if (JThrowable.pending !== null) return this;
        let nextJSONObject: JSONObject | null = null;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = whileConditionJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            this.whileConditionInstructionList!.add(new GDInstruction().jinit_GDInstruction_1(nextJSONObject)); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

