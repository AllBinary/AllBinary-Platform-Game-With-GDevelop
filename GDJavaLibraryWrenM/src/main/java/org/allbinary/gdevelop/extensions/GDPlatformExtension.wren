/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata" for GDBehaviorMetadata

class GDPlatformExtension is GDBehaviorMetadata {
  javaClassName { "org.allbinary.gdevelop.extensions.GDPlatformExtension" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDPlatformExtension.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  NAMESPACE_SEP { _NAMESPACE_SEP }
  NAMESPACE_SEP=(value) { _NAMESPACE_SEP = value }

  initZeroes_GDPlatformExtension() {
    _NAMESPACE_SEP = null
  }
  initFields_GDPlatformExtension() {
        _NAMESPACE_SEP = "::"
  }
    

    static getInstance() {
        return GDPlatformExtension.instance
    }
    
    construct new() {
    initZeroes_GDPlatformExtension()
        super(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, GDProjectBehavior.NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA)
        initFields_GDPlatformExtension()
    }
}

import "../../../../org/allbinary/gdevelop/project/GDProjectBehavior" for GDProjectBehavior
import "../../../../org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData" for GDProjectBehaviorsSharedData
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil

