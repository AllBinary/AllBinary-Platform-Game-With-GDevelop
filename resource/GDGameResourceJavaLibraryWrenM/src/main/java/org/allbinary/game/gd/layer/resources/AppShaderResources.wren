/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.gd.layer.resources

import "../../../../../../allbinary_java" for JObject, JException, JR

class AppShaderResources is JObject {
  javaClassName { "org.allbinary.game.gd.layer.resources.AppShaderResources" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = AppShaderResources.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER { _LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER }
  LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER=(value) { _LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = value }
  LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER { _LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER }
  LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER=(value) { _LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = value }
  VERTEX_ARRAY { _VERTEX_ARRAY }
  VERTEX_ARRAY=(value) { _VERTEX_ARRAY = value }
  FRAGMENT_ARRAY { _FRAGMENT_ARRAY }
  FRAGMENT_ARRAY=(value) { _FRAGMENT_ARRAY = value }

  initZeroes_AppShaderResources() {
    _LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = null
    _LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = null
    _VERTEX_ARRAY = null
    _FRAGMENT_ARRAY = null
  }
  initFields_AppShaderResources() {
        _LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl"
        _LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl"
        _VERTEX_ARRAY = [_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER]
        _FRAGMENT_ARRAY = [_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER]
  }

  construct new() {
    initZeroes_AppShaderResources()
    super()
    initFields_AppShaderResources()
  }
    

    static getInstance() {
        return AppShaderResources.instance
    }
    

    getVertexShader(shaderIndex) {
        return _VERTEX_ARRAY[shaderIndex]
    }
    

    getFragmentShader(shaderIndex) {
        return _FRAGMENT_ARRAY[shaderIndex]
    }
}


