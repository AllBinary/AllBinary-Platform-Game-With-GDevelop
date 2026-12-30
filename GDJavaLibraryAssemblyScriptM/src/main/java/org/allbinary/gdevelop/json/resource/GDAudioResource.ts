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

@global export class GDAudioResource extends GDResource {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.resource.GDAudioResource";
    }
    preloadAsSound: bool = false;
    preloadAsMusic: bool = false;

    jfields_GDAudioResource(): void {
    
    
    }
    

    jinit_GDAudioResource_2(kind: string | null, jsonObject: JSONObject | null): GDAudioResource {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDResource_2(kind, jsonObject);
        this.jfields_GDAudioResource();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.has(gdProjectStrings!.PRELOAD_AS_SOUND) && jsonObject!.getBoolean(gdProjectStrings!.PRELOAD_AS_SOUND); if (JThrowable.pending !== null) return this; this.preloadAsSound = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.has(gdProjectStrings!.PRELOAD_AS_MUSIC) && jsonObject!.getBoolean(gdProjectStrings!.PRELOAD_AS_MUSIC); if (JThrowable.pending !== null) return this; this.preloadAsMusic = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

