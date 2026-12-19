/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.init

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDGameStaticInitializer" for GDGameStaticInitializer

class J2MEGDGameStaticInitializer is GDGameStaticInitializer {
  javaClassName { "org.allbinary.game.init.J2MEGDGameStaticInitializer" }

  platformGameInitialized { _platformGameInitialized }
  platformGameInitialized=(value) { _platformGameInitialized = value }

  initZeroes_J2MEGDGameStaticInitializer() {
    _platformGameInitialized = false
  }
  initFields_J2MEGDGameStaticInitializer() {
        
  }
    
    construct new(resourceInitializationArray, portion) {
    initZeroes_J2MEGDGameStaticInitializer()
        super(resourceInitializationArray, portion)
        initFields_J2MEGDGameStaticInitializer()
    }
    

    initKey(portion) {
        super.initKey(portion)
    }
    

    init(abeClientInformation, commandListener, level) {
        super.init(abeClientInformation, commandListener, level)
        if (this.isPlatformGameInitialized()) {
            return
        }
        this.setPlatformGameInitialized(true)
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Game Options")
        GDGameGameFeatures.new().init()
    }
    

    setPlatformGameInitialized(platformGameInitialized) {
        _platformGameInitialized = platformGameInitialized
    }
    

    isPlatformGameInitialized() {
        return _platformGameInitialized
    }
}

import "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../../org/allbinary/game/configuration/GDGameGameFeatures" for GDGameGameFeatures

