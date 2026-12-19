# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "./GDProjectStrings" "jm_getInstance" args))

# Java class GDResourceFolder
(var jproto nil)
(var jcell_RESOURCES :jnone)
(var jstatic_RESOURCES nil)
(var jsetstatic_RESOURCES nil)
(var jnew_1 nil)

(set jstatic_RESOURCES (fn jstatic_RESOURCES []
  (when (= jcell_RESOURCES :jnone) (set jcell_RESOURCES "Resources: "))
  jcell_RESOURCES))
(set jsetstatic_RESOURCES (fn jsetstatic_RESOURCES [value] (set jcell_RESOURCES value)))

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDResourceFolder" :jname "org.allbinary.gdevelop.json.GDResourceFolder" :f_logUtil nil :f_name nil :f_resourceList nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    (put this :f_resourceList (BasicArrayListD/jnew_0))
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_name) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_NAME)))
        (var _jsonArray (JR/invoke _jsonObject :jm_getJSONArray (_gdProjectStrings :f_RESOURCES)))
        (var _size (JR/invoke _jsonArray :jm_length))
        (var _nextJSONObject nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _nextJSONObject (JR/invoke _jsonArray :jm_getJSONObject _index))
            (JR/invoke (this :f_resourceList) :jm_add (JR/invoke _nextJSONObject :jm_getString (_gdProjectStrings :f_NAME))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/i32 (+ (jstatic_RESOURCES) (JR/invoke (this :f_resourceList) :jm_size))) this (_commonStrings :f_CONSTRUCTOR))
    this))

(set jproto @{:java-type "GDResourceFolder" :java-interfaces [] })


