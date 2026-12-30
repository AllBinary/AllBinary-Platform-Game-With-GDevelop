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
// import org.allbinary.util.BasicArrayList
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDForEachChildVariableEvent extends GDStandardEvent {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.builtin.GDForEachChildVariableEvent";
    }
    valueIteratorVariableName: string | null = null;
    keyIteratorVariableName: string | null = null;
    iterableVariableName: string | null = null;

    jfields_GDForEachChildVariableEvent(): void {
    
    
    
    }
    

    jinit_GDForEachChildVariableEvent_2(type: string | null, jsonObject: JSONObject | null): GDForEachChildVariableEvent {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDStandardEvent_2(type, jsonObject);
        this.jfields_GDForEachChildVariableEvent();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.VALUE_ITERATOR_VARIABLE_NAME); if (JThrowable.pending !== null) return this; this.valueIteratorVariableName = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.KEY_ITERATOR_VARIABLE_NAME); if (JThrowable.pending !== null) return this; this.keyIteratorVariableName = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.ITERABLE_VARIABLE_NAME); if (JThrowable.pending !== null) return this; this.iterableVariableName = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

