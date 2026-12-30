/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.json.JSONObject

@global export class GDResourceFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.resource.GDResourceFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDResourceFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDResourceFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDResourceFactory.jclinitDone = true;
        GDResourceFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDResourceFactory | null = null;
    static get instance(): GDResourceFactory | null {
        GDResourceFactory.jclinit();
        return GDResourceFactory.jv_instance;
    }
    static set instance(value: GDResourceFactory | null) {
        GDResourceFactory.jclinit();
        GDResourceFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDResourceFactory.jv_instance = new GDResourceFactory().jinit_GDResourceFactory_0();
    }
    logUtil: LogUtil | null = null;
    KIND: string | null = null;
    IMAGE: string | null = null;
    AUDIO: string | null = null;
    ATLAS: string | null = null;
    SPINE: string | null = null;
    MODEL_3D: string | null = null;
    FONT: string | null = null;
    VIDEO: string | null = null;
    JSON: string | null = null;
    BITMAP_FONT: string | null = null;
    TILE_MAP: string | null = null;
    TILE_SET: string | null = null;

    jfields_GDResourceFactory(): void {
    this.logUtil = LogUtil.getInstance();
    this.KIND = "kind";
    this.IMAGE = "image";
    this.AUDIO = "audio";
    this.ATLAS = "atlas";
    this.SPINE = "spine";
    this.MODEL_3D = "model3D";
    this.FONT = "font";
    this.VIDEO = "video";
    this.JSON = "json";
    this.BITMAP_FONT = "bitmapFont";
    this.TILE_MAP = "tilemap";
    this.TILE_SET = "tileset";
    }

    jinit_GDResourceFactory_0(): GDResourceFactory {
        super.jinit_JObject_0();
        this.jfields_GDResourceFactory();
        return this;
    }
    

    static getInstance(): GDResourceFactory | null {
        return GDResourceFactory.instance;
    }
    

    get(kind: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        if (JString.equals1(this.ATLAS, kind)) { if (JThrowable.pending !== null) return null;
            return this.ATLAS;
        } if (JThrowable.pending !== null) return null;
        if (JString.equals1(this.SPINE, kind)) { if (JThrowable.pending !== null) return null;
            return this.SPINE;
        } if (JThrowable.pending !== null) return null;
        if (JString.equals1(this.MODEL_3D, kind)) { if (JThrowable.pending !== null) return null;
            return this.MODEL_3D;
        } if (JThrowable.pending !== null) return null;
        if (JString.compareTo1(kind, this.IMAGE) == 0) { if (JThrowable.pending !== null) return null;
            return this.IMAGE;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(kind, this.AUDIO) == 0) { if (JThrowable.pending !== null) return null;
            return this.AUDIO;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(kind, this.FONT) == 0) { if (JThrowable.pending !== null) return null;
            return this.FONT;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(kind, this.VIDEO) == 0) { if (JThrowable.pending !== null) return null;
            return this.VIDEO;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(kind, this.JSON) == 0) { if (JThrowable.pending !== null) return null;
            return this.JSON;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(kind, this.TILE_MAP) == 0) { if (JThrowable.pending !== null) return null;
            return this.TILE_MAP;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(kind, this.TILE_SET) == 0) { if (JThrowable.pending !== null) return null;
            return this.TILE_SET;
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(kind, this.BITMAP_FONT) == 0) { if (JThrowable.pending !== null) return null;
            return this.BITMAP_FONT;
        } else { if (JThrowable.pending !== null) return null;
            let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return null;
            this.logUtil!.putF(kind, this, commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(kind)); return null; }
        } } } } } } } } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    create(jsonObject: JSONObject | null): GDResource | null {
        if (JThrowable.pending !== null) return null;
        let kind: string | null = this.get(jsonObject!.getString(this.KIND)); if (JThrowable.pending !== null) return null;
        if (kind == this.ATLAS || kind == this.SPINE || kind == this.MODEL_3D) {
            return new GDResource().jinit_GDResource_2(kind, jsonObject);
        } if (JThrowable.pending !== null) return null;
        if (kind == this.IMAGE) {
            return new GDImageResource().jinit_GDImageResource_2(kind, jsonObject);
        } else if (kind == this.AUDIO) {
            return new GDAudioResource().jinit_GDAudioResource_2(kind, jsonObject);
        } else if (kind == this.FONT) {
            return new GDFontResource().jinit_GDFontResource_2(kind, jsonObject);
        } else if (kind == this.VIDEO) {
            return new GDVideoResource().jinit_GDVideoResource_2(kind, jsonObject);
        } else if (kind == this.JSON) {
            return new GDJsonResource().jinit_GDJsonResource_2(kind, jsonObject);
        } else if (kind == this.TILE_MAP) {
            return new GDJsonResource().jinit_GDJsonResource_2(kind, jsonObject);
        } else if (kind == this.TILE_SET) {
            return new GDJsonResource().jinit_GDJsonResource_2(kind, jsonObject);
        } else if (kind == this.BITMAP_FONT) {
            return new GDBitmapFontResource().jinit_GDBitmapFontResource_2(kind, jsonObject);
        } else {
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(kind)); return null; }
        } if (JThrowable.pending !== null) return null;
        return null;
    }
}

