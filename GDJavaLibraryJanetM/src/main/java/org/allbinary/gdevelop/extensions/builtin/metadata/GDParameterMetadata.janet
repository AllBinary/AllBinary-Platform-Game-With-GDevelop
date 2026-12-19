# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class GDParameterMetadata
(var jproto nil)
(var jnew_5 nil)
(var jm_setLongDescription nil)
(var jm_setDefaultValue nil)

    
(set jnew_5 (fn jnew_5 [_type _supplementaryInformation _optional _description _codeOnly]
    (var this (JR/constructorTable @{:jclass "GDParameterMetadata" :jname "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata" :f_type nil :f_supplementaryInformation nil :f_optional false :f_description nil :f_codeOnly false :f_longDescription nil :f_defaultValue nil :f_name nil} jproto))
    
    
    
    
    
    (put this :f_longDescription ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_defaultValue ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (set (this :f_type) _type)
        (set (this :f_supplementaryInformation) _supplementaryInformation)
        (set (this :f_optional) _optional)
        (set (this :f_description) _description)
        (set (this :f_codeOnly) _codeOnly)
    this))
    
(set jm_setLongDescription (fn jm_setLongDescription [this _longDescription]
        (set (this :f_longDescription) _longDescription)
        this))
    
(set jm_setDefaultValue (fn jm_setDefaultValue [this _defaultValue]
        (set (this :f_defaultValue) _defaultValue)
        this))

(set jproto @{:java-type "GDParameterMetadata" :java-interfaces [] :jm_setLongDescription jm_setLongDescription :types_jm_setLongDescription_1 ["Any" "String" ]  :jm_setLongDescription_1 jm_setLongDescription :jm_setDefaultValue jm_setDefaultValue :types_jm_setDefaultValue_1 ["Any" "String" ]  :jm_setDefaultValue_1 jm_setDefaultValue})


