/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.util.ABHashMap
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDVariable extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDVariable";
    }
    type: string | null = null;
    string: string | null = null;
    value: f64 = 0.0;
    boolValue: bool = false;
    childVariableMap: ABHashMap | null = null;
    childVariableList: BasicArrayList | null = null;

    jfields_GDVariable(): void {
    
    
    
    
    this.childVariableMap = new ABHashMap().jinit_ABHashMap_0();
    this.childVariableList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDVariable_1(jsonObject: JSONObject | null): GDVariable {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDVariable();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        let typeFactory: GDTypeFactory | null = GDTypeFactory.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = typeFactory!.get(jsonObject!.getString(gdProjectStrings!.TYPE)); if (JThrowable.pending !== null) return this; this.type = jt; }; if (JThrowable.pending !== null) return this;
        let string: string | null = null;
        let value: f64 = 0.0;
        let boolValue: bool = false;
        if (typeFactory!.isPrimitive(this.type)) { if (JThrowable.pending !== null) return this;
            if (this.type == typeFactory!.STRING) {
                { const jt = jsonObject!.getString(gdProjectStrings!.VALUE); if (JThrowable.pending !== null) return this; string = jt; }; if (JThrowable.pending !== null) return this;
                value = 0.0;
                boolValue = false;
            } else if (this.type == typeFactory!.NUMBER) {
                { const jt = jnp(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) return this; string = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = jsonObject!.getDouble(gdProjectStrings!.VALUE); if (JThrowable.pending !== null) return this; value = jt; }; if (JThrowable.pending !== null) return this;
                boolValue = false;
            } else if (this.type == typeFactory!.BOOLEAN) {
                { const jt = jnp(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) return this; string = jt; }; if (JThrowable.pending !== null) return this;
                value = 0.0;
                { const jt = jsonObject!.getBoolean(gdProjectStrings!.VALUE); if (JThrowable.pending !== null) return this; boolValue = jt; }; if (JThrowable.pending !== null) return this;
            } else {
                { const jt = jnp(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) return this; string = jt; }; if (JThrowable.pending !== null) return this;
                value = 0.0;
                boolValue = false;
            } if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            { const jt = jnp(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) return this; string = jt; }; if (JThrowable.pending !== null) return this;
            value = 0.0;
            boolValue = false;
            if (jsonObject!.has(gdProjectStrings!.CHILDREN)) { if (JThrowable.pending !== null) return this;
                let variableJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.CHILDREN); if (JThrowable.pending !== null) return this;
                let size: i32 = variableJSONArray!.length(); if (JThrowable.pending !== null) return this;
                let childJSONObject: JSONObject | null = null;
                for (let index: i32 = 0; index < size; index++) {
                    { const jt = variableJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; childJSONObject = jt; }; if (JThrowable.pending !== null) return this;
                    if (this.type == typeFactory!.STRUCTURE) {
                        this.childVariableMap!.put(childJSONObject!.getString(gdProjectStrings!.NAME), new GDVariable().jinit_GDVariable_1(childJSONObject)); if (JThrowable.pending !== null) return this;
                    } else if (this.type == typeFactory!.ARRAY) {
                        this.childVariableList!.add(new GDVariable().jinit_GDVariable_1(childJSONObject)); if (JThrowable.pending !== null) return this;
                    } if (JThrowable.pending !== null) return this;
                } if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.string = string;
        this.value = value;
        this.boolValue = boolValue;
        return this;
    }
}

