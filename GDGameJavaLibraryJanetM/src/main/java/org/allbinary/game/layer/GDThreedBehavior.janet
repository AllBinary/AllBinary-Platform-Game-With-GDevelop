# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./GDTwodBehavior :as GDTwodBehavior)

# Java class GDThreedBehavior
(var jproto nil)
(var jnew_2 nil)
(var jm_reset nil)
(var jm_updateRotation nil)
(var jm_setRotationZ nil)

    
(set jnew_2 (fn jnew_2 [_animationBehavior _rotationAnimationInterfaceArray]
    (var this (JR/constructorTable @{:jclass "GDThreedBehavior" :jname "org.allbinary.game.layer.GDThreedBehavior" :f_rotationAnimationInterfaceArray nil :f_rotationRemainderZ 0.0} jproto))
        (JR/initReceiver this GDTwodBehavior/jproto GDTwodBehavior/jnew_1 _animationBehavior)
    
    
        (set (this :f_rotationAnimationInterfaceArray) _rotationAnimationInterfaceArray)
    this))
    
(set jm_reset (fn jm_reset [this _gameLayer _gdObject]
        (JR/invokeFrom GDTwodBehavior/jproto this :jm_reset _gameLayer _gdObject)
        (set (this :f_rotationRemainderZ) 0)))
    
(set jm_updateRotation (fn jm_updateRotation [this _gameLayer _timeDelta]
        (JR/invokeFrom GDTwodBehavior/jproto this :jm_updateRotation _gameLayer _timeDelta)
        (var _gdObject (_gameLayer :f_gdObject))
        (var _newPortion (/ (* (_gdObject :f_rotationZP) _timeDelta) 1000))
        (set (this :f_rotationRemainderZ) (+ (this :f_rotationRemainderZ) _newPortion))
        (var _angleAdjustment (JR/i16 (JR/d2i (this :f_rotationRemainderZ))))
        (if (not= _angleAdjustment 0)
            (do
            (set (_gdObject :f_angleP) (JR/i16 (JR/add (_gdObject :f_angleP) _angleAdjustment true)))
            (JR/invoke this :jm_setRotationZ _gdObject _angleAdjustment)
            (set (this :f_rotationRemainderZ) (- (this :f_rotationRemainderZ) _angleAdjustment)))
            (do
            nil))))
    
(set jm_setRotationZ (fn jm_setRotationZ [this _gdObject _angleAdjustment]
        (var _rotationAnimation ((this :f_rotationAnimationInterfaceArray) (_gdObject :f_animation)))
        (if (> _angleAdjustment 0)
            (do
            (var _value _angleAdjustment)
            (do
                (while (> _value 0)
                    (do
                (JR/invoke _rotationAnimation :jm_nextRotationZ)
                (set _value (JR/i32 (- _value 1)))))))
            (do
            (var _value _angleAdjustment)
            (do
                (while (< _value 0)
                    (do
                (JR/invoke _rotationAnimation :jm_previousRotationZ)
                (set _value (JR/i32 (+ _value 1))))))))))

(set jproto (table/setproto @{:java-type "GDThreedBehavior" :java-interfaces [] :jm_reset jm_reset :types_jm_reset_2 ["Any" "GDGameLayer" "GDObject" ]  :jm_reset_2 jm_reset :jm_updateRotation jm_updateRotation :types_jm_updateRotation_2 ["Any" "GDGameLayer" "LONG" ]  :jm_updateRotation_2 jm_updateRotation :jm_setRotationZ jm_setRotationZ :types_jm_setRotationZ_2 ["Any" "GDObject" "SHORT" ]  :jm_setRotationZ_2 jm_setRotationZ} GDTwodBehavior/jproto))


