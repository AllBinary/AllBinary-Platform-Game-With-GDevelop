/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
// import org.allbinary.gdevelop.json.event.GDExpression
// import org.allbinary.logic.string.StringUtil
// import org.json.JSONObject

@global export class GDForEachEvent extends GDStandardEvent {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.builtin.GDForEachEvent";
    }
    objectsToPickExpression: GDExpression | null = null;
    objectsToPickSelected: bool = false;

    jfields_GDForEachEvent(): void {
    
    
    }
    

    jinit_GDForEachEvent_2(type: string | null, jsonObject: JSONObject | null): GDForEachEvent {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDStandardEvent_2(type, jsonObject);
        this.jfields_GDForEachEvent();
        { const jt = new GDExpression().jinit_GDExpression_1(jnp(StringUtil.getInstance()).EMPTY_STRING); if (JThrowable.pending !== null) return this; this.objectsToPickExpression = jt; }; if (JThrowable.pending !== null) return this;
        this.objectsToPickSelected = false;
        return this;
    }
}

