/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
// import org.allbinary.gdevelop.json.GDObject
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDSpriteObject extends GDObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject";
    }
    animationList: BasicArrayList | null = null;

    jfields_GDSpriteObject(): void {
    this.animationList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDSpriteObject_2(type: string | null, jsonObject: JSONObject | null): GDSpriteObject {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDObject_2(type, jsonObject);
        this.jfields_GDSpriteObject();
        let projectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        let jsonArray: JSONArray | null = jsonObject!.getJSONArray(projectStrings!.ANIMATIONS); if (JThrowable.pending !== null) return this;
        let size: i32 = jsonArray!.length(); if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            this.animationList!.add(new GDAnimation().jinit_GDAnimation_1(jsonArray!.getJSONObject(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

