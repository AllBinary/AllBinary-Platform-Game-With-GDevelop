/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.allbinary.logic.string.StringUtil
// import org.json.JSONObject

@global export class GDResource extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.resource.GDResource";
    }
    kind: string | null = null;
    name: string | null = null;
    metadata: string | null = null;
    originName: string | null = null;
    originIdentifier: string | null = null;
    userAdded: bool = false;
    fileAsString: string | null = null;

    jfields_GDResource(): void {
    
    
    
    this.originName = null;
    this.originIdentifier = null;
    
    
    }
    

    jinit_GDResource_2(kind: string | null, jsonObject: JSONObject | null): GDResource {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDResource();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        this.kind = kind;
        { const jt = jsonObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.METADATA); if (JThrowable.pending !== null) return this; this.metadata = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getBoolean(gdProjectStrings!.USER_ADDED); if (JThrowable.pending !== null) return this; this.userAdded = jt; }; if (JThrowable.pending !== null) return this;
        if (jsonObject!.has(gdProjectStrings!.ORIGIN)) { if (JThrowable.pending !== null) return this;
            let originJSONObject: JSONObject | null = jsonObject!.getJSONObject(gdProjectStrings!.ORIGIN); if (JThrowable.pending !== null) return this;
            { const jt = originJSONObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; this.originName = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = originJSONObject!.getString(gdProjectStrings!.IDENTIFIER); if (JThrowable.pending !== null) return this; this.originIdentifier = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            { const jt = jnp(StringUtil.getInstance()).NULL_STRING; if (JThrowable.pending !== null) return this; this.originName = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = jnp(StringUtil.getInstance()).NULL_STRING; if (JThrowable.pending !== null) return this; this.originIdentifier = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(gdProjectStrings!.FILE); if (JThrowable.pending !== null) return this; this.fileAsString = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

