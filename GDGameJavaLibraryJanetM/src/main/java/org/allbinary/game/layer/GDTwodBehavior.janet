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

# Java class GDTwodBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_process nil)
(var jm_reset nil)
(var jm_updateRotation nil)
(var jm_getAnimationBehavior nil)

    
(set jnew_1 (fn jnew_1 [_animationBehavior]
    (var this (JR/constructorTable @{:jclass "GDTwodBehavior" :jname "org.allbinary.game.layer.GDTwodBehavior" :f_animationBehavior nil :f_rotationRemainder 0.0} jproto))
    
    
        (set (this :f_animationBehavior) _animationBehavior)
    this))
    
(set jm_process (fn jm_process [this _gdObject _rotationAnimation]
    nil))
    
(set jm_reset (fn jm_reset [this _gameLayer _gdObject]
        (set (this :f_rotationRemainder) 0)
        (JR/invoke (this :f_animationBehavior) :jm_set _gameLayer _gdObject)))
    
(set jm_updateRotation (fn jm_updateRotation [this _gameLayer _timeDelta]
        (var _gdObject (_gameLayer :f_gdObject))
        (var _newPortion (/ (* (_gdObject :f_rotationP) _timeDelta) 1000))
        (set (this :f_rotationRemainder) (+ (this :f_rotationRemainder) _newPortion))
        (var _angleAdjustment (JR/i16 (JR/d2i (this :f_rotationRemainder))))
        (if (not= _angleAdjustment 0)
            (do
            (var _adjustedAngle2 (JR/add (_gdObject :f_angleP) _angleAdjustment true))
            (do
                (while (> _adjustedAngle2 359)
                    (do
                (set _adjustedAngle2 (JR/i32 (- _adjustedAngle2 360))))))
            (do
                (while (< _adjustedAngle2 0)
                    (do
                (set _adjustedAngle2 (JR/i32 (+ _adjustedAngle2 360))))))
            (JR/invoke _gdObject :jm_setAngle (JR/i16 _adjustedAngle2))
            (set (_gdObject :f_angleP) (JR/i16 _adjustedAngle2))
            (JR/invoke (JR/invoke this :jm_getAnimationBehavior) :jm_setRotation _gameLayer _angleAdjustment)
            (set (this :f_rotationRemainder) (- (this :f_rotationRemainder) _angleAdjustment)))
            (do
            nil))))
    
(set jm_getAnimationBehavior (fn jm_getAnimationBehavior [this]
        (this :f_animationBehavior)))

(set jproto @{:java-type "GDTwodBehavior" :java-interfaces [] :jm_process jm_process :types_jm_process_2 ["Any" "GDObject" "RotationAnimation" ]  :jm_process_2 jm_process :jm_reset jm_reset :types_jm_reset_2 ["Any" "GDGameLayer" "GDObject" ]  :jm_reset_2 jm_reset :jm_updateRotation jm_updateRotation :types_jm_updateRotation_2 ["Any" "GDGameLayer" "LONG" ]  :jm_updateRotation_2 jm_updateRotation :jm_getAnimationBehavior jm_getAnimationBehavior :jm_getAnimationBehavior_0 jm_getAnimationBehavior})


