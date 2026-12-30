/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

::GDResourceFactory <- class(::JObject) {
    static jclassname = "GDResourceFactory";
    static jpackage = "org.allbinary.gdevelop.json.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDResourceFactory"];
    logUtil = null;
    KIND = null;
    IMAGE = null;
    AUDIO = null;
    ATLAS = null;
    SPINE = null;
    MODEL_3D = null;
    FONT = null;
    VIDEO = null;
    JSON = null;
    BITMAP_FONT = null;
    TILE_MAP = null;
    TILE_SET = null;

    function initFields_GDResourceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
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

    function jinit_GDResourceFactory_0() {
        if (::GDResourceFactory.jclinitstate[0] != 3) ::jclinit(::GDResourceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDResourceFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDResourceFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDResourceFactory);
            if (!("GDResourceFactory.instance" in ::jstatic)) {
                ::jstatic["GDResourceFactory.instance"] <- null;
                ::jstatic["GDResourceFactory.instance"] <- ::GDResourceFactory().jinit_GDResourceFactory_0();
            }
        }
        return ::jstatic["GDResourceFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDResourceFactory.jclinitstate[0] != 3) ::jclinit(::GDResourceFactory);
        ::jstatic["GDResourceFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDResourceFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDResourceFactory.staticGet_instance();
    }
    

    function get_1(kind) {
        if (::jcall(this.ATLAS, "equals_1", kind)) {
            return this.ATLAS;
        }
        if (::jcall(this.SPINE, "equals_1", kind)) {
            return this.SPINE;
        }
        if (::jcall(this.MODEL_3D, "equals_1", kind)) {
            return this.MODEL_3D;
        }
        if ((::jcall(kind, "compareTo_1", this.IMAGE) == 0)) {
            return this.IMAGE;
        } else if ((::jcall(kind, "compareTo_1", this.AUDIO) == 0)) {
            return this.AUDIO;
        } else if ((::jcall(kind, "compareTo_1", this.FONT) == 0)) {
            return this.FONT;
        } else if ((::jcall(kind, "compareTo_1", this.VIDEO) == 0)) {
            return this.VIDEO;
        } else if ((::jcall(kind, "compareTo_1", this.JSON) == 0)) {
            return this.JSON;
        } else if ((::jcall(kind, "compareTo_1", this.TILE_MAP) == 0)) {
            return this.TILE_MAP;
        } else if ((::jcall(kind, "compareTo_1", this.TILE_SET) == 0)) {
            return this.TILE_SET;
        } else if ((::jcall(kind, "compareTo_1", this.BITMAP_FONT) == 0)) {
            return this.BITMAP_FONT;
        } else {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(kind, this, commonStrings.CONSTRUCTOR);
            throw ::RuntimeException().jinit_RuntimeException_1(kind);
        }
    }
    

    function create_1(jsonObject) {
        local kind = this.get_1(jsonObject.getString_1(this.KIND));
        if ((((kind == this.ATLAS) || (kind == this.SPINE)) || (kind == this.MODEL_3D))) {
            return ::GDResource().jinit_GDResource_2(kind, jsonObject);
        }
        if ((kind == this.IMAGE)) {
            return ::GDImageResource().jinit_GDImageResource_2(kind, jsonObject);
        } else if ((kind == this.AUDIO)) {
            return ::GDAudioResource().jinit_GDAudioResource_2(kind, jsonObject);
        } else if ((kind == this.FONT)) {
            return ::GDFontResource().jinit_GDFontResource_2(kind, jsonObject);
        } else if ((kind == this.VIDEO)) {
            return ::GDVideoResource().jinit_GDVideoResource_2(kind, jsonObject);
        } else if ((kind == this.JSON)) {
            return ::GDJsonResource().jinit_GDJsonResource_2(kind, jsonObject);
        } else if ((kind == this.TILE_MAP)) {
            return ::GDJsonResource().jinit_GDJsonResource_2(kind, jsonObject);
        } else if ((kind == this.TILE_SET)) {
            return ::GDJsonResource().jinit_GDJsonResource_2(kind, jsonObject);
        } else if ((kind == this.BITMAP_FONT)) {
            return ::GDBitmapFontResource().jinit_GDBitmapFontResource_2(kind, jsonObject);
        } else {
            throw ::RuntimeException().jinit_RuntimeException_1(kind);
        }
    }
}


