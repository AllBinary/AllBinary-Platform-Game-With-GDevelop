/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

class GDResourceFactory : JObjectBase
{
    LogUtil@ logUtil;
    string KIND;
    string IMAGE;
    string AUDIO;
    string ATLAS;
    string SPINE;
    string MODEL_3D;
    string FONT;
    string VIDEO;
    string JSON;
    string BITMAP_FONT;
    string TILE_MAP;
    string TILE_SET;

    // Java field initializers run after the super constructor
    void jfields_GDResourceFactory()
    {
    @this.logUtil = LogUtil::getInstance();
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

    GDResourceFactory@ jinit_GDResourceFactory()
    {
        this.jfields_GDResourceFactory();
        return this;
    }
    

    string get(string kind)
    {
        if ((this.ATLAS == kind)) {
            return this.ATLAS;
        }
        if ((this.SPINE == kind)) {
            return this.SPINE;
        }
        if ((this.MODEL_3D == kind)) {
            return this.MODEL_3D;
        }
        if (String::compareTo(kind, this.IMAGE) == 0) {
            return this.IMAGE;
        } else if (String::compareTo(kind, this.AUDIO) == 0) {
            return this.AUDIO;
        } else if (String::compareTo(kind, this.FONT) == 0) {
            return this.FONT;
        } else if (String::compareTo(kind, this.VIDEO) == 0) {
            return this.VIDEO;
        } else if (String::compareTo(kind, this.JSON) == 0) {
            return this.JSON;
        } else if (String::compareTo(kind, this.TILE_MAP) == 0) {
            return this.TILE_MAP;
        } else if (String::compareTo(kind, this.TILE_SET) == 0) {
            return this.TILE_SET;
        } else if (String::compareTo(kind, this.BITMAP_FONT) == 0) {
            return this.BITMAP_FONT;
        } else {
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.putF(kind, this, commonStrings.CONSTRUCTOR);
            jthrow(RuntimeException().jinit_RuntimeException(kind));
        }
        return "";
    }
    

    GDResource@ create(JSONObject@ jsonObject)
    {
        string kind = this.get(jsonObject.getString(this.KIND));
        if (kind == this.ATLAS || kind == this.SPINE || kind == this.MODEL_3D) {
            return GDResource().jinit_GDResource(kind, jsonObject);
        }
        if (kind == this.IMAGE) {
            return GDImageResource().jinit_GDImageResource(kind, jsonObject);
        } else if (kind == this.AUDIO) {
            return GDAudioResource().jinit_GDAudioResource(kind, jsonObject);
        } else if (kind == this.FONT) {
            return GDFontResource().jinit_GDFontResource(kind, jsonObject);
        } else if (kind == this.VIDEO) {
            return GDVideoResource().jinit_GDVideoResource(kind, jsonObject);
        } else if (kind == this.JSON) {
            return GDJsonResource().jinit_GDJsonResource(kind, jsonObject);
        } else if (kind == this.TILE_MAP) {
            return GDJsonResource().jinit_GDJsonResource(kind, jsonObject);
        } else if (kind == this.TILE_SET) {
            return GDJsonResource().jinit_GDJsonResource(kind, jsonObject);
        } else if (kind == this.BITMAP_FONT) {
            return GDBitmapFontResource().jinit_GDBitmapFontResource(kind, jsonObject);
        } else {
            jthrow(RuntimeException().jinit_RuntimeException(kind));
        }
        return null;
    }
}

namespace GDResourceFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDResourceFactory().jinit_GDResourceFactory();
    }

    GDResourceFactory@ jcell_instance;
    GDResourceFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDResourceFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDResourceFactory@ getInstance()
    {
        return GDResourceFactory::instance;
    }
}

