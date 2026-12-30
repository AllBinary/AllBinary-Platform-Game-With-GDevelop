/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDAnimation extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.sprite.GDAnimation";
    }
    name: string | null = null;
    useMultipleDirections: bool = false;
    directionList: BasicArrayList | null = null;

    jfields_GDAnimation(): void {
    
    
    this.directionList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDAnimation_1(jsonObject: JSONObject | null): GDAnimation {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDAnimation();
        let projectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(projectStrings!.NAME); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getBoolean(projectStrings!.USE_MULTIPLE_DIRECTIONS); if (JThrowable.pending !== null) return this; this.useMultipleDirections = jt; }; if (JThrowable.pending !== null) return this;
        let jsonArray: JSONArray | null = jsonObject!.getJSONArray(projectStrings!.DIRECTIONS); if (JThrowable.pending !== null) return this;
        let size: i32 = jsonArray!.length(); if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            this.directionList!.add(new GDDirection().jinit_GDDirection_1(jsonArray!.getJSONObject(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

