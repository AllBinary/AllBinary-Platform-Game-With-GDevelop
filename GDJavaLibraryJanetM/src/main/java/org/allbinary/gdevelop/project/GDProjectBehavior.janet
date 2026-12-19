# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.project

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class GDProjectBehavior
(var jproto nil)
(var jcell_NULL_GDBEHAVIOR :jnone)
(var jstatic_NULL_GDBEHAVIOR nil)
(var jsetstatic_NULL_GDBEHAVIOR nil)
(var jnew_1 nil)

(set jstatic_NULL_GDBEHAVIOR (fn jstatic_NULL_GDBEHAVIOR []
  (when (= jcell_NULL_GDBEHAVIOR :jnone) (set jcell_NULL_GDBEHAVIOR (jnew_1 ((StringUtil/jm_getInstance) :f_NULL_STRING))))
  jcell_NULL_GDBEHAVIOR))
(set jsetstatic_NULL_GDBEHAVIOR (fn jsetstatic_NULL_GDBEHAVIOR [value] (set jcell_NULL_GDBEHAVIOR value)))

    
(set jnew_1 (fn jnew_1 [_type]
    (var this (JR/constructorTable @{:jclass "GDProjectBehavior" :jname "org.allbinary.gdevelop.project.GDProjectBehavior" :f_type nil} jproto))
    
        (set (this :f_type) _type)
    this))

(set jproto @{:java-type "GDProjectBehavior" :java-interfaces [] })


