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
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDDirection extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection";
    }
    logUtil: LogUtil | null = null;
    looping: bool = false;
    timeBetweenFrames: i32 = 0;
    spriteList: BasicArrayList | null = null;

    jfields_GDDirection(): void {
    this.logUtil = LogUtil.getInstance();
    
    
    this.spriteList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDDirection_1(jsonObject: JSONObject | null): GDDirection {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDDirection();
        let projectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getBoolean(projectStrings!.LOOPING); if (JThrowable.pending !== null) return this; this.looping = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getInt(projectStrings!.TIME_BETWEEN_FRAMES); if (JThrowable.pending !== null) return this; this.timeBetweenFrames = jt; }; if (JThrowable.pending !== null) return this;
        let jsonArray: JSONArray | null = jsonObject!.getJSONArray(projectStrings!.SPRITES); if (JThrowable.pending !== null) return this;
        let size: i32 = jsonArray!.length(); if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            this.spriteList!.add(new GDSprite().jinit_GDSprite_1(jsonArray!.getJSONObject(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

