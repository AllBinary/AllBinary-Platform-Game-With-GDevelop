# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ABHashMap/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/ABHashMap" "jnew_0" args))
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Boolean :as Boolean)
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))

# Java class GDEffect
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDEffect" :jname "org.allbinary.gdevelop.json.GDEffect" :f_name nil :f_effectType nil :f_doubleParameterMap nil :f_stringParameterMap nil :f_booleanParameterMap nil} jproto))
    
    
    (put this :f_doubleParameterMap (ABHashMap/jnew_0))
    (put this :f_stringParameterMap (ABHashMap/jnew_0))
    (put this :f_booleanParameterMap (ABHashMap/jnew_0))
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_name) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_NAME)))
        (set (this :f_effectType) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_EFFECT_TYPE)))
    this))

(set jproto @{:java-type "GDEffect" :java-interfaces [] })


