# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.project

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class GDProjectBehaviorsSharedData
(var jproto nil)
(var jcell_NULL_GDBEHAVIORSHAREDDATA :jnone)
(var jstatic_NULL_GDBEHAVIORSHAREDDATA nil)
(var jsetstatic_NULL_GDBEHAVIORSHAREDDATA nil)
(var jnew_1 nil)

(set jstatic_NULL_GDBEHAVIORSHAREDDATA (fn jstatic_NULL_GDBEHAVIORSHAREDDATA []
  (when (= jcell_NULL_GDBEHAVIORSHAREDDATA :jnone) (set jcell_NULL_GDBEHAVIORSHAREDDATA (jnew_1 ((StringUtil/jm_getInstance) :f_NULL_STRING))))
  jcell_NULL_GDBEHAVIORSHAREDDATA))
(set jsetstatic_NULL_GDBEHAVIORSHAREDDATA (fn jsetstatic_NULL_GDBEHAVIORSHAREDDATA [value] (set jcell_NULL_GDBEHAVIORSHAREDDATA value)))

    
(set jnew_1 (fn jnew_1 [_type]
    (var this (JR/constructorTable @{:jclass "GDProjectBehaviorsSharedData" :jname "org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData" :f_type nil} jproto))
    
        (set (this :f_type) _type)
    this))

(set jproto @{:java-type "GDProjectBehaviorsSharedData" :java-interfaces [] })


