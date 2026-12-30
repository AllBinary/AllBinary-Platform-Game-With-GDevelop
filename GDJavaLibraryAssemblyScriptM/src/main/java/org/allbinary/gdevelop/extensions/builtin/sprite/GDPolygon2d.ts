/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.allbinary.graphics.PointFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDPolygon2d extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d";
    }
    pointList: BasicArrayList | null = null;

    jfields_GDPolygon2d(): void {
    this.pointList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDPolygon2d_1(jsonArray: JSONArray | null): GDPolygon2d {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDPolygon2d();
        let pointFactory: PointFactory | null = PointFactory.getInstance(); if (JThrowable.pending !== null) return this;
        let projectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        let size: i32 = jsonArray!.length(); if (JThrowable.pending !== null) return this;
        let jsonObject: JSONObject | null = null;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = jsonArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; jsonObject = jt; }; if (JThrowable.pending !== null) return this;
            this.pointList!.add(pointFactory!.createXY(jsonObject!.getInt(projectStrings!.X), jsonObject!.getInt(projectStrings!.Y))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

