# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- JSONObject/jstatic_NULL_JSONOBJECT [& args] (JR/call jfile "../../../../../org/json/JSONObject" "jstatic_NULL_JSONOBJECT" args))

# Java class GDEvent
(var jproto nil)
(var jcell_NULL_GDEVENT :jnone)
(var jstatic_NULL_GDEVENT nil)
(var jsetstatic_NULL_GDEVENT nil)
(var jnew_2 nil)

(set jstatic_NULL_GDEVENT (fn jstatic_NULL_GDEVENT []
  (when (= jcell_NULL_GDEVENT :jnone) (set jcell_NULL_GDEVENT (jnew_2 ((StringUtil/jm_getInstance) :f_NULL_STRING) (JSONObject/jstatic_NULL_JSONOBJECT))))
  jcell_NULL_GDEVENT))
(set jsetstatic_NULL_GDEVENT (fn jsetstatic_NULL_GDEVENT [value] (set jcell_NULL_GDEVENT value)))

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDEvent" :jname "org.allbinary.gdevelop.json.event.GDEvent" :f_type nil} jproto))
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_type) _type)
    this))

(set jproto @{:java-type "GDEvent" :java-interfaces [] })


