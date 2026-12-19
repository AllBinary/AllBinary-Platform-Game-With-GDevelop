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

class GDTwodBehavior is JObject {
  javaClassName { "org.allbinary.game.layer.GDTwodBehavior" }

  animationBehavior { _animationBehavior }
  animationBehavior=(value) { _animationBehavior = value }
  rotationRemainder { _rotationRemainder }
  rotationRemainder=(value) { _rotationRemainder = value }

  initZeroes_GDTwodBehavior() {
    _animationBehavior = null
    _rotationRemainder = 0.0
  }
  initFields_GDTwodBehavior() {
        
        
  }
    
    construct new(animationBehavior) {
    initZeroes_GDTwodBehavior()
        super()
        initFields_GDTwodBehavior()
        _animationBehavior = animationBehavior
    }
    

    process(gdObject, rotationAnimation) {
    }
    

    reset(gameLayer, gdObject) {
        _rotationRemainder = 0
        _animationBehavior.set(gameLayer, gdObject)
    }
    

    updateRotation(gameLayer, timeDelta) {
        var gdObject = gameLayer.gdObject
        var newPortion = (((gdObject.rotationP * timeDelta) / 1000))
        _rotationRemainder = (_rotationRemainder + newPortion)
        var angleAdjustment = JR.i16(JR.d2i(_rotationRemainder))
        if ((JR.i32(angleAdjustment) != 0)) {
            var adjustedAngle2 = (gdObject.angleP + angleAdjustment)
            while ((adjustedAngle2 > 359)) {
                adjustedAngle2 = JR.i32(adjustedAngle2 - 360)
            }
            while ((adjustedAngle2 < 0)) {
                adjustedAngle2 = JR.i32(adjustedAngle2 + 360)
            }
            gdObject.setAngle(JR.i16(adjustedAngle2))
            gdObject.angleP = JR.i16(adjustedAngle2)
            this.getAnimationBehavior().setRotation(gameLayer, angleAdjustment)
            _rotationRemainder = (_rotationRemainder - angleAdjustment)
        } else {
        }
    }
    

    getAnimationBehavior() {
        return _animationBehavior
    }
}


