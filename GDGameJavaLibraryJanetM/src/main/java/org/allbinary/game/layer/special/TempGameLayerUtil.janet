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
# package org.allbinary.game.layer.special

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class TempGameLayerUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_clear nil)
(var jm_clear2 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "TempGameLayerUtil" :jname "org.allbinary.game.layer.special.TempGameLayerUtil" :f_gameLayerArray nil} jproto))
    (put this :f_gameLayerArray (array/new-filled 5 nil))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_clear (fn jm_clear [this]
        (do
            (var _index 0)
            (while (< _index 5)
                (do
            (set ((this :f_gameLayerArray) _index) nil))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_clear2 (fn jm_clear2 [this]
        (JR/invoke this :jm_clear)))

(set jproto @{:java-type "TempGameLayerUtil" :java-interfaces [] :jm_clear jm_clear :jm_clear_0 jm_clear :jm_clear2 jm_clear2 :jm_clear2_0 jm_clear2})


