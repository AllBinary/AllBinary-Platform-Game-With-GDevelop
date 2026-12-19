# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class GDResource
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_kind _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDResource" :jname "org.allbinary.gdevelop.json.resource.GDResource" :f_kind nil :f_name nil :f_metadata nil :f_originName nil :f_originIdentifier nil :f_userAdded false :f_fileAsString nil} jproto))
    
    
    
    
    
    
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_kind) _kind)
        (set (this :f_name) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_NAME)))
        (set (this :f_metadata) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_METADATA)))
        (set (this :f_userAdded) (JR/invoke _jsonObject :jm_getBoolean (_gdProjectStrings :f_USER_ADDED)))
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_ORIGIN))
            (do
            (var _originJSONObject (JR/invoke _jsonObject :jm_getJSONObject (_gdProjectStrings :f_ORIGIN)))
            (set (this :f_originName) (JR/invoke _originJSONObject :jm_getString (_gdProjectStrings :f_NAME)))
            (set (this :f_originIdentifier) (JR/invoke _originJSONObject :jm_getString (_gdProjectStrings :f_IDENTIFIER))))
            (do
            (set (this :f_originName) ((StringUtil/jm_getInstance) :f_NULL_STRING))
            (set (this :f_originIdentifier) ((StringUtil/jm_getInstance) :f_NULL_STRING))))
        (set (this :f_fileAsString) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_FILE)))
    this))

(set jproto @{:java-type "GDResource" :java-interfaces [] })


