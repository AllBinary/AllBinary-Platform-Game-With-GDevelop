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
// import org.json.JSONObject

@global export class GDContent extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent";
    }
    tilemapJsonFile: string | null = null;
    tilesetJsonFile: string | null = null;
    tilemapAtlasImage: string | null = null;
    displayMode: string | null = null;
    layerIndex: i32 = 0;
    levelIndex: i32 = 0;
    animationSpeedScale: JNumber | null = null;
    animationFps: JNumber | null = null;
    directionList: BasicArrayList | null = null;

    jfields_GDContent(): void {
    
    
    
    
    
    
    
    
    this.directionList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDContent_1(jsonObject: JSONObject | null): GDContent {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDContent();
        let projectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(projectStrings!.TILEMAP_JSON_FILE); if (JThrowable.pending !== null) return this; this.tilemapJsonFile = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(projectStrings!.TILESET_JSON_FILE); if (JThrowable.pending !== null) return this; this.tilesetJsonFile = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(projectStrings!.TILEMAP_ATLAS_IMAGE); if (JThrowable.pending !== null) return this; this.tilemapAtlasImage = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getString(projectStrings!.DISPLAY_MODE); if (JThrowable.pending !== null) return this; this.displayMode = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = jsonObject!.getInt(projectStrings!.LAYER_INDEX); if (JThrowable.pending !== null) return this; this.layerIndex = jt; }; if (JThrowable.pending !== null) return this;
        let levelIndex: i32 = 0;
        if (jsonObject!.has(projectStrings!.LEVEL_INDEX)) { if (JThrowable.pending !== null) return this;
            { const jt = jsonObject!.getInt(projectStrings!.LEVEL_INDEX); if (JThrowable.pending !== null) return this; levelIndex = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.levelIndex = levelIndex;
        { const jt = JDouble.valueOf1(jsonObject!.getDouble(projectStrings!.ANIMATION_SPEED_SCALE)); if (JThrowable.pending !== null) return this; this.animationSpeedScale = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = JDouble.valueOf1(jsonObject!.getDouble(projectStrings!.ANIMATION_FPS)); if (JThrowable.pending !== null) return this; this.animationFps = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
}

