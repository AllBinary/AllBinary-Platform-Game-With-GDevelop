/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.json.JSONObject

@global export class GDCamera extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDCamera";
    }
    defaultSize: bool = false;
    defaultViewport: bool = false;
    x1: f64 = 0.0;
    y1: f64 = 0.0;
    x2: f64 = 0.0;
    y2: f64 = 0.0;
    width: f64 = 0.0;
    height: f64 = 0.0;

    jfields_GDCamera(): void {
    
    
    
    
    
    
    
    
    }
    

    jinit_GDCamera_1(jsonObject: JSONObject | null): GDCamera {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDCamera();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getBoolean(gdProjectStrings!.DEFAULT_SIZE); if (JThrowable.pending !== null) return this; this.defaultSize = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getBoolean(gdProjectStrings!.DEFAULT_VIEWPORT); if (JThrowable.pending !== null) return this; this.defaultViewport = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getDouble(gdProjectStrings!.WIDTH); if (JThrowable.pending !== null) return this; this.width = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getDouble(gdProjectStrings!.HEIGHT); if (JThrowable.pending !== null) return this; this.height = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getDouble(gdProjectStrings!.VIEWPORT_LEFT); if (JThrowable.pending !== null) return this; this.x1 = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getDouble(gdProjectStrings!.VIEWPORT_TOP); if (JThrowable.pending !== null) return this; this.y1 = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getDouble(gdProjectStrings!.VIEWPORT_RIGHT); if (JThrowable.pending !== null) return this; this.x2 = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getDouble(gdProjectStrings!.VIEWPORT_BOTTOM); if (JThrowable.pending !== null) return this; this.y2 = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

