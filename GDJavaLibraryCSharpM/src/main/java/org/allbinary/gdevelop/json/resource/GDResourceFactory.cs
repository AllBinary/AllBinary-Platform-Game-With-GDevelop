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
    public readonly string ATLAS = "atlas";
    public readonly string SPINE = "spine";
    public readonly string MODEL_3D = "model3D";
    public readonly string FONT = "font";
    public readonly string VIDEO = "video";
    public readonly string JSON = "json";
    public readonly string BITMAP_FONT = "bitmapFont";
    public readonly string TILE_MAP = "tilemap";
    public readonly string TILE_SET = "tileset";
    public virtual string get(string kind)
    {
        if (this.ATLAS.Equals(kind)) {
            return this.ATLAS;
        }
        if (this.SPINE.Equals(kind)) {
            return this.SPINE;
        }
        if (this.MODEL_3D.Equals(kind)) {
            return this.MODEL_3D;
        }
        if (kind.compareTo(this.IMAGE) == 0) {
            return this.IMAGE;
        } else if (kind.compareTo(this.AUDIO) == 0) {
            return this.AUDIO;
        } else if (kind.compareTo(this.FONT) == 0) {
            return this.FONT;
        } else if (kind.compareTo(this.VIDEO) == 0) {
            return this.VIDEO;
        } else if (kind.compareTo(this.JSON) == 0) {
            return this.JSON;
        } else if (kind.compareTo(this.TILE_MAP) == 0) {
            return this.TILE_MAP;
        } else if (kind.compareTo(this.TILE_SET) == 0) {
            return this.TILE_SET;
        } else if (kind.compareTo(this.BITMAP_FONT) == 0) {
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
        if ((object) kind == (object) this.ATLAS || (object) kind == (object) this.SPINE || (object) kind == (object) this.MODEL_3D) {
            return new GDResource(kind, jsonObject);
        }
        if ((object) kind == (object) this.IMAGE) {
            return new GDImageResource(kind, jsonObject);
        } else if ((object) kind == (object) this.AUDIO) {
            return new GDAudioResource(kind, jsonObject);
        } else if ((object) kind == (object) this.FONT) {
            return new GDFontResource(kind, jsonObject);
        } else if ((object) kind == (object) this.VIDEO) {
            return new GDVideoResource(kind, jsonObject);
        } else if ((object) kind == (object) this.JSON) {
            return new GDJsonResource(kind, jsonObject);
        } else if ((object) kind == (object) this.TILE_MAP) {
            return new GDJsonResource(kind, jsonObject);
        } else if ((object) kind == (object) this.TILE_SET) {
            return new GDJsonResource(kind, jsonObject);
        } else if ((object) kind == (object) this.BITMAP_FONT) {
            return new GDBitmapFontResource(kind, jsonObject);
        } else {
            throw new SystemException(kind);
        }
    }

}

