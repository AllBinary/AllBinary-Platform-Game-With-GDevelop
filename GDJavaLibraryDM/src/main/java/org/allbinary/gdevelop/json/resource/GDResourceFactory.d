/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_resource_GDResourceFactory;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_resource_GDResource;
static import org_allbinary_gdevelop_json_resource_GDBitmapFontResource;
static import org_allbinary_gdevelop_json_resource_GDJsonResource;
static import org_allbinary_gdevelop_json_resource_GDVideoResource;
static import org_allbinary_gdevelop_json_resource_GDFontResource;
static import org_allbinary_gdevelop_json_resource_GDAudioResource;
static import org_allbinary_gdevelop_json_resource_GDImageResource;

class GDResourceFactory : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDResource = org_allbinary_gdevelop_json_resource_GDResource.GDResource;
    alias GDBitmapFontResource = org_allbinary_gdevelop_json_resource_GDBitmapFontResource.GDBitmapFontResource;
    alias GDJsonResource = org_allbinary_gdevelop_json_resource_GDJsonResource.GDJsonResource;
    alias GDVideoResource = org_allbinary_gdevelop_json_resource_GDVideoResource.GDVideoResource;
    alias GDFontResource = org_allbinary_gdevelop_json_resource_GDFontResource.GDFontResource;
    alias GDAudioResource = org_allbinary_gdevelop_json_resource_GDAudioResource.GDAudioResource;
    alias GDImageResource = org_allbinary_gdevelop_json_resource_GDImageResource.GDImageResource;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    string KIND = "kind"; alias KIND_jfield = KIND;
    string IMAGE = "image"; alias IMAGE_jfield = IMAGE;
    string AUDIO = "audio"; alias AUDIO_jfield = AUDIO;
    string ATLAS = "atlas"; alias ATLAS_jfield = ATLAS;
    string SPINE = "spine"; alias SPINE_jfield = SPINE;
    string MODEL_3D = "model3D"; alias MODEL_3D_jfield = MODEL_3D;
    string FONT = "font"; alias FONT_jfield = FONT;
    string VIDEO = "video"; alias VIDEO_jfield = VIDEO;
    string JSON = "json"; alias JSON_jfield = JSON;
    string BITMAP_FONT = "bitmapFont"; alias BITMAP_FONT_jfield = BITMAP_FONT;
    string TILE_MAP = "tilemap"; alias TILE_MAP_jfield = TILE_MAP;
    string TILE_SET = "tileset"; alias TILE_SET_jfield = TILE_SET;
    private static __gshared GDResourceFactory jcell_instance;
    private static ref GDResourceFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDResourceFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDResourceFactory()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_GDResourceFactory();
}
    

    static GDResourceFactory getInstance()
    {
        return GDResourceFactory.instance;
    }
    

    string get(string kind)
    {
        if (jstring_equals(this.ATLAS, kind)) {
            return this.ATLAS;
        }
        if (jstring_equals(this.SPINE, kind)) {
            return this.SPINE;
        }
        if (jstring_equals(this.MODEL_3D, kind)) {
            return this.MODEL_3D;
        }
        if (jstring_compareTo(kind, this.IMAGE) == 0) {
            return this.IMAGE;
        } else if (jstring_compareTo(kind, this.AUDIO) == 0) {
            return this.AUDIO;
        } else if (jstring_compareTo(kind, this.FONT) == 0) {
            return this.FONT;
        } else if (jstring_compareTo(kind, this.VIDEO) == 0) {
            return this.VIDEO;
        } else if (jstring_compareTo(kind, this.JSON) == 0) {
            return this.JSON;
        } else if (jstring_compareTo(kind, this.TILE_MAP) == 0) {
            return this.TILE_MAP;
        } else if (jstring_compareTo(kind, this.TILE_SET) == 0) {
            return this.TILE_SET;
        } else if (jstring_compareTo(kind, this.BITMAP_FONT) == 0) {
            return this.BITMAP_FONT;
        } else {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(kind, this, commonStrings.CONSTRUCTOR);
            throw jthrowable(new JRuntimeException(kind));
        }
        return null;
    }
    

    GDResource create(JSONObject jsonObject)
    {
        string kind = this.get(jsonObject.getString(this.KIND));
        if (kind == this.ATLAS || kind == this.SPINE || kind == this.MODEL_3D) {
            return new GDResource(kind, jsonObject);
        }
        if (kind == this.IMAGE) {
            return new GDImageResource(kind, jsonObject);
        } else if (kind == this.AUDIO) {
            return new GDAudioResource(kind, jsonObject);
        } else if (kind == this.FONT) {
            return new GDFontResource(kind, jsonObject);
        } else if (kind == this.VIDEO) {
            return new GDVideoResource(kind, jsonObject);
        } else if (kind == this.JSON) {
            return new GDJsonResource(kind, jsonObject);
        } else if (kind == this.TILE_MAP) {
            return new GDJsonResource(kind, jsonObject);
        } else if (kind == this.TILE_SET) {
            return new GDJsonResource(kind, jsonObject);
        } else if (kind == this.BITMAP_FONT) {
            return new GDBitmapFontResource(kind, jsonObject);
        } else {
            throw jthrowable(new JRuntimeException(kind));
        }
        return null;
    }
}

