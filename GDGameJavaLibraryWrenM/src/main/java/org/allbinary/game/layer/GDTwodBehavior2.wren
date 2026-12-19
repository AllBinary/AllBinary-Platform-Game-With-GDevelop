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

import "../../../../allbinary_java" for JObject, JException, JR
import "./GDTwodBehavior" for GDTwodBehavior

class GDTwodBehavior2 is GDTwodBehavior {
  javaClassName { "org.allbinary.game.layer.GDTwodBehavior2" }

  rotationRemainder { _rotationRemainder }
  rotationRemainder=(value) { _rotationRemainder = value }

  initZeroes_GDTwodBehavior2() {
    _rotationRemainder = 0.0
  }
  initFields_GDTwodBehavior2() {
        
  }
    
    construct new(animationBehavior) {
    initZeroes_GDTwodBehavior2()
        super(animationBehavior)
        initFields_GDTwodBehavior2()
    }
}


