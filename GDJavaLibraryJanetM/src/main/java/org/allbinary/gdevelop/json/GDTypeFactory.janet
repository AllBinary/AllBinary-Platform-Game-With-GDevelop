# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class GDTypeFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_get nil)
(var jm_isPrimitive nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDTypeFactory" :jname "org.allbinary.gdevelop.json.GDTypeFactory" :f_STRING nil :f_NUMBER nil :f_BOOLEAN nil :f_STRUCTURE nil :f_ARRAY nil} jproto))
    (put this :f_STRING "String")
    (put this :f_NUMBER "Number")
    (put this :f_BOOLEAN "Boolean")
    (put this :f_STRUCTURE "Structure")
    (put this :f_ARRAY "Array")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_get (fn jm_get [this _type]
        (if (= (JR/compareTo (this :f_STRING) _type) 0)
            (do
            (break (this :f_STRING)))
            (if (= (JR/compareTo (this :f_NUMBER) _type) 0)
            (do
            (break (this :f_NUMBER)))
            (if (= (JR/compareTo (this :f_BOOLEAN) _type) 0)
            (do
            (break (this :f_BOOLEAN)))
            (if (= (JR/compareTo (this :f_STRUCTURE) _type) 0)
            (do
            (break (this :f_STRUCTURE)))
            (if (= (JR/compareTo (this :f_ARRAY) _type) 0)
            (do
            (break (this :f_ARRAY))))))))
        (break ((StringUtil/jm_getInstance) :f_NULL_STRING))))
    
(set jm_isPrimitive (fn jm_isPrimitive [this _type]
        (if (= (this :f_STRING) _type)
            (do
            (break true))
            (if (= (this :f_NUMBER) _type)
            (do
            (break true))
            (if (= (this :f_BOOLEAN) _type)
            (do
            (break true)))))
        (break false)))

(set jproto @{:java-type "GDTypeFactory" :java-interfaces [] :jm_get jm_get :types_jm_get_1 ["Any" "String" ]  :jm_get_1 jm_get :jm_isPrimitive jm_isPrimitive :types_jm_isPrimitive_1 ["Any" "String" ]  :jm_isPrimitive_1 jm_isPrimitive})


