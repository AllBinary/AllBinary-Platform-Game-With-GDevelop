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
// package org.allbinary.game.combat.destroy

import "../../../../../allbinary_java" for JObject, JException, JR
import "./DestroyableSimpleBehavior" for DestroyableSimpleBehavior

class GDDestroyableSimpleBehavior is DestroyableSimpleBehavior {
  javaClassName { "org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initZeroes_GDDestroyableSimpleBehavior() {
    _logUtil = null
  }
  initFields_GDDestroyableSimpleBehavior() {
        _logUtil = LogUtil.getInstance()
  }
    
    construct new(ownerLayer) {
    initZeroes_GDDestroyableSimpleBehavior()
        super(ownerLayer)
        initFields_GDDestroyableSimpleBehavior()
    }
    

    setDestroyed(destroyed) {
        super.setDestroyed(destroyed)
    }
}

import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil

