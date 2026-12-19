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

import "../../../../allbinary_java" for JObject, JException, JR, RuntimeException
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

class GDSpecialAnimation is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GDSpecialAnimation" }


  initZeroes_GDSpecialAnimation() {
  }
  initFields_GDSpecialAnimation() {
  }
    
    construct new() {
    initZeroes_GDSpecialAnimation()
        super(AnimationBehavior.getInstance())
    }
    

    getGlobals() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior

