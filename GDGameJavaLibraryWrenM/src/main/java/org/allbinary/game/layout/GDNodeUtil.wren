/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR

class GDNodeUtil is JObject {
  javaClassName { "org.allbinary.game.layout.GDNodeUtil" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDNodeUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  NULL_GDNODE { _NULL_GDNODE }
  NULL_GDNODE=(value) { _NULL_GDNODE = value }
  gdNodesList { _gdNodesList }
  gdNodesList=(value) { _gdNodesList = value }

  initZeroes_GDNodeUtil() {
    _NULL_GDNODE = null
    _gdNodesList = null
  }
  initFields_GDNodeUtil() {
        _NULL_GDNODE = GDNode.new(Integer.MIN_VALUE)
        _gdNodesList = BasicArrayListD.new()
  }

  construct new() {
    initZeroes_GDNodeUtil()
    super()
    initFields_GDNodeUtil()
  }
    

    static getInstance() {
        return GDNodeUtil.instance
    }
    

    getOrCreateInstance(index) {
        while ((index > JR.i32(_gdNodesList.size() - 1))) {
            _gdNodesList.add(GDNodes.new())
        }
        return _gdNodesList.get(index)
    }
}

import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../java/lang/Integer" for Integer
import "./GDNode" for GDNode
import "./GDNodes" for GDNodes

