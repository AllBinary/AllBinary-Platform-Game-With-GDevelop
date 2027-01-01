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
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))

# Java class GDAnimationBehaviorBase
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_setAnimationArray nil)
(var jm_hasFocus nil)
(var jm_setFocus nil)
(var jm_add nil)
(var jm_set nil)
(var jm_setRotation nil)
(var jm_animate nil)
(var jm_toString_2 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDAnimationBehaviorBase" :jname "org.allbinary.game.layer.GDAnimationBehaviorBase" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_init (fn jm_init [this _gdObject _animationInterfaceFactoryInterfaceArray]
        (var _size (length _animationInterfaceFactoryInterfaceArray))
        (var _initIndexedAnimationInterfaceArray (array/new-filled _size nil))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (try
                (do
                (set (_initIndexedAnimationInterfaceArray _index) (JR/invoke (_animationInterfaceFactoryInterfaceArray _index) :jm_getInstance (JR/invoke _gdObject :jm_hashCode))))
                ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "Exception"))
                (do (var _e jexception)
                (var _commonStrings (CommonStrings/jm_getInstance))
                (JR/invoke (this :f_logUtil) :jm_put (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/toString (_animationInterfaceFactoryInterfaceArray _index))) :jm_append " index: ") :jm_appendint _index) :jm_toString) this (_commonStrings :f_CONSTRUCTOR) _e)
                (JR/invoke (this :f_logUtil) :jm_put (JR/invoke _gdObject :jm_toString) this (_commonStrings :f_CONSTRUCTOR) _e)) (propagate jerror jfiber))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        _initIndexedAnimationInterfaceArray))
    
(set jm_setAnimationArray (fn jm_setAnimationArray [this _rotationAnimationInterfaceArray]
    nil))
    
(set jm_hasFocus (fn jm_hasFocus [this]
        false))
    
(set jm_setFocus (fn jm_setFocus [this _focused]
    nil))
    
(set jm_add (fn jm_add [this _gameLayer]
    nil))
    
(set jm_set (fn jm_set [this _gameLayer _gdObject]
    nil))
    
(set jm_setRotation (fn jm_setRotation [this _gameLayer _angleAdjustment]
    nil))
    
(set jm_animate (fn jm_animate [this _gdObject _initIndexedAnimationInterfaceArray _timeDelta]
    nil))
    
(set jm_toString_2 (fn jm_toString_2 [this _gdObject _stringBuffer]
    nil))

(set jproto @{:java-type "GDAnimationBehaviorBase" :java-interfaces [] :jm_init jm_init :types_jm_init_2 ["Any" "GDObject" "[AnimationInterfaceFactoryInterface" ]  :jm_init_2 jm_init :jm_setAnimationArray jm_setAnimationArray :jm_setAnimationArray_1 jm_setAnimationArray :jm_hasFocus jm_hasFocus :jm_hasFocus_0 jm_hasFocus :jm_setFocus jm_setFocus :jm_setFocus_1 jm_setFocus :jm_add jm_add :types_jm_add_1 ["Any" "GDGameLayer" ]  :jm_add_1 jm_add :jm_set jm_set :types_jm_set_2 ["Any" "GDGameLayer" "GDObject" ]  :jm_set_2 jm_set :jm_setRotation jm_setRotation :types_jm_setRotation_2 ["Any" "GDGameLayer" "SHORT" ]  :jm_setRotation_2 jm_setRotation :jm_animate jm_animate :types_jm_animate_3 ["Any" "GDObject" "[IndexedAnimation" "LONG" ]  :jm_animate_3 jm_animate :jm_toString_2 jm_toString_2 :types_jm_toString_2 ["Any" "GDObject" "StringMaker" ] })


