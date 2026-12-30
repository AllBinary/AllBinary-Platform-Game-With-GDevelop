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
// import org.json.JSONObject

@global export class GDTileMapObject extends GDObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject";
    }
    content: GDContent | null = null;

    jfields_GDTileMapObject(): void {
    
    }
    

    jinit_GDTileMapObject_2(type: string | null, jsonObject: JSONObject | null): GDTileMapObject {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDObject_2(type, jsonObject);
        this.jfields_GDTileMapObject();
        let projectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        let contentJSONObject: JSONObject | null = jsonObject!.getJSONObject(projectStrings!.CONTENT); if (JThrowable.pending !== null) return this;
        { const jt = new GDContent().jinit_GDContent_1(contentJSONObject); if (JThrowable.pending !== null) return this; this.content = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

