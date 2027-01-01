/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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

class GDConfig is JObject {
  javaClassName { "org.allbinary.game.layout.GDConfig" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDConfig.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  fingerControls { _fingerControls }
  fingerControls=(value) { _fingerControls = value }
  exactText { _exactText }
  exactText=(value) { _exactText = value }

  initZeroes_GDConfig() {
    _fingerControls = false
    _exactText = false
  }
  initFields_GDConfig() {
        
        
  }

  construct new() {
    initZeroes_GDConfig()
    super()
    initFields_GDConfig()
  }
    

    static getInstance() {
        return GDConfig.instance
    }
    

    getScale() {
        if (AndroidUtil.isAndroid()) {
            return 0.75
        } else {
            return 1.0
        }
    }
    

    getScale2() {
        if (AndroidUtil.isAndroid()) {
            return 0.75
        } else {
            return 2.0
        }
    }
    

    getInverseScale() {
        if (AndroidUtil.isAndroid()) {
            return 1.0
        } else {
            return 0.75
        }
    }
    

    getScaleHack() {
        if ((SWTUtil.isSWT || AndroidUtil.isAndroid())) {
            return 2
        } else {
            return 3
        }
    }
    

    getFontScale(fontSize) {
        if (AndroidUtil.isAndroid()) {
            return fontSize
        } else {
            return (fontSize / 2)
        }
    }
    

    getGameScale(androidScale, htmlScale, j2seScale) {
        if (AndroidUtil.isAndroid()) {
            return androidScale
        } else {
            if (J2MEUtil.isHTML()) {
                return htmlScale
            } else {
                return j2seScale
            }
        }
    }
    

    setFingerControls(fingerControls) {
        _fingerControls = fingerControls
    }
    

    isFingerControls() {
        return _fingerControls
    }
    

    setExactText(exactText) {
        _exactText = exactText
    }
    

    getTextScale(layoutScale) {
        return (_exactText ? 1.0 : this.getScaleThreed(layoutScale))
    }
    

    getScaleThreed(layoutScale) {
        var features = Features.getInstance()
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        var isThreed = false
        if ((features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))) {
            isThreed = true
        }
        if ((AndroidUtil.isAndroid() && isThreed)) {
            return layoutScale
        } else {
            return 1.0
        }
    }
}

import "../../../../org/allbinary/AndroidUtil" for AndroidUtil
import "../../../../org/allbinary/J2MEUtil" for J2MEUtil
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/layer/SWTUtil" for SWTUtil
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory

