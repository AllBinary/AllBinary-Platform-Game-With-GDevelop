/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.json.resource

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/resource/GDResource.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/resource/GDBitmapFontResource.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/resource/GDJsonResource.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/resource/GDVideoResource.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/resource/GDFontResource.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/resource/GDAudioResource.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/resource/GDImageResource.dart';

class GDResourceFactory {
    static final GDResourceFactory instance = GDResourceFactory();
    late LogUtil logUtil;
    late String KIND;
    dynamic IMAGE;
    dynamic AUDIO;
    dynamic ATLAS;
    dynamic SPINE;
    dynamic MODEL_3D;
    dynamic FONT;
    dynamic VIDEO;
    dynamic JSON;
    dynamic BITMAP_FONT;
    dynamic TILE_MAP;
    dynamic TILE_SET;

    // Java field initializers run after the base constructor
    void initFieldsGDResourceFactory() {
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

    GDResourceFactory() {
        this.initFieldsGDResourceFactory();
    }
    

    static GDResourceFactory getInstance() {
        return GDResourceFactory.instance;
    }
    

    String get(dynamic kind) {
        if ((this.ATLAS == kind)) {
            return this.ATLAS;
        }
        if ((this.SPINE == kind)) {
            return this.SPINE;
        }
        if ((this.MODEL_3D == kind)) {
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
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(kind, this, commonStrings.CONSTRUCTOR);
            throw JException('RuntimeException', kind);
        }
    }
    

    GDResource create(dynamic jsonObject) {
        final String kind = this.get(jsonObject.getString(this.KIND));
        if (kind == this.ATLAS || kind == this.SPINE || kind == this.MODEL_3D) {
            return GDResource(kind, jsonObject);
        }
        if (kind == this.IMAGE) {
            return GDImageResource(kind, jsonObject);
        } else if (kind == this.AUDIO) {
            return GDAudioResource(kind, jsonObject);
        } else if (kind == this.FONT) {
            return GDFontResource(kind, jsonObject);
        } else if (kind == this.VIDEO) {
            return GDVideoResource(kind, jsonObject);
        } else if (kind == this.JSON) {
            return GDJsonResource(kind, jsonObject);
        } else if (kind == this.TILE_MAP) {
            return GDJsonResource(kind, jsonObject);
        } else if (kind == this.TILE_SET) {
            return GDJsonResource(kind, jsonObject);
        } else if (kind == this.BITMAP_FONT) {
            return GDBitmapFontResource(kind, jsonObject);
        } else {
            throw JException('RuntimeException', kind);
        }
    }
}

