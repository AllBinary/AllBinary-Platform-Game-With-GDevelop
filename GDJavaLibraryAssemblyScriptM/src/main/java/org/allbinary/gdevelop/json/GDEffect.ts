/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.util.ABHashMap
// import org.json.JSONObject

@global export class GDEffect extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDEffect";
    }
    name: string | null = null;
    effectType: string | null = null;
    doubleParameterMap: ABHashMap | null = null;
    stringParameterMap: ABHashMap | null = null;
    booleanParameterMap: ABHashMap | null = null;

    jfields_GDEffect(): void {
    
    
    this.doubleParameterMap = new ABHashMap().jinit_ABHashMap_0();
    this.stringParameterMap = new ABHashMap().jinit_ABHashMap_0();
    this.booleanParameterMap = new ABHashMap().jinit_ABHashMap_0();
    }
    

    jinit_GDEffect_1(jsonObject: JSONObject | null): GDEffect {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDEffect();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.EFFECT_TYPE); if (JThrowable.pending !== null) return this; this.effectType = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

