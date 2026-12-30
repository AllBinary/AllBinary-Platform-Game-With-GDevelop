/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.json.JSONObject

@global export class GDPoint extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint";
    }
    logUtil: LogUtil | null = null;
    name: string | null = null;
    automatic: bool = false;
    x: i32 = 0;
    y: i32 = 0;

    jfields_GDPoint(): void {
    this.logUtil = LogUtil.getInstance();
    
    
    
    
    }
    

    jinit_GDPoint_1(jsonObject: JSONObject | null): GDPoint {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDPoint();
        let projectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(projectStrings!.NAME); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
        let automatic: bool = false;
        if (jsonObject!.has(projectStrings!.AUTOMATIC)) { if (JThrowable.pending !== null) return this;
            { const jt = jsonObject!.getBoolean(projectStrings!.AUTOMATIC); if (JThrowable.pending !== null) return this; automatic = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.automatic = automatic;
        { const jt = jsonObject!.getInt(projectStrings!.X); if (JThrowable.pending !== null) return this; this.x = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getInt(projectStrings!.Y); if (JThrowable.pending !== null) return this; this.y = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

