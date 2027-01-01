# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class GDEventTypeFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_get nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDEventTypeFactory" :jname "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory" :f_COMMENT nil :f_FOR_EACH nil :f_FOR_EACH_CHILD nil :f_GROUP nil :f_LINK nil :f_REPEAT nil :f_STANDARD nil :f_WHILE nil} jproto))
    (put this :f_COMMENT "BuiltinCommonInstructions::Comment")
    (put this :f_FOR_EACH "BuiltinCommonInstructions::ForEach")
    (put this :f_FOR_EACH_CHILD "BuiltinCommonInstructions::ForEachChild")
    (put this :f_GROUP "BuiltinCommonInstructions::Group")
    (put this :f_LINK "BuiltinCommonInstructions::Link")
    (put this :f_REPEAT "BuiltinCommonInstructions::Repeat")
    (put this :f_STANDARD "BuiltinCommonInstructions::Standard")
    (put this :f_WHILE "BuiltinCommonInstructions::While")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_get (fn jm_get [this _type]
        (if (= (JR/compareTo _type (this :f_COMMENT)) 0)
            (do
            (break (this :f_COMMENT)))
            (if (= (JR/compareTo _type (this :f_FOR_EACH)) 0)
            (do
            (break (this :f_FOR_EACH)))
            (if (or (= (this :f_FOR_EACH_CHILD) _type) (= "BuiltinCommonInstructions::ForEachChildVariable" _type))
            (do
            (break (this :f_FOR_EACH_CHILD)))
            (if (= (JR/compareTo _type (this :f_GROUP)) 0)
            (do
            (break (this :f_GROUP)))
            (if (= (JR/compareTo _type (this :f_LINK)) 0)
            (do
            (break (this :f_LINK)))
            (if (= (JR/compareTo _type (this :f_REPEAT)) 0)
            (do
            (break (this :f_REPEAT)))
            (if (= (JR/compareTo _type (this :f_STANDARD)) 0)
            (do
            (break (this :f_STANDARD)))
            (if (= (JR/compareTo _type (this :f_WHILE)) 0)
            (do
            (break (this :f_WHILE)))))))))))
        (break ((StringUtil/jm_getInstance) :f_NULL_STRING))))

(set jproto @{:java-type "GDEventTypeFactory" :java-interfaces [] :jm_get jm_get :types_jm_get_1 ["Any" "String" ]  :jm_get_1 jm_get})


