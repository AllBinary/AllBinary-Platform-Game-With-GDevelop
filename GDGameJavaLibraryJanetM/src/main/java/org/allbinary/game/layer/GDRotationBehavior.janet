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
(defn- NullRotationAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullRotationAnimationFactory" "jm_getFactoryInstance" args))
(defn- GraphicsStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/GraphicsStrings" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- FrameUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/FrameUtil" "jm_getInstance" args))
(import ./GDAnimationBehaviorBase :as GDAnimationBehaviorBase)

# Java class GDRotationBehavior
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_setAnimationArray nil)
(var jm_getRotationAnimationInterfaceArray nil)
(var jm_set nil)
(var jm_setRotation nil)
(var jm_toString_2 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDRotationBehavior" :jname "org.allbinary.game.layer.GDRotationBehavior" :f_frameUtil nil :f_rotationAnimationInterfaceArrayP nil} jproto))
    (JR/initReceiver this GDAnimationBehaviorBase/jproto GDAnimationBehaviorBase/jnew_0)
    (put this :f_frameUtil (FrameUtil/jm_getInstance))
    (put this :f_rotationAnimationInterfaceArrayP ((NullRotationAnimationFactory/jm_getFactoryInstance) :f_NULL_ROTATION_ANIMATION_ARRAY))
    this))

    
(set jm_init (fn jm_init [this _gdObject _animationInterfaceFactoryInterfaceArray]
        (var _size (length _animationInterfaceFactoryInterfaceArray))
        (var _initIndexedAnimationInterfaceArray (array/new-filled _size nil))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (try
                (do
                (set (_initIndexedAnimationInterfaceArray _index) (JR/invoke (_animationInterfaceFactoryInterfaceArray _index) :jm_getInstance 0)))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (var _commonStrings (CommonStrings/jm_getInstance))
                (JR/invoke (this :f_logUtil) :jm_put (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/toString (_animationInterfaceFactoryInterfaceArray _index))) :jm_append " index: ") :jm_appendint _index) :jm_toString) this (_commonStrings :f_CONSTRUCTOR) _e)
                (JR/invoke (this :f_logUtil) :jm_put (JR/invoke _gdObject :jm_toString) this (_commonStrings :f_CONSTRUCTOR) _e)))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_rotationAnimationInterfaceArrayP) _initIndexedAnimationInterfaceArray)
        _initIndexedAnimationInterfaceArray))
    
(set jm_setAnimationArray (fn jm_setAnimationArray [this _rotationAnimationInterfaceArray]
        (set (this :f_rotationAnimationInterfaceArrayP) _rotationAnimationInterfaceArray)))
    
(set jm_getRotationAnimationInterfaceArray (fn jm_getRotationAnimationInterfaceArray [this]
        (this :f_rotationAnimationInterfaceArrayP)))
    
(set jm_set (fn jm_set [this _gameLayer _gdObject]
        (var _size (length (this :f_rotationAnimationInterfaceArrayP)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke ((this :f_rotationAnimationInterfaceArrayP) _index) :jm_setFrame (JR/invoke (this :f_frameUtil) :jm_getFrameForAngle (JR/i16 0) 1)))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_setRotation (fn jm_setRotation [this _gameLayer _angleAdjustment]
        (var _gdObject (_gameLayer :f_gdObject))
        (var _rotationAnimation nil)
        (set _rotationAnimation ((this :f_rotationAnimationInterfaceArrayP) (_gdObject :f_animation)))
        (if (> _angleAdjustment 0)
            (do
            (var _value _angleAdjustment)
            (do
                (while (> _value 0)
                    (do
                (JR/invoke _rotationAnimation :jm_nextRotation)
                (set _value (JR/i32 (- _value 1)))))))
            (do
            (var _value _angleAdjustment)
            (do
                (while (< _value 0)
                    (do
                (JR/invoke _rotationAnimation :jm_previousRotation)
                (set _value (JR/i32 (+ _value 1))))))))))
    
(set jm_toString_2 (fn jm_toString_2 [this _gdObject _stringBuffer]
        (var _rotationAnimation ((this :f_rotationAnimationInterfaceArrayP) (_gdObject :f_animation)))
        (JR/invoke (JR/invoke _stringBuffer :jm_append ((GraphicsStrings/jm_getInstance) :f_ANGLE)) :jm_appendint (JR/invoke (JR/invoke _rotationAnimation :jm_getAngleInfoP) :jm_getAngle))))

(set jproto (table/setproto @{:java-type "GDRotationBehavior" :java-interfaces [] :jm_init jm_init :types_jm_init_2 ["Any" "GDObject" "[AnimationInterfaceFactoryInterface" ]  :jm_init_2 jm_init :jm_setAnimationArray jm_setAnimationArray :jm_setAnimationArray_1 jm_setAnimationArray :jm_getRotationAnimationInterfaceArray jm_getRotationAnimationInterfaceArray :jm_getRotationAnimationInterfaceArray_0 jm_getRotationAnimationInterfaceArray :jm_set jm_set :types_jm_set_2 ["Any" "GDGameLayer" "GDObject" ]  :jm_set_2 jm_set :jm_setRotation jm_setRotation :types_jm_setRotation_2 ["Any" "GDGameLayer" "SHORT" ]  :jm_setRotation_2 jm_setRotation :jm_toString_2 jm_toString_2 :types_jm_toString_2 ["Any" "GDObject" "StringMaker" ] } GDAnimationBehaviorBase/jproto))


