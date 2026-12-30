/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.json.JSONArray
// import org.json.JSONObject

@global export class GDLayer extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDLayer";
    }
    name: string | null = null;
    isVisible: bool = false;
    isLightingLayer: bool = false;
    followBaseLayerCamera: bool = false;
    ambientLightBasicColor: BasicColor | null = null;
    cameraList: BasicArrayList | null = null;
    effectsList: BasicArrayList | null = null;

    jfields_GDLayer(): void {
    
    
    
    
    
    this.cameraList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.effectsList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    jinit_GDLayer_1(jsonObject: JSONObject | null): GDLayer {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDLayer();
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        let name: string | null = null;
        if (jsonObject!.has(gdProjectStrings!.NAME)) { if (JThrowable.pending !== null) return this;
            { const jt = jsonObject!.getString(gdProjectStrings!.NAME); if (JThrowable.pending !== null) return this; name = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            { const jt = JInteger.toHexString(this.hashCode()); if (JThrowable.pending !== null) return this; name = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.name = name;
        let isVisible: bool = false;
        if (jsonObject!.has(gdProjectStrings!.VISIBILITY)) { if (JThrowable.pending !== null) return this;
            { const jt = jsonObject!.getBoolean(gdProjectStrings!.VISIBILITY); if (JThrowable.pending !== null) return this; isVisible = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            isVisible = false;
        } if (JThrowable.pending !== null) return this;
        this.isVisible = isVisible;
        let isLightingLayer: bool = false;
        if (jsonObject!.has(gdProjectStrings!.IS_LIGHTING_LAYER)) { if (JThrowable.pending !== null) return this;
            { const jt = jsonObject!.getBoolean(gdProjectStrings!.IS_LIGHTING_LAYER); if (JThrowable.pending !== null) return this; isLightingLayer = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            isLightingLayer = false;
        } if (JThrowable.pending !== null) return this;
        this.isLightingLayer = isLightingLayer;
        let followBaseLayerCamera: bool = false;
        if (jsonObject!.has(gdProjectStrings!.FOLLOW_BASE_LAYER_CAMERA)) { if (JThrowable.pending !== null) return this;
            { const jt = jsonObject!.getBoolean(gdProjectStrings!.FOLLOW_BASE_LAYER_CAMERA); if (JThrowable.pending !== null) return this; followBaseLayerCamera = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            followBaseLayerCamera = false;
        } if (JThrowable.pending !== null) return this;
        this.followBaseLayerCamera = followBaseLayerCamera;
        let ambientLightBasicColor: BasicColor | null = null;
        if (jsonObject!.has(gdProjectStrings!.AMBIENT_LIGHT_COLOR_R)) { if (JThrowable.pending !== null) return this;
            { const jt = jnp(BasicColorFactory.getInstance()).createInstanceARGB(jnp(BasicColorUtil.getInstance()).ALPHA, jsonObject!.getInt(gdProjectStrings!.AMBIENT_LIGHT_COLOR_R), jsonObject!.getInt(gdProjectStrings!.AMBIENT_LIGHT_COLOR_G), jsonObject!.getInt(gdProjectStrings!.AMBIENT_LIGHT_COLOR_B), this.name); if (JThrowable.pending !== null) return this; ambientLightBasicColor = jt; }; if (JThrowable.pending !== null) return this;
        } else { if (JThrowable.pending !== null) return this;
            { const jt = jnp(BasicColorFactory.getInstance()).BLACK; if (JThrowable.pending !== null) return this; ambientLightBasicColor = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.ambientLightBasicColor = ambientLightBasicColor;
        if (jsonObject!.has(gdProjectStrings!.CAMERAS)) { if (JThrowable.pending !== null) return this;
            let camerasJSONArray: JSONArray | null = jsonObject!.getJSONArray(gdProjectStrings!.CAMERAS); if (JThrowable.pending !== null) return this;
            let size: i32 = camerasJSONArray!.length(); if (JThrowable.pending !== null) return this;
            let nextJSONObject: JSONObject | null = null;
            for (let index: i32 = 0; index < size; index++) {
                { const jt = camerasJSONArray!.getJSONObject(index); if (JThrowable.pending !== null) return this; nextJSONObject = jt; }; if (JThrowable.pending !== null) return this;
                this.cameraList!.add(new GDLayer().jinit_GDLayer_1(nextJSONObject)); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

