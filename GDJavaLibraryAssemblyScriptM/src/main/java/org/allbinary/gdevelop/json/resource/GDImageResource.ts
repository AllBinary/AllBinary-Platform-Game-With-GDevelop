/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.json.JSONObject

@global export class GDImageResource extends GDResource {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.resource.GDImageResource";
    }
    smooth: bool = false;

    jfields_GDImageResource(): void {
    
    }
    

    jinit_GDImageResource_2(kind: string | null, jsonObject: JSONObject | null): GDImageResource {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDResource_2(kind, jsonObject);
        this.jfields_GDImageResource();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.optBoolean(gdProjectStrings!.SMOOTHED, false); if (JThrowable.pending !== null) return this; this.smooth = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

