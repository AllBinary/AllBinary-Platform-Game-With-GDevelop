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
// import org.json.JSONObject

@global export class GDRepeatEvent extends GDStandardEvent {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.builtin.GDRepeatEvent";
    }
    repeatNumberExpression: GDExpression | null = null;
    repeatNumberExpressionSelected: bool = false;

    jfields_GDRepeatEvent(): void {
    
    this.repeatNumberExpressionSelected = false;
    }
    

    jinit_GDRepeatEvent_2(type: string | null, jsonObject: JSONObject | null): GDRepeatEvent {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDStandardEvent_2(type, jsonObject);
        this.jfields_GDRepeatEvent();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = new GDExpression().jinit_GDExpression_1(jsonObject!.getString(gdProjectStrings!.REPEAT_EXPRESSION)); if (JThrowable.pending !== null) return this; this.repeatNumberExpression = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

