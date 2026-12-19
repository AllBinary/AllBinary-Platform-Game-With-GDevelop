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
(import ./ScalableBaseProcessor :as ScalableBaseProcessor)

# Java class ScalableProcessor
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_process nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ScalableProcessor" :jname "org.allbinary.game.layer.ScalableProcessor"} jproto))
    (JR/initReceiver this ScalableBaseProcessor/jproto ScalableBaseProcessor/jnew_0)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_process (fn jm_process [this _gameLayer _initIndexedAnimationInterface]
        (var _gdObject (_gameLayer :f_gdObject))
        (JR/invoke _initIndexedAnimationInterface :jm_setScale (_gdObject :f_scaleX) (_gdObject :f_scaleY))))

(set jproto (table/setproto @{:java-type "ScalableProcessor" :java-interfaces [] :jm_process jm_process :types_jm_process_2 ["Any" "GDGameLayer" "IndexedAnimation" ]  :jm_process_2 jm_process} ScalableBaseProcessor/jproto))


