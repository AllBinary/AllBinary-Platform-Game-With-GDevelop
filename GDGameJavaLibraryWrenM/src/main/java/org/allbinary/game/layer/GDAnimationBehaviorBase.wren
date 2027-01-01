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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GDAnimationBehaviorBase is JObject {
  javaClassName { "org.allbinary.game.layer.GDAnimationBehaviorBase" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDAnimationBehaviorBase.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initZeroes_GDAnimationBehaviorBase() {
    _logUtil = null
  }
  initFields_GDAnimationBehaviorBase() {
        _logUtil = LogUtil.getInstance()
  }

  construct new() {
    initZeroes_GDAnimationBehaviorBase()
    super()
    initFields_GDAnimationBehaviorBase()
  }
    

    static getInstance() {
        return GDAnimationBehaviorBase.instance
    }
    

    init(gdObject, animationInterfaceFactoryInterfaceArray) {
        var size = animationInterfaceFactoryInterfaceArray.count
        var initIndexedAnimationInterfaceArray = List.filled(size, null)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            var jerror0 = Fiber.new {
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index].getInstance(JR.hashCode(gdObject))
            }.try()
            if (jerror0 != null) {
                var jcaught0 = JR.caught(jerror0)
                if (JR.isA(jcaught0, "Exception")) {
                    var e = jcaught0
                var commonStrings = CommonStrings.getInstance()
                _logUtil.put(JR.objectString(StringMaker.new().append(JR.objectString(animationInterfaceFactoryInterfaceArray[index])).append(" index: ").appendint(index)), this, commonStrings.CONSTRUCTOR, e)
                _logUtil.put(JR.objectString(gdObject), this, commonStrings.CONSTRUCTOR, e)
                } else {
                    Fiber.abort(jcaught0)
                }
            }
            }
        }
        return initIndexedAnimationInterfaceArray
    }
    

    setAnimationArray(rotationAnimationInterfaceArray) {
    }
    

    hasFocus() {
        return false
    }
    

    setFocus(focused) {
    }
    

    add(gameLayer) {
    }
    

    set(gameLayer, gdObject) {
    }
    

    setRotation(gameLayer, angleAdjustment) {
    }
    

    animate(gdObject, initIndexedAnimationInterfaceArray, timeDelta) {
    }
    

    toString(gdObject, stringBuffer) {
    }
}

import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil

