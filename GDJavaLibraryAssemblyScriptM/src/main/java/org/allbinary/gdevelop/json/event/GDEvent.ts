/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.allbinary.logic.string.StringUtil
// import org.json.JSONObject

@global export class GDEvent extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.GDEvent";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDEvent.jclinitDone) return;
        const jsaved = JThrowable.take(); GDEvent.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDEvent.jclinitDone = true;
        GDEvent.jclinit_NULL_GDEVENT(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NULL_GDEVENT: GDEvent | null = null;
    static get NULL_GDEVENT(): GDEvent | null {
        GDEvent.jclinit();
        return GDEvent.jv_NULL_GDEVENT;
    }
    static set NULL_GDEVENT(value: GDEvent | null) {
        GDEvent.jclinit();
        GDEvent.jv_NULL_GDEVENT = value;
    }
    static jclinit_NULL_GDEVENT(): void {
        GDEvent.jv_NULL_GDEVENT = new GDEvent().jinit_GDEvent_2(jnp(StringUtil.getInstance()).NULL_STRING, JSONObject.NULL_JSONOBJECT);
    }
    type: string | null = null;

    jfields_GDEvent(): void {
    
    }
    

    jinit_GDEvent_2(type: string | null, jsonObject: JSONObject | null): GDEvent {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDEvent();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        this.type = type;
        return this;
    }
}

