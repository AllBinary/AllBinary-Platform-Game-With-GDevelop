/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
//using GDProjectStrings = org.allbinary.gdevelop.json.GDProjectStrings;
using CommonStrings = org.allbinary.@string.CommonStrings;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json.resource;

public class GDResourceFactory
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private static readonly GDResourceFactory instance = new GDResourceFactory();
    public static GDResourceFactory getInstance()
    {
        return GDResourceFactory.instance;
    }

    public readonly string KIND = "kind";
    public readonly string IMAGE = "image";
    public readonly string AUDIO = "audio";
    public readonly string FONT = "font";
    public readonly string VIDEO = "video";
    public readonly string JSON = "json";
    public readonly string BITMAP_FONT = "bitmapFont";
    public readonly string TILE_MAP = "tilemap";
    public readonly string TILE_SET = "tileset";
    public virtual string get(string kind)
    {
        if (string.CompareOrdinal(kind, this.IMAGE) == 0) {
            return this.IMAGE;
        } else if (string.CompareOrdinal(kind, this.AUDIO) == 0) {
            return this.AUDIO;
        } else if (string.CompareOrdinal(kind, this.FONT) == 0) {
            return this.FONT;
        } else if (string.CompareOrdinal(kind, this.VIDEO) == 0) {
            return this.VIDEO;
        } else if (string.CompareOrdinal(kind, this.JSON) == 0) {
            return this.JSON;
        } else if (string.CompareOrdinal(kind, this.TILE_MAP) == 0) {
            return this.TILE_MAP;
        } else if (string.CompareOrdinal(kind, this.TILE_SET) == 0) {
            return this.TILE_SET;
        } else if (string.CompareOrdinal(kind, this.BITMAP_FONT) == 0) {
            return this.BITMAP_FONT;
        } else {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(kind, this, commonStrings.CONSTRUCTOR);
            throw new SystemException(kind);
        }
    }

    public virtual GDResource create(JSONObject jsonObject)
    {
        string kind = this.get(jsonObject.getString(this.KIND));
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
            throw new SystemException(kind);
        }
    }

}

