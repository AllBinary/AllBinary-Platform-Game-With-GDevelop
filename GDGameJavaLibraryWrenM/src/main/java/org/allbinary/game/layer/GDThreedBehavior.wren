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
import "./GDTwodBehavior" for GDTwodBehavior

class GDThreedBehavior is GDTwodBehavior {
  javaClassName { "org.allbinary.game.layer.GDThreedBehavior" }

  rotationAnimationInterfaceArray { _rotationAnimationInterfaceArray }
  rotationAnimationInterfaceArray=(value) { _rotationAnimationInterfaceArray = value }
  rotationRemainderZ { _rotationRemainderZ }
  rotationRemainderZ=(value) { _rotationRemainderZ = value }

  initZeroes_GDThreedBehavior() {
    _rotationAnimationInterfaceArray = null
    _rotationRemainderZ = 0.0
  }
  initFields_GDThreedBehavior() {
        
        
  }
    
    construct new(animationBehavior, rotationAnimationInterfaceArray) {
    initZeroes_GDThreedBehavior()
        super(animationBehavior)
        initFields_GDThreedBehavior()
        _rotationAnimationInterfaceArray = rotationAnimationInterfaceArray
    }
    

    reset(gameLayer, gdObject) {
        super.reset(gameLayer, gdObject)
        _rotationRemainderZ = 0
    }
    

    updateRotation(gameLayer, timeDelta) {
        super.updateRotation(gameLayer, timeDelta)
        var gdObject = gameLayer.gdObject
        var newPortion = (((gdObject.rotationZP * timeDelta) / 1000))
        _rotationRemainderZ = (_rotationRemainderZ + newPortion)
        var angleAdjustment = JR.i16(JR.d2i(_rotationRemainderZ))
        if ((JR.i32(angleAdjustment) != 0)) {
            gdObject.angleP = JR.i16(((gdObject.angleP + angleAdjustment)))
            this.setRotationZ(gdObject, angleAdjustment)
            _rotationRemainderZ = (_rotationRemainderZ - angleAdjustment)
        } else {
        }
    }
    

    setRotationZ(gdObject, angleAdjustment) {
        var rotationAnimation = _rotationAnimationInterfaceArray[gdObject.animation]
        if ((JR.i32(angleAdjustment) > 0)) {
            var value = angleAdjustment
            while ((JR.i32(value) > 0)) {
                rotationAnimation.nextRotationZ()
                value = JR.i32(value - 1)
            }
        } else {
            var value = angleAdjustment
            while ((JR.i32(value) < 0)) {
                rotationAnimation.previousRotationZ()
                value = JR.i32(value + 1)
            }
        }
    }
}


