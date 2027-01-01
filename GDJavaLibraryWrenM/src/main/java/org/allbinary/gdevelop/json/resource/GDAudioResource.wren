/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource

import "../../../../../allbinary_java" for JObject, JException, JR
import "./GDResource" for GDResource

class GDAudioResource is GDResource {
  javaClassName { "org.allbinary.gdevelop.json.resource.GDAudioResource" }

  preloadAsSound { _preloadAsSound }
  preloadAsSound=(value) { _preloadAsSound = value }
  preloadAsMusic { _preloadAsMusic }
  preloadAsMusic=(value) { _preloadAsMusic = value }

  initZeroes_GDAudioResource() {
    _preloadAsSound = false
    _preloadAsMusic = false
  }
  initFields_GDAudioResource() {
        
        
  }
    
    construct new(kind, jsonObject) {
    initZeroes_GDAudioResource()
        super(kind, jsonObject)
        initFields_GDAudioResource()
        var gdProjectStrings = GDProjectStrings.getInstance()
        _preloadAsSound = (jsonObject.has(gdProjectStrings.PRELOAD_AS_SOUND) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_SOUND))
        _preloadAsMusic = (jsonObject.has(gdProjectStrings.PRELOAD_AS_MUSIC) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_MUSIC))
    }
}

import "../../../../../org/allbinary/gdevelop/json/GDProjectStrings" for GDProjectStrings

