# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))

# Java class GDBehavior
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDBehavior" :jname "org.allbinary.gdevelop.json.GDBehavior" :f_name nil :f_type nil :f_jsonObject nil} jproto))
    
    
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_type) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_TYPE)))
        (set (this :f_name) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_NAME)))
        (set (this :f_jsonObject) _jsonObject)
    this))

(set jproto @{:java-type "GDBehavior" :java-interfaces [] })


