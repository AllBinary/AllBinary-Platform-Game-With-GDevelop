# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.game.configuration.persistance

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDStructure
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getJSONType nil)
(var jm_toJSONAsString nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDStructure" :jname "org.allbinary.game.configuration.persistance.GDStructure" :f_Size 0} jproto))
    (put this :f_Size (JR/i32 (- 1)))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getJSONType (fn jm_getJSONType [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_toJSONAsString (fn jm_toJSONAsString [this]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:java-type "GDStructure" :java-interfaces [] :jm_getJSONType jm_getJSONType :jm_getJSONType_0 jm_getJSONType :jm_toJSONAsString jm_toJSONAsString :jm_toJSONAsString_0 jm_toJSONAsString})


