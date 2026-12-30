/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json.resource;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.json.JSONObject;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDResourceFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDResourceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : GDResourceFactory;
    private static function get_instance() : GDResourceFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDResourceFactory
    #else
    private static final instance : GDResourceFactory = new GDResourceFactory()
    #end
    ;
    public static function getInstance() : GDResourceFactory {
        return GDResourceFactory.instance;
    }

    public final KIND : String = "kind";
    public final IMAGE : String = "image";
    public final AUDIO : String = "audio";
    public final ATLAS : String = "atlas";
    public final SPINE : String = "spine";
    public final MODEL_3D : String = "model3D";
    public final FONT : String = "font";
    public final VIDEO : String = "video";
    public final JSON : String = "json";
    public final BITMAP_FONT : String = "bitmapFont";
    public final TILE_MAP : String = "tilemap";
    public final TILE_SET : String = "tileset";
    public function get(kind : String) : String {
        if ((this.ATLAS == kind)) {
            return this.ATLAS;
        }
        if ((this.SPINE == kind)) {
            return this.SPINE;
        }
        if ((this.MODEL_3D == kind)) {
            return this.MODEL_3D;
        }
        if (Reflect.compare(kind, this.IMAGE) == 0) {
            return this.IMAGE;
        } else if (Reflect.compare(kind, this.AUDIO) == 0) {
            return this.AUDIO;
        } else if (Reflect.compare(kind, this.FONT) == 0) {
            return this.FONT;
        } else if (Reflect.compare(kind, this.VIDEO) == 0) {
            return this.VIDEO;
        } else if (Reflect.compare(kind, this.JSON) == 0) {
            return this.JSON;
        } else if (Reflect.compare(kind, this.TILE_MAP) == 0) {
            return this.TILE_MAP;
        } else if (Reflect.compare(kind, this.TILE_SET) == 0) {
            return this.TILE_SET;
        } else if (Reflect.compare(kind, this.BITMAP_FONT) == 0) {
            return this.BITMAP_FONT;
        } else {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.putF(kind, this, commonStrings.CONSTRUCTOR);
            throw new jre.lang.JavaException(kind);
        }
    }

    public function create(jsonObject : JSONObject) : GDResource {
        final kind : String = this.get(jsonObject.getString(this.KIND));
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
            throw new jre.lang.JavaException(kind);
        }
    }

    public function new() {
    }
}

