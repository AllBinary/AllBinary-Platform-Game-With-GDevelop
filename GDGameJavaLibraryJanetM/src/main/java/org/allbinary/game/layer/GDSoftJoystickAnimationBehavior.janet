# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
(defn- GDConfig/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(import ./GDAnimationBehaviorBase :as GDAnimationBehaviorBase)

# Java class GDSoftJoystickAnimationBehavior
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_set nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSoftJoystickAnimationBehavior" :jname "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior" :f_touchMotionGestureFactory nil :f_initialX 0 :f_initialY 0} jproto))
    (JR/initReceiver this GDAnimationBehaviorBase/jproto GDAnimationBehaviorBase/jnew_0)
    (put this :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
    
    
    this))

    
(set jm_init (fn jm_init [this _gdObject _animationInterfaceFactoryInterfaceArray]
        (var _indexedAnimationArray (JR/invokeFrom GDAnimationBehaviorBase/jproto this :jm_init _gdObject _animationInterfaceFactoryInterfaceArray))
        (var _simultaneousCompoundIndexedAnimation (_indexedAnimationArray 0))
        (var _animation ((JR/invoke _simultaneousCompoundIndexedAnimation :jm_getAnimationInterfaceArray) 1))
        (if (JR/invoke (GDConfig/jm_getInstance) :jm_isFingerControls)
            (do
            (JR/invoke _animation :jm_setDx (brshift (_gdObject :f_width) 2))
            (JR/invoke _animation :jm_setDy (brshift (_gdObject :f_height) 2))))
        (set (this :f_initialX) (JR/invoke _animation :jm_getDx))
        (set (this :f_initialY) (JR/invoke _animation :jm_getDy))
        _indexedAnimationArray))
    
(set jm_set (fn jm_set [this _gameLayer _gdObject]
        (var _simultaneousCompoundIndexedAnimation ((JR/invoke _gameLayer :jm_getIndexedAnimationInterfaceArray) 0))
        (var _animation ((JR/invoke _simultaneousCompoundIndexedAnimation :jm_getAnimationInterfaceArray) 1))
        (var _softJoystickInterface _gdObject)
        (var _point (JR/invoke _softJoystickInterface :jm_getPoint))
        (if (= _point ((PointFactory/jm_getInstance) :f_ZERO_ZERO))
            (do
            (JR/invoke _animation :jm_setDx (this :f_initialX))
            (JR/invoke _animation :jm_setDy (this :f_initialY)))
            (do
            (JR/invoke _animation :jm_setDx (JR/i32 (- (JR/i32 (- (JR/invoke _point :jm_getX) (JR/invoke _gameLayer :jm_getXP))) (brshift (JR/invoke _gameLayer :jm_getWidth) 2))))
            (JR/invoke _animation :jm_setDy (JR/i32 (- (JR/i32 (- (JR/invoke _point :jm_getY) (JR/invoke _gameLayer :jm_getYP))) (brshift (JR/invoke _gameLayer :jm_getHeight) 2))))))))

(set jproto (table/setproto @{:java-type "GDSoftJoystickAnimationBehavior" :java-interfaces [] :jm_init jm_init :types_jm_init_2 ["Any" "GDObject" "[AnimationInterfaceFactoryInterface" ]  :jm_init_2 jm_init :jm_set jm_set :types_jm_set_2 ["Any" "GDGameLayer" "GDObject" ]  :jm_set_2 jm_set} GDAnimationBehaviorBase/jproto))


