/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

import "../../../../../allbinary_java" for JObject, JException, JR, RuntimeException

class GDResourceFactory is JObject {
  javaClassName { "org.allbinary.gdevelop.json.resource.GDResourceFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDResourceFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  KIND { _KIND }
  KIND=(value) { _KIND = value }
  IMAGE { _IMAGE }
  IMAGE=(value) { _IMAGE = value }
  AUDIO { _AUDIO }
  AUDIO=(value) { _AUDIO = value }
  ATLAS { _ATLAS }
  ATLAS=(value) { _ATLAS = value }
  SPINE { _SPINE }
  SPINE=(value) { _SPINE = value }
  MODEL_3D { _MODEL_3D }
  MODEL_3D=(value) { _MODEL_3D = value }
  FONT { _FONT }
  FONT=(value) { _FONT = value }
  VIDEO { _VIDEO }
  VIDEO=(value) { _VIDEO = value }
  JSON { _JSON }
  JSON=(value) { _JSON = value }
  BITMAP_FONT { _BITMAP_FONT }
  BITMAP_FONT=(value) { _BITMAP_FONT = value }
  TILE_MAP { _TILE_MAP }
  TILE_MAP=(value) { _TILE_MAP = value }
  TILE_SET { _TILE_SET }
  TILE_SET=(value) { _TILE_SET = value }

  initZeroes_GDResourceFactory() {
    _logUtil = null
    _KIND = null
    _IMAGE = null
    _AUDIO = null
    _ATLAS = null
    _SPINE = null
    _MODEL_3D = null
    _FONT = null
    _VIDEO = null
    _JSON = null
    _BITMAP_FONT = null
    _TILE_MAP = null
    _TILE_SET = null
  }
  initFields_GDResourceFactory() {
        _logUtil = LogUtil.getInstance()
        _KIND = "kind"
        _IMAGE = "image"
        _AUDIO = "audio"
        _ATLAS = "atlas"
        _SPINE = "spine"
        _MODEL_3D = "model3D"
        _FONT = "font"
        _VIDEO = "video"
        _JSON = "json"
        _BITMAP_FONT = "bitmapFont"
        _TILE_MAP = "tilemap"
        _TILE_SET = "tileset"
  }

  construct new() {
    initZeroes_GDResourceFactory()
    super()
    initFields_GDResourceFactory()
  }
    

    static getInstance() {
        return GDResourceFactory.instance
    }
    

    get(kind) {
        if (JR.objectEquals(_ATLAS, kind)) {
            return _ATLAS
        }
        if (JR.objectEquals(_SPINE, kind)) {
            return _SPINE
        }
        if (JR.objectEquals(_MODEL_3D, kind)) {
            return _MODEL_3D
        }
        if ((JR.compareTo(kind, _IMAGE) == 0)) {
            return _IMAGE
        } else if ((JR.compareTo(kind, _AUDIO) == 0)) {
            return _AUDIO
        } else if ((JR.compareTo(kind, _FONT) == 0)) {
            return _FONT
        } else if ((JR.compareTo(kind, _VIDEO) == 0)) {
            return _VIDEO
        } else if ((JR.compareTo(kind, _JSON) == 0)) {
            return _JSON
        } else if ((JR.compareTo(kind, _TILE_MAP) == 0)) {
            return _TILE_MAP
        } else if ((JR.compareTo(kind, _TILE_SET) == 0)) {
            return _TILE_SET
        } else if ((JR.compareTo(kind, _BITMAP_FONT) == 0)) {
            return _BITMAP_FONT
        } else {
            var commonStrings = CommonStrings.getInstance()
            _logUtil.putF(kind, this, commonStrings.CONSTRUCTOR)
            Fiber.abort(JR.exception("RuntimeException", kind))
        }
    }
    

    create(jsonObject) {
        var kind = this.get(jsonObject.getString(_KIND))
        if ((((kind == _ATLAS) || (kind == _SPINE)) || (kind == _MODEL_3D))) {
            return GDResource.new(kind, jsonObject)
        }
        if ((kind == _IMAGE)) {
            return GDImageResource.new(kind, jsonObject)
        } else if ((kind == _AUDIO)) {
            return GDAudioResource.new(kind, jsonObject)
        } else if ((kind == _FONT)) {
            return GDFontResource.new(kind, jsonObject)
        } else if ((kind == _VIDEO)) {
            return GDVideoResource.new(kind, jsonObject)
        } else if ((kind == _JSON)) {
            return GDJsonResource.new(kind, jsonObject)
        } else if ((kind == _TILE_MAP)) {
            return GDJsonResource.new(kind, jsonObject)
        } else if ((kind == _TILE_SET)) {
            return GDJsonResource.new(kind, jsonObject)
        } else if ((kind == _BITMAP_FONT)) {
            return GDBitmapFontResource.new(kind, jsonObject)
        } else {
            Fiber.abort(JR.exception("RuntimeException", kind))
        }
    }
}

import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "./GDResource" for GDResource
import "./GDBitmapFontResource" for GDBitmapFontResource
import "./GDJsonResource" for GDJsonResource
import "./GDVideoResource" for GDVideoResource
import "./GDFontResource" for GDFontResource
import "./GDAudioResource" for GDAudioResource
import "./GDImageResource" for GDImageResource

