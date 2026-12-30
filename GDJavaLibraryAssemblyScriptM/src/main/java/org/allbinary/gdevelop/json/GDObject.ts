/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDObject extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDObject";
    }
    jsonObject: JSONObject | null = null;
    type: string | null = null;
    name: string | null = null;
    tags: string | null = null;
    variableList: BasicArrayList | null = null;
    effectsList: BasicArrayList | null = null;
    behaviorContentList: BasicArrayList | null = null;

    jfields_GDObject(): void {
    
    
    
    this.tags = null;
    this.variableList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.effectsList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.behaviorContentList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDObject_2(type: string | null, jsonObject: JSONObject | null): GDObject {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDObject();
        this.jsonObject = jsonObject;
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        this.type = type;
        { const jt = jsonObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
        if (jsonObject!.has(gdProjectStrings!.TAGS)) { if (JThrowable.pending !== null) return this;
            { const jt = jsonObject!.getString(gdProjectStrings!.TAGS); if (JThrowable.pending !== null) return this; this.tags = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            { const jt = jnp(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) return this; this.tags = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let variableJSONArray: JSONArray | null = (jsonObject!.has(gdProjectStrings!.VARIABLES) ? jsonObject!.getJSONArray(gdProjectStrings!.VARIABLES) : new JSONArray().jinit_JSONArray_0()); if (JThrowable.pending !== null) return this;
        let size: i32 = variableJSONArray!.length(); if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            this.variableList!.add(new GDVariable().jinit_GDVariable_1(variableJSONArray!.getJSONObject(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        if (jsonObject!.has(gdProjectStrings!.EFFECTS)) { if (JThrowable.pending !== null) return this;
            let effectsJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.EFFECTS); if (JThrowable.pending !== null) return this;
            { const jt = effectsJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
            for (let index: i32 = 0; index < size; index++) {
                this.effectsList!.add(new GDEffect().jinit_GDEffect_1(effectsJSONArray!.getJSONObject(index))); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let behaviorsJSONArray: JSONArray | null = (jsonObject!.has(gdProjectStrings!.BEHAVIORS) ? jsonObject!.getJSONArray(gdProjectStrings!.BEHAVIORS) : new JSONArray().jinit_JSONArray_0()); if (JThrowable.pending !== null) return this;
        { const jt = behaviorsJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            this.behaviorContentList!.add(new GDBehavior().jinit_GDBehavior_1(behaviorsJSONArray!.getJSONObject(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

