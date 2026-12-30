/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.util.ABHashMap
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDInitialInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDInitialInstance";
    }
    numberPropertiesMap: ABHashMap | null = null;
    stringPropertiesMap: ABHashMap | null = null;
    name: string | null = null;
    x: f64 = 0.0;
    y: f64 = 0.0;
    angle: f64 = 0.0;
    zOrder: i32 = 0;
    layer: string | null = null;
    personalizedSize: bool = false;
    width: f64 = 0.0;
    height: f64 = 0.0;
    initialVariableList: BasicArrayList | null = null;
    persistentUuid: string | null = null;

    jfields_GDInitialInstance(): void {
    this.numberPropertiesMap = new ABHashMap().jinit_ABHashMap_0();
    this.stringPropertiesMap = new ABHashMap().jinit_ABHashMap_0();
    
    
    
    
    
    
    
    
    
    this.initialVariableList = new BasicArrayListD().jinit_BasicArrayListD_0();
    
    }
    

    jinit_GDInitialInstance_1(jsonObject: JSONObject | null): GDInitialInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDInitialInstance();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getDouble(gdProjectStrings!.X); if (JThrowable.pending !== null) return this; this.x = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getDouble(gdProjectStrings!.Y); if (JThrowable.pending !== null) return this; this.y = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getDouble(gdProjectStrings!.ANGLE); if (JThrowable.pending !== null) return this; this.angle = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getInt(gdProjectStrings!.Z_ORDER); if (JThrowable.pending !== null) return this; this.zOrder = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getBoolean(gdProjectStrings!.CUSTOM_SIZE); if (JThrowable.pending !== null) return this; this.personalizedSize = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.LAYER); if (JThrowable.pending !== null) return this; this.layer = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = (this.personalizedSize || jsonObject!.has(gdProjectStrings!.WIDTH) ? jsonObject!.getDouble(gdProjectStrings!.WIDTH) : 0); if (JThrowable.pending !== null) return this; this.width = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = (this.personalizedSize || jsonObject!.has(gdProjectStrings!.HEIGHT) ? jsonObject!.getDouble(gdProjectStrings!.HEIGHT) : 0); if (JThrowable.pending !== null) return this; this.height = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = (jsonObject!.has(gdProjectStrings!.PERSISTED_UUID) ? jsonObject!.getString(gdProjectStrings!.PERSISTED_UUID) : ""); if (JThrowable.pending !== null) return this; this.persistentUuid = jt; }; if (JThrowable.pending !== null) return this;
        let numberPropertiesJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.NUMBER_PROPERTIES); if (JThrowable.pending !== null) return this;
        let size: i32 = numberPropertiesJSONArray!.length(); if (JThrowable.pending !== null) return this;
        let nextJSONObject: JSONObject | null = null;
        let name: string | null = null;
        let valueAsDouble: JDouble | null = null;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = numberPropertiesJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = nextJSONObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; name = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = nextJSONObject!.getDouble(gdProjectStrings!.VALUE); if (JThrowable.pending !== null) return this; valueAsDouble = jt; }; if (JThrowable.pending !== null) return this;
            this.numberPropertiesMap!.put(name, valueAsDouble); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let stringPropertiesJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.STRING_PROPERTIES); if (JThrowable.pending !== null) return this;
        { const jt = stringPropertiesJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
        let value: string | null = null;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = stringPropertiesJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = nextJSONObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; name = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = nextJSONObject!.getString(gdProjectStrings!.VALUE); if (JThrowable.pending !== null) return this; value = jt; }; if (JThrowable.pending !== null) return this;
            this.stringPropertiesMap!.put(name, value); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let variableJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.INITIAL_VARIABLE); if (JThrowable.pending !== null) return this;
        { const jt = variableJSONArray!.length(); if (JThrowable.pending !== null) return this; size = jt; }; if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            this.initialVariableList!.add(new GDVariable().jinit_GDVariable_1(variableJSONArray!.getJSONObject(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

