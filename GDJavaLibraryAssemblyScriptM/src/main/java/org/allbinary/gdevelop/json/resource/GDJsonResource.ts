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

@global export class GDJsonResource extends GDResource {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.resource.GDJsonResource";
    }
    disablePreload: bool = false;

    jfields_GDJsonResource(): void {
    
    }
    

    jinit_GDJsonResource_2(kind: string | null, jsonObject: JSONObject | null): GDJsonResource {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDResource_2(kind, jsonObject);
        this.jfields_GDJsonResource();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getBoolean(gdProjectStrings!.DISABLE_PRELOAD); if (JThrowable.pending !== null) return this; this.disablePreload = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

