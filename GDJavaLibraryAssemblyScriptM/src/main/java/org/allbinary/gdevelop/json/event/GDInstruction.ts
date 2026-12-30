/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDInstruction extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.event.GDInstruction";
    }
    typeValue: string | null = null;
    parametersExpressionList: BasicArrayList | null = null;

    jfields_GDInstruction(): void {
    
    this.parametersExpressionList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDInstruction_1(jsonObject: JSONObject | null): GDInstruction {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDInstruction();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        let typeJSONObject: JSONObject | null = jsonObject!.getJSONObject(gdProjectStrings!.TYPE); if (JThrowable.pending !== null) return this;
        { const jt = typeJSONObject!.getString(gdProjectStrings!.VALUE); if (JThrowable.pending !== null) return this; this.typeValue = jt; }; if (JThrowable.pending !== null) return this;
        let expressionJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.PARAMETERS); if (JThrowable.pending !== null) return this;
        let size: i32 = expressionJSONArray!.length(); if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            this.parametersExpressionList!.add(new GDExpression().jinit_GDExpression_1(expressionJSONArray!.getString(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

