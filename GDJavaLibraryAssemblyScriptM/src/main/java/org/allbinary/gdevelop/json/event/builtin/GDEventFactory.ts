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
// import org.json.JSONObject

@global export class GDEventFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.builtin.GDEventFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDEventFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDEventFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDEventFactory.jclinitDone = true;
        GDEventFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDEventFactory | null = null;
    static get instance(): GDEventFactory | null {
        GDEventFactory.jclinit();
        return GDEventFactory.jv_instance;
    }
    static set instance(value: GDEventFactory | null) {
        GDEventFactory.jclinit();
        GDEventFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDEventFactory.jv_instance = new GDEventFactory().jinit_GDEventFactory_0();
    }

    jinit_GDEventFactory_0(): GDEventFactory {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): GDEventFactory | null {
        return GDEventFactory.instance;
    }
    

    create(jsonObject: JSONObject | null): GDEvent | null {
        if (JThrowable.pending !== null) return null;
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return null;
        let eventTypeFactory: GDEventTypeFactory | null = GDEventTypeFactory.getInstance(); if (JThrowable.pending !== null) return null;
        let type: string | null = jsonObject!.getString(gdProjectStrings!.TYPE); if (JThrowable.pending !== null) return null;
        if (JString.equals1("BuiltinCommonInstructions::JsCode", type)) { if (JThrowable.pending !== null) return null;
            return new GDEvent().jinit_GDEvent_2(type, jsonObject);
        } if (JThrowable.pending !== null) return null;
        { const jt = eventTypeFactory!.get(type); if (JThrowable.pending !== null) return null; type = jt; }; if (JThrowable.pending !== null) return null;
        if (type == eventTypeFactory!.COMMENT) {
            return new GDCommentEvent().jinit_GDCommentEvent_2(type, jsonObject);
        } else if (type == eventTypeFactory!.FOR_EACH) {
            return new GDForEachEvent().jinit_GDForEachEvent_2(type, jsonObject);
        } else if (type == eventTypeFactory!.FOR_EACH_CHILD) {
            return new GDForEachChildVariableEvent().jinit_GDForEachChildVariableEvent_2(type, jsonObject);
        } else if (type == eventTypeFactory!.GROUP) {
            return new GDGroupEvent().jinit_GDGroupEvent_2(type, jsonObject);
        } else if (type == eventTypeFactory!.LINK) {
            return new GDLinkEvent().jinit_GDLinkEvent_2(type, jsonObject);
        } else if (type == eventTypeFactory!.REPEAT) {
            return new GDRepeatEvent().jinit_GDRepeatEvent_2(type, jsonObject);
        } else if (type == eventTypeFactory!.STANDARD) {
            return new GDStandardEvent().jinit_GDStandardEvent_2(type, jsonObject);
        } else if (type == eventTypeFactory!.WHILE) {
            return new GDWhileEvent().jinit_GDWhileEvent_2(type, jsonObject);
        } if (JThrowable.pending !== null) return null;
        return GDEvent.NULL_GDEVENT;
    }
}

