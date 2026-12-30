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
// import org.allbinary.logic.string.StringUtil
// import org.json.JSONObject

@global export class GDCommentEvent extends GDEvent {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.builtin.GDCommentEvent";
    }
    r: i32 = 0;
    g: i32 = 0;
    b: i32 = 0;
    textR: i32 = 0;
    textG: i32 = 0;
    textB: i32 = 0;
    comment1: string | null = null;
    comment2: string | null = null;

    jfields_GDCommentEvent(): void {
    
    
    
    
    
    
    
    this.comment2 = null;
    }
    

    jinit_GDCommentEvent_2(type: string | null, jsonObject: JSONObject | null): GDCommentEvent {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDEvent_2(type, jsonObject);
        this.jfields_GDCommentEvent();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        let colorJSONObject: JSONObject | null = jsonObject!.getJSONObject(gdProjectStrings!.COLOR); if (JThrowable.pending !== null) return this;
        { const jt = colorJSONObject!.getInt(gdProjectStrings!.R); if (JThrowable.pending !== null) return this; this.r = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = colorJSONObject!.getInt(gdProjectStrings!.G); if (JThrowable.pending !== null) return this; this.g = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = colorJSONObject!.getInt(gdProjectStrings!.B); if (JThrowable.pending !== null) return this; this.b = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = colorJSONObject!.getInt(gdProjectStrings!.TEXT_R); if (JThrowable.pending !== null) return this; this.textR = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = colorJSONObject!.getInt(gdProjectStrings!.TEXT_G); if (JThrowable.pending !== null) return this; this.textG = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = colorJSONObject!.getInt(gdProjectStrings!.TEXT_B); if (JThrowable.pending !== null) return this; this.textB = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.COMMENT); if (JThrowable.pending !== null) return this; this.comment1 = jt; }; if (JThrowable.pending !== null) return this;
        if (jsonObject!.has(gdProjectStrings!.COMMENT2)) { if (JThrowable.pending !== null) return this;
            { const jt = jsonObject!.getString(gdProjectStrings!.COMMENT2); if (JThrowable.pending !== null) return this; this.comment2 = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            { const jt = jnp(StringUtil.getInstance()).NULL_STRING; if (JThrowable.pending !== null) return this; this.comment2 = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

