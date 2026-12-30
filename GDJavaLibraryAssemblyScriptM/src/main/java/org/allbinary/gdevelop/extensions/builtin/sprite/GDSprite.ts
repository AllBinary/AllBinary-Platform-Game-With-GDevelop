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

@global export class GDSprite extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite";
    }
    hasCustomCollisionMask: bool = false;
    imageAsString: string | null = null;
    pointList: BasicArrayList | null = null;
    originPoint: GDPoint | null = null;
    centerPoint: GDPoint | null = null;
    polygon2dList: BasicArrayList | null = null;

    jfields_GDSprite(): void {
    
    
    this.pointList = new BasicArrayListD().jinit_BasicArrayListD_0();
    
    
    this.polygon2dList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDSprite_1(jsonObject: JSONObject | null): GDSprite {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDSprite();
        let projectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getBoolean(projectStrings!.HAS_CUSTOM_COLLISION_MASK); if (JThrowable.pending !== null) return this; this.hasCustomCollisionMask = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(projectStrings!.IMAGE); if (JThrowable.pending !== null) return this; this.imageAsString = jt; }; if (JThrowable.pending !== null) return this;
        let jsonArray: JSONArray | null = jsonObject!.getJSONArray(projectStrings!.POINTS); if (JThrowable.pending !== null) return this;
        let size: i32 = jsonArray!.length(); if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size; index++) {
            this.pointList!.add(new GDPoint().jinit_GDPoint_1(jsonArray!.getJSONObject(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        { const jt = new GDPoint().jinit_GDPoint_1(jsonObject!.getJSONObject(projectStrings!.ORIGIN_POINTS)); if (JThrowable.pending !== null) return this; this.originPoint = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new GDPoint().jinit_GDPoint_1(jsonObject!.getJSONObject(projectStrings!.CENTER_POINTS)); if (JThrowable.pending !== null) return this; this.centerPoint = jt; }; if (JThrowable.pending !== null) return this;
        let polygon2dJSONArray: JSONArray | null = jsonObject!.getJSONArray(projectStrings!.CUSTOM_COLLISION_MASK); if (JThrowable.pending !== null) return this;
        let size2: i32 = polygon2dJSONArray!.length(); if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index < size2; index++) {
            this.polygon2dList!.add(new GDPolygon2d().jinit_GDPolygon2d_1(polygon2dJSONArray!.getJSONArray(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

