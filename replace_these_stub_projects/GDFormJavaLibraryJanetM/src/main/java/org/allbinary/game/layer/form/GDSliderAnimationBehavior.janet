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
# package org.allbinary.game.layer.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./GDItemAnimationBehavior :as GDItemAnimationBehavior)

# Java class GDSliderAnimationBehavior
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_setAnimationArray nil)
(var jm_setValue nil)
(var jm_add nil)
(var jm_itemStateChanged nil)
(var jm_Value nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSliderAnimationBehavior" :jname "org.allbinary.game.layer.form.GDSliderAnimationBehavior"} jproto))
    (JR/initReceiver this GDItemAnimationBehavior/jproto GDItemAnimationBehavior/jnew_0)
    this))
    
(set jm_init (fn jm_init [this _gdObject _animationInterfaceFactoryInterfaceArray]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setAnimationArray (fn jm_setAnimationArray [this _animationArray]
    nil))
    
(set jm_setValue (fn jm_setValue [this _value]
    nil))
    
(set jm_add (fn jm_add [this _gameLayer]
    nil))
    
(set jm_itemStateChanged (fn jm_itemStateChanged [this _gameLayerAsItem]
    nil))
    
(set jm_Value (fn jm_Value [this]
        (error (JR/newException "RuntimeException"))))

(set jproto (table/setproto @{:java-type "GDSliderAnimationBehavior" :java-interfaces ["GDGameLayerItemStateListener" ] :jm_init jm_init :types_jm_init_2 ["Any" "GDObject" "[AnimationInterfaceFactoryInterface" ]  :jm_init_2 jm_init :jm_setAnimationArray jm_setAnimationArray :jm_setAnimationArray_1 jm_setAnimationArray :jm_setValue jm_setValue :jm_setValue_1 jm_setValue :jm_add jm_add :types_jm_add_1 ["Any" "GDGameLayer" ]  :jm_add_1 jm_add :jm_itemStateChanged jm_itemStateChanged :types_jm_itemStateChanged_1 ["Any" "GDGameLayer" ]  :jm_itemStateChanged_1 jm_itemStateChanged :jm_Value jm_Value :jm_Value_0 jm_Value} GDItemAnimationBehavior/jproto))


