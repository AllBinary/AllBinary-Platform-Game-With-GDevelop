/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.json.JSONObject

@global export class GDBehavior extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDBehavior";
    }
    name: string | null = null;
    type: string | null = null;
    jsonObject: JSONObject | null = null;

    jfields_GDBehavior(): void {
    
    
    
    }
    

    jinit_GDBehavior_1(jsonObject: JSONObject | null): GDBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDBehavior();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.TYPE); if (JThrowable.pending !== null) return this; this.type = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
        this.jsonObject = jsonObject;
        return this;
    }
}

