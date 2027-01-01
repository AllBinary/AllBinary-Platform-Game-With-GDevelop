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
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

class GDVariableNameUtil is JObject {
  javaClassName { "org.allbinary.game.canvas.GDVariableNameUtil" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDVariableNameUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  NOT_FOUND { _NOT_FOUND }
  NOT_FOUND=(value) { _NOT_FOUND = value }

  initZeroes_GDVariableNameUtil() {
    _NOT_FOUND = null
  }
  initFields_GDVariableNameUtil() {
        _NOT_FOUND = NullUtil.getInstance().NULL_OBJECT
  }
    

    static getInstance() {
        return GDVariableNameUtil.instance
    }
    
    construct new() {
    initZeroes_GDVariableNameUtil()
        super()
        initFields_GDVariableNameUtil()
    }
    

    convert(jp1, jp2) {
        if (((jp1 == null || jp1 is String)) && (true)) return this.convert_jo6(jp1, jp2)
        if ((jp1 is Num && jp1.isInteger) && (true)) return this.convert_jo1(jp1, jp2)
        if ((jp1 is Num && jp1.isInteger) && (true)) return this.convert_jo2(jp1, jp2)
        if ((jp1 is Num) && (true)) return this.convert_jo3(jp1, jp2)
        if ((jp1 is Num) && (true)) return this.convert_jo4(jp1, jp2)
        return this.convert_jo5(jp1, jp2)
    }

    convert_jo1(old, value) {
        return ((value is Num) ? JR.intValue((value)) : old)
    }
    

    convert_jo2(old, value) {
        return ((value is Num) ? JR.longValue((value)) : old)
    }
    

    convert_jo3(old, value) {
        return ((value is Num) ? JR.floatValue((value)) : old)
    }
    

    convert_jo4(old, value) {
        return ((value is Num) ? JR.doubleValue((value)) : old)
    }
    

    convert_jo5(old, value) {
        return ((value is Boolean) ? JR.booleanValue((value)) : old)
    }
    

    arrayValue(current, value) {
        if (((value != null) && (JR.className(current) == JR.className(value)))) {
            return value
        }
        return current
    }
    

    convert_jo6(old, value) {
        return JR.objectString(value)
    }
}

import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../java/lang/Boolean" for Boolean

