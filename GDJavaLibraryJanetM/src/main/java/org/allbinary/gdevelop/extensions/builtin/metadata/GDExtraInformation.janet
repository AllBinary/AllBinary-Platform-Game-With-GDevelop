# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class GDExtraInformation
(var jproto nil)
(var jnew_0 nil)
(var jm_setManipulatedType nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDExtraInformation" :jname "org.allbinary.gdevelop.extensions.builtin.metadata.GDExtraInformation" :f_type nil} jproto))
    (put this :f_type ((StringUtil/jm_getInstance) :f_NULL_STRING))
    this))

    
(set jm_setManipulatedType (fn jm_setManipulatedType [this _type]
        (set (this :f_type) _type)))

(set jproto @{:java-type "GDExtraInformation" :java-interfaces [] :jm_setManipulatedType jm_setManipulatedType :types_jm_setManipulatedType_1 ["Any" "String" ]  :jm_setManipulatedType_1 jm_setManipulatedType})


